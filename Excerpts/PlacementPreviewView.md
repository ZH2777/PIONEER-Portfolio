# PlacementPreviewView.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

배치 금지 칸에 X 표시를 그립니다. 표시용 오브젝트가 물리 충돌을 만들지 않도록 분리했습니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L64–65

수정 기록 `6a4074b`

```csharp
        private Mesh _blockedMesh;
        private Material _blockedMaterial;
```

### L113–120

수정 기록 `6a4074b`

```csharp
            // 금지 칸은 실행 중에도 바닥에 X로 표시한다. 렌더러만 만들며 물리 오브젝트는 생성하지 않는다.
            _blockedMaterial = new Material(_selectionMaterial) { name = "Placement blocked cells" };
            Color blockedColor = new Color(1f, 0.65f, 0.2f, 0.55f);
            _blockedMaterial.SetColor(BaseColorId, blockedColor);
            _blockedMaterial.SetColor(AccentColorId, blockedColor);
            _blockedMesh = new Mesh { name = "Placement blocked marks" };
            CreateMeshChild("Placement blocked marks", _blockedMesh, _blockedMaterial, _sortingOrder + 1);

```

### L141–142

수정 기록 `6a4074b`

```csharp
            if (_blockedMesh != null) Destroy(_blockedMesh);
            if (_blockedMaterial != null) Destroy(_blockedMaterial);
```

### L153

수정 기록 `6a4074b`

```csharp
            _blockedMesh.Clear();
```

### L171–172

수정 기록 `2f52b28`

```csharp
                    if (_mapGrid.IsInPlacementArea(cell) && !IsBorder(_mapGrid.GetTile(cell)))
                        _floorCells.Add(cell);
```

### L178

수정 기록 `6a4074b`

```csharp
            BuildBlockedMarks();
```

### L316–335

수정 기록 `6a4074b`

```csharp
        private void BuildBlockedMarks()
        {
            var vertices = new List<Vector3>();
            var triangles = new List<int>();
            foreach (Vector3Int cell in _floorCells)
            {
                if (!_mapGrid.IsPlacementBlocked(cell)) continue;
                Vector3 center = ToSurface(_mapGrid.CellToWorldCenter(cell), 1f);
                Vector3 diagonalA = (_xAxis + _yAxis) * 0.22f;
                Vector3 diagonalB = (_xAxis - _yAxis) * 0.22f;
                Vector3 widthA = diagonalB.normalized * (_cellSize * 0.025f);
                Vector3 widthB = diagonalA.normalized * (_cellSize * 0.025f);
                AddQuad(vertices, triangles, center - diagonalA - widthA, center + diagonalA - widthA,
                    center + diagonalA + widthA, center - diagonalA + widthA);
                AddQuad(vertices, triangles, center - diagonalB - widthB, center + diagonalB - widthB,
                    center + diagonalB + widthB, center - diagonalB + widthB);
            }
            ApplyMesh(_blockedMesh, vertices, triangles);
        }

```
