# RotateReflector.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

반사판의 방향과 화면상 회전 상태를 저장하고 재시작하면 복원합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L4–5

수정 기록 `41186ce`

```csharp
using Pioneer.Ball;
using UnityEngine;
```

### L7–9

수정 기록 `41186ce`

```csharp

namespace Pioneer.Objects
{
```

### L12–19

수정 기록 `41186ce`

```csharp
    {
        [SerializeField] private Transform _visual;

        [SerializeField, InspectorName("Slash Orientation (/)")]
        [Tooltip("체크하면 / 방향, 해제하면 역슬래시 방향입니다.")]
        private bool _isSlash;
        private bool _savedIsSlash;
        private Quaternion _savedVisualRotation;
```

### L24

수정 기록 `41186ce`

빈 줄

### L27

수정 기록 `41186ce`

```csharp
        {
```

### L38

수정 기록 `41186ce`

```csharp
            BallMovement reflected = Rotate90Object.Reflect(current.Direction, _isSlash);
```

### L41–43

수정 기록 `41186ce`

```csharp
            return reflected;
        }

```

### L45–50

수정 기록 `41186ce`

```csharp
        public override void SaveRunState()
        {
            _savedIsSlash = _isSlash;
            _savedVisualRotation = _visual.localRotation;
        }

```

### L52–55

수정 기록 `41186ce`

```csharp
        public override void RestoreRunState()
        {
            _isSlash = _savedIsSlash;
            _visual.localRotation = _savedVisualRotation;
```

### L57

수정 기록 `41186ce`

```csharp
        }
```

### L65–66

수정 기록 `41186ce`

```csharp
    }
}
```
