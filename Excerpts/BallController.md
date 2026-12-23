# BallController.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

벽에서 되돌아올 때 같은 반사판이 두 번 작동하지 않도록 처리하고, 바람 도착 칸에서는 방향 복원보다 반사를 먼저 적용합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L13

수정 기록 `f7d9d16`

```csharp
    public class BallController : MonoBehaviour, IDirectionalInteractor
```

### L30–31

수정 기록 `3ae182d`

```csharp
        // 벽 반사 직후 상호 작용한 반사판. 이탈 전 추가 Enter에 의한 중복 반사를 막는다.
        private GridObject _wallReturnReflector;
```

### L63–64

수정 기록 `f7d9d16`

```csharp
        // 방향 블록에 현재 이동 방향만 제공한다.
        public Vector2Int InteractionDirection => _currentMovement?.Direction ?? Vector2Int.zero;
```

### L127–129

수정 기록 `6272898`

```csharp
            // 바람 도착 칸의 반사판은 정렬 스텝 계산에 오차가 있어도 바람 이동이 끝나는 스텝에 적용한다.
            // 원래 방향을 먼저 복원하면 실제로 밀려온 방향이 아닌 방향으로 반사될 수 있다.
            if (HasPendingChange && (_alignStepsRemaining <= 0 || IsTemporaryEndReflection()))
```

### L159–160

수정 기록 `3ae182d`

```csharp
            // 복귀 칸에서 이미 반사했으므로 스냅 이후 발생한 진입 이벤트는 다시 적용하지 않는다.
            if (_wallReturnReflector != null && ReferenceEquals(movementChanger, _wallReturnReflector)) return;
```

### L187–189

수정 기록 `3ae182d`

```csharp
            // 반사판을 벗어난 뒤 다시 접근할 때는 정상적으로 상호작용할 수 있게 한다.
            if (_wallReturnReflector != null && other.gameObject == _wallReturnReflector.gameObject)
                _wallReturnReflector = null;
```

### L197–198

수정 기록 `3ae182d`

```csharp
            // 새 스폰에 이전 맵의 반사판 중복 방지 기록을 넘기지 않는다.
            _wallReturnReflector = null;
```

### L303–313

수정 기록 `6272898`

```csharp
        // 임시 이동의 도착 칸에 예약된 일반·회전 반사판만 처리 시점을 맞춘다.
        // 벽·포탈·파이프 등 다른 오브젝트와 도착 칸 밖의 예약은 기존 정렬 순서를 유지한다.
        private bool IsTemporaryEndReflection()
        {
            if (!HasTimedTemporary || _temporaryStepsRemaining > 0) return false;
            if (!(_pendingMovementChanger is Rotate90Object) && !(_pendingMovementChanger is RotateReflector))
                return false;

            return _mapGrid.WorldToCell(_pendingSnapPosition) == _mapGrid.WorldToCell(_temporaryEndPosition);
        }

```

### L338–340

수정 기록 `3ae182d`

```csharp
            // 파괴 가능한 벽은 ApplyState에서 부서져 IsSolid가 바뀔 수 있으므로, 변경 전 값과 진입 방향을 보관한다.
            bool wasSolid = movementChanger != null && movementChanger.IsSolid;
            Vector2Int incoming = _currentMovement.Direction;
```

### L347–365

수정 기록 `3ae182d`

```csharp
            // 실제로 반대 방향으로 튕긴 경우만 재처리한다. 쇠 공이 파괴 가능한 벽을 부수고 직진하는 경우는 제외한다.
            if (wasSolid && _currentMovement.Direction == -incoming && movementChanger is GridObject obstacle)
                ApplyWallReturnReflection(obstacle);
        }

        // 벽 앞 칸으로 돌아오면 Enter가 다시 발생하지 않아도 그 칸의 반사판만 한 번 적용한다.
        private void ApplyWallReturnReflection(GridObject obstacle)
        {
            MapRoot map = obstacle.GetComponentInParent<MapRoot>();
            if (map == null) return;

            // 공은 이미 벽 앞 칸 중앙으로 스냅된 상태다. 해당 칸의 오브젝트를 조회한다.
            GridObject reflector = map.GetObjectAt(_mapGrid.WorldToCell(Rigid.position));
            // 일반·회전 반사판만 대상으로 하며 다른 오브젝트의 효과는 재실행하지 않는다.
            if (!(reflector is Rotate90Object) && !(reflector is RotateReflector)) return;

            // 스냅으로 새 Enter가 발생하는 경우에도 같은 복귀를 중복 처리하지 않는다.
            _wallReturnReflector = reflector;
            // 벽에서 튕긴 방향을 입력으로 사용하며, 회전·효과음도 기존 반사판 로직을 따른다.
```

### L372–373

수정 기록 `6272898`

```csharp
            bool reflectsTemporary = _currentMovement.IsTemporary &&
                (source is Rotate90Object || source is RotateReflector);
```

### L378–383

수정 기록 `6272898`

```csharp
            // 반사판의 영구 이동이 바람 이동을 대체했으므로 이전 방향 복귀 기록도 끝낸다.
            if (reflectsTemporary && !_currentMovement.IsTemporary)
            {
                _suspendedMovements.Clear();
                _temporaryStepsRemaining = 0;
            }
```

### L477–478

수정 기록 `3ae182d`

```csharp
            // 실행 시작·정지 후에도 이전 반사판이 무시되지 않도록 함께 초기화한다.
            _wallReturnReflector = null;
```
