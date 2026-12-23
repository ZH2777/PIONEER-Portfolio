# BallModel.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

맵별 목표 수를 관리하고 별 획득 개수로 클리어 여부를 판단합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L11

수정 기록 `be26c18`

```csharp
        public const int DefaultRequiredStarCount = 3;
```

### L14–16

수정 기록 `be26c18`

```csharp
        private int _requiredStarCount = DefaultRequiredStarCount;
        private bool _cleared;
        private BallModel _starSource;
```

### L22–42

수정 기록 `be26c18`

```csharp
        public int CollectedCount => _starSource != null ? _starSource.CollectedCount : _collectedCount;
        public int RequiredStarCount => _starSource != null ? _starSource.RequiredStarCount : _requiredStarCount;

        // 새 맵의 목표를 적용하고 이전 맵의 획득 진행을 비운다.
        public void ConfigureStarGoal(int requiredStarCount)
        {
            if (requiredStarCount < 1) throw new ArgumentOutOfRangeException(nameof(requiredStarCount));
            if (_starSource != null)
            {
                _starSource.ConfigureStarGoal(requiredStarCount);
                return;
            }
            _requiredStarCount = requiredStarCount;
            ResetStars();
        }

        // 추종체의 별 진행만 원본에 연결한다. 재질과 사망 상태는 각 공이 관리한다.
        internal void SetStarSource(BallModel source)
        {
            _starSource = source;
        }
```

### L65

수정 기록 `be26c18`

```csharp
        // 맵의 목표에 도달한 런에서 한 번만 클리어를 알린다.
```

### L68–76

수정 기록 `be26c18`

```csharp
            if (CollectedCount >= RequiredStarCount) return;

            if (_starSource != null)
            {
                _starSource.CollectStar();
                StarCollected?.Invoke();
                return;
            }

```

### L78–79

수정 기록 `be26c18`

```csharp
            bool reachedGoal = !_cleared && _collectedCount >= _requiredStarCount;
            if (reachedGoal) _cleared = true;
```

### L81

수정 기록 `be26c18`

```csharp
            if (reachedGoal) Cleared?.Invoke();
```

### L93–97

수정 기록 `be26c18`

```csharp
            if (_starSource != null)
            {
                _starSource.ResetStars();
                return;
            }
```

### L99

수정 기록 `be26c18`

```csharp
            _cleared = false;
```

### L102

수정 기록 `be26c18`

```csharp
}
```
