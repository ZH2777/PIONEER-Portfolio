# MapRoot.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

맵의 별 목표와 배치 영역을 게임 로직에서 사용할 수 있도록 연결합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L11

수정 기록 `be26c18`

```csharp
    [RequireComponent(typeof(MapStarGoal))]
```

### L18–19

수정 기록 `2f52b28`

```csharp
        [Tooltip("Optional tilemap defining the placement area. Leave empty to use Cell Bounds.")]
        [SerializeField] private Tilemap _placementArea;
```

### L32

수정 기록 `2f52b28`

```csharp
                if (_mapGrid == null) _mapGrid = new MapGrid(_grid, _objectTilemap, _cellBounds, _placementArea);
```

### L37–38

수정 기록 `be26c18`

```csharp
        public int RequiredStarCount => TryGetComponent<MapStarGoal>(out var goal)
            ? goal.RequiredStarCount : Pioneer.Ball.BallModel.DefaultRequiredStarCount;
```
