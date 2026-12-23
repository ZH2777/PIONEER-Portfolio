# DirectionalInteractor.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

이동체가 어느 방향으로 블록에 진입했는지 전달합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L1–19

수정 기록 `b63099d`

```csharp
using UnityEngine;

namespace Pioneer.Objects
{
    // 공 이외 Rigidbody2D 이동체용. 방향 활성화에만 참여하며 공 전용 효과는 실행하지 않는다.
    [RequireComponent(typeof(Rigidbody2D))]
    [DisallowMultipleComponent]
    public class DirectionalInteractor : MonoBehaviour, IDirectionalInteractor
    {
        [SerializeField] private bool _canInteract = true;
        private Rigidbody2D _body;

        private void Awake() { _body = GetComponent<Rigidbody2D>(); }

        public Vector2Int InteractionDirection
        {
            get
            {
                if (!isActiveAndEnabled || !_canInteract || _body == null) return Vector2Int.zero;
```

### L21–31

수정 기록 `b63099d`

```csharp
                if (velocity.sqrMagnitude < 0.000001f) return Vector2Int.zero;
                // 격자에 맞춰 큰 속도 성분을 사용한다. 정확한 대각선은 X축 우선이다.
                return Mathf.Abs(velocity.x) >= Mathf.Abs(velocity.y)
                    ? new Vector2Int(velocity.x > 0f ? 1 : -1, 0)
                    : new Vector2Int(0, velocity.y > 0f ? 1 : -1);
            }
        }

        public void SetInteractionEnabled(bool enabled) { _canInteract = enabled; }
    }
}
```
