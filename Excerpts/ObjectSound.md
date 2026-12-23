# ObjectSound.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

게임 관리자가 없는 단독 맵에서도 효과음을 재생하도록 했습니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L1

수정 기록 `3ae182d`

```csharp
using Pioneer.UI;
```

### L20–23

수정 기록 `3ae182d`

```csharp
            if (interactionClip == null) return;
            var audio = GameManager.Instance?.Audio;
            if (audio != null) audio.PlaySfx(interactionClip, audioSource);
            else audioSource.PlayOneShot(interactionClip); // 맵 씬 단독 실행
```

### L26

수정 기록 `3ae182d`

```csharp
}
```
