# AudioController.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

전달받은 음원에 효과음 믹서 그룹을 지정해 재생합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L97–104

수정 기록 `3ae182d`

```csharp
        public void PlaySfx(AudioClip clip, AudioSource source)
        {
            if (clip == null || source == null) return;
            if (_sfxSource != null)
                source.outputAudioMixerGroup = _sfxSource.outputAudioMixerGroup;
            source.PlayOneShot(clip);
        }

```
