# PowerShell 7+ · Run in a fresh pwsh process.
$ErrorActionPreference = 'Stop'
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../Source/Scripts/Obstacle/Trigger.cs') -Raw -Encoding utf8
function Get-TriggerFragment([string]$Pattern) {
    $found = [regex]::Matches($source, $Pattern, 'Singleline')
    if ($found.Count -ne 1) { throw "Expected exactly one match for $Pattern" }
    return $found[0].Value
}
$sides = Get-TriggerFragment 'public enum Sides\s*\{[^}]+\}'
$required = Get-TriggerFragment 'public Sides RequiredSides =>[^;]+;'
$open = Get-TriggerFragment 'public bool IsOpen =>[^;]+;'
$register = Get-TriggerFragment 'public void RegisterEntry\(Vector2Int movementDirection\)\s*\{[^}]+\}'
# Only direction equality is needed. No Unity lifecycle, physics or rendering.
Add-Type -TypeDefinition @"
using System;
using System.Collections.Generic;
public class TriggerCheck {
    public enum Vector2Int { right, left, down, up, zero }
    $sides
    Sides _requiredSides, _activeSides;
    int refreshCount;
    void RefreshVisual() { refreshCount++; }
    $required
    $open
    $register

    public static int Run() {
        int checks = 0;
        var entry = new [] { Sides.Left, Sides.Right, Sides.Up, Sides.Down, Sides.None };
        for (int mask=0; mask<16; mask++) {
            var needed = new HashSet<Sides>();
            foreach (var face in entry)
                if (face != Sides.None && ((Sides)mask).HasFlag(face)) needed.Add(face);
            // Every sequence of four inputs over the five direction values.
            for (int sequence=0; sequence<625; sequence++) {
                var block = new TriggerCheck { _requiredSides = (Sides)mask };
                var seen = new HashSet<Sides>();
                int digits = sequence;
                for (int step=1; step<=4; step++) {
                    int d = digits % 5;
                    digits /= 5;
                    if (needed.Contains(entry[d])) seen.Add(entry[d]);
                    block.RegisterEntry((Vector2Int)d);
                    int expected = 0;
                    foreach (var face in seen) expected += (int)face;
                    if ((int)block._activeSides != expected ||
                        block.IsOpen != (needed.Count > 0 && needed.SetEquals(seen)) ||
                        block.refreshCount != seen.Count)
                        throw new Exception(string.Format("mask={0}, sequence={1}, step={2}",mask,sequence,step));
                    checks++;
                }
            }
        }
        return checks;
    }
}
"@
$count = [TriggerCheck]::Run()
if ($count -ne 40000) { throw "Unexpected count: $count" }
"PASS | 16 masks x 625 sequences x 4 steps = $count state checks"
