# Rotate90Object.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

입력 방향의 두 축을 맞바꾸고 반사판 기울기에 따라 부호를 정합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L23

수정 기록 `41186ce`

```csharp
        {
```

### L36–39

수정 기록 `41186ce`

```csharp
        internal static BallMovement Reflect(Vector2Int direction, bool isSlash)
        {
            var reflected = new Vector2Int(direction.y, direction.x);
            return BallMovement.Straight(isSlash ? reflected : -reflected);
```
