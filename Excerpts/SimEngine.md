# SimEngine.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

시뮬레이션의 별 획득과 목표 판정에 참여한 구간입니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L1193

수정 기록 `be26c18`

```csharp
        // BallModel.CollectStar와 같은 맵별 목표를 사용한다.
```

### L1196–1197

수정 기록 `be26c18`

```csharp
            int required = Math.Max(1, _map.RequiredStarCount);
            if (_stars >= required) return;
```

### L1199

수정 기록 `be26c18`

```csharp
            if (_stars >= required)
```

### L2238

수정 기록 `be26c18`

```csharp
}
```
