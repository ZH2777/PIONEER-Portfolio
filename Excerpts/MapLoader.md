# MapLoader.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

맵을 로드할 때 필요한 별 수를 읽고 공에 전달합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L8

수정 기록 `be26c18`

```csharp
using Pioneer.ReverseBall;
```

### L137–139

수정 기록 `be26c18`

```csharp
            if (!_currentMap.TryGetComponent<MapStarGoal>(out _))
                Debug.LogWarning($"[MapLoader] '{scene.name}'에 MapStarGoal이 없어 기본 별 목표를 사용합니다.", _currentMap);
            if (_ball != null) _ball.Model.ConfigureStarGoal(_currentMap.RequiredStarCount);
```

### L141

수정 기록 `be26c18`

```csharp
            PlaceReverseBalls(scene, _currentMap);
```

### L198–220

수정 기록 `be26c18`

```csharp

        // 맵에 배치한 추종체의 위치를 스폰 칸으로 정하고 InGame 씬의 원본 공에 연결한다
        private void PlaceReverseBalls(Scene scene, MapRoot map)
        {
            if (_ball == null) return;

            foreach (GameObject root in scene.GetRootGameObjects())
            {
                foreach (ReverseBallController follower in root.GetComponentsInChildren<ReverseBallController>(true))
                {
                    Vector3Int spawnCell = map.MapGrid.WorldToCell(follower.transform.position);
                    follower.SetSpawn(map.MapGrid, spawnCell);
                    BindReverseBall(follower, map);
                }
            }
        }

        // 맵 연결 후 타일이 생성한 추종체도 같은 원본에 연결한다
        public void BindReverseBall(ReverseBallController follower, MapRoot map)
        {
            if (_ball == null || map != _currentMap) return;
            follower.SetSource(_ball);
        }
```
