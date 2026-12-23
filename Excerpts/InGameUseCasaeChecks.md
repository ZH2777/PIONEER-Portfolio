# InGameUseCasaeChecks.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

목표 미달 클리어가 발생했는지 집계하고, 목표를 달성하면 클리어 화면이 표시되는지 확인합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L429

수정 기록 `be26c18`

```csharp
            // 목표 개수 미만 클리어가 없었는지 (탐색한 모든 런)
```

### L433

수정 기록 `be26c18`

```csharp
                if (record.Outcome == RunOutcome.Clear && record.Stars < _ball.Model.RequiredStarCount) badClear++;
```

### L435–436

수정 기록 `be26c18`

```csharp
            _result.AddUseCase(Group, "클리어 판정", "NFR: 목표 개수만큼 별을 얻지 않으면 클리어되지 않음(탐색한 모든 런)", badClear == 0,
                $"탐색 런 {allCases.Count}개 중 목표 개수 미만 클리어 {badClear}개");
```

### L487–488

수정 기록 `be26c18`

```csharp
                _result.AddUseCase(Group, "클리어 판정", "목표 개수의 별 획득 시 클리어 화면 표시",
                    cleared && _manager.CurrentState is ClearState && ValidationUtil.IsVisible(_clear) && _ball.Model.CollectedCount >= _ball.Model.RequiredStarCount,
```

### L506

수정 기록 `be26c18`

```csharp
                _result.AddUseCase(Group, "클리어 판정", "목표 개수의 별 획득 시 클리어 화면 표시", CheckStatus.Skip, "정답이 없어 클리어할 배치가 없습니다.");
```
