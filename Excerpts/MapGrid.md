# MapGrid.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

배치 영역과 금지 타일을 구분합니다. 배치 영역 제한은 공이나 바람의 이동에 적용하지 않습니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L16

수정 기록 `2f52b28`

```csharp
        private readonly Tilemap _placementArea;
```

### L21

수정 기록 `2f52b28`

```csharp
        public MapGrid(Grid grid, Tilemap objectTilemap, BoundsInt cellBounds, Tilemap placementArea = null)
```

### L26

수정 기록 `2f52b28`

```csharp
            _placementArea = placementArea;
```

### L85–96

수정 기록 `2f52b28`, `6a4074b`

```csharp
        // 배치 금지 표시는 오브젝트가 없더라도 타일 자체가 칸을 점유한다.
        public bool IsPlacementBlocked(Vector3Int cell)
        {
            return _objectTilemap.GetTile(cell) is PlacementBlockedTile;
        }

        // 플레이어 배치 전용 판정. 공·빔·바람·이동 블록의 이동 판정에는 사용하지 않는다.
        public bool IsInPlacementArea(Vector3Int cell)
        {
            return IsInside(cell) && (_placementArea == null || _placementArea.HasTile(cell));
        }

```

### L99

수정 기록 `2f52b28`

```csharp
            return IsInPlacementArea(cell) && !IsSpawnCell(cell) && !_objectTilemap.HasTile(cell);
```
