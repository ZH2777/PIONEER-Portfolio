# GameManager.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

진행도 및 음량을 읽고 변경된 항목을 저장합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L3–5

수정 기록 `b2c7a84`

```csharp
// 비고: 씬 전환 후에도 유지되며 클리어 기록을 로컬 파일에 저장한다.
using System;
using System.IO;
```

### L12

수정 기록 `b2c7a84`

```csharp
    // 전역 진입점 싱글톤: 클리어 기록 저장, 해금 판정, 선택 맵 전달, 씬 전환
```

### L23–24

수정 기록 `b2c7a84`

```csharp
        private bool _progressDirty;
        private bool _settingsDirty;
```

### L60–62

수정 기록 `b2c7a84`

```csharp
            _saveRepository = new LocalSaveRepository(Path.Combine(Application.persistentDataPath, "progress.json"));
            _settings = _saveRepository.LoadSettings();
            _progress = _saveRepository.LoadProgress();
```

### L116

수정 기록 `3ae182d`

```csharp
            ApplyVolumeChange();
```

### L123

수정 기록 `3ae182d`

```csharp
            ApplyVolumeChange();
```

### L130–135

수정 기록 `3ae182d`, `b2c7a84`

```csharp
            ApplyVolumeChange();
        }

        private void ApplyVolumeChange()
        {
            _settingsDirty = true;
```

### L137–150

수정 기록 `b2c7a84`

```csharp
        }

        public void SavePendingSettings()
        {
            if (!_settingsDirty) return;
            try
            {
                _saveRepository.SaveSettings(_settings);
                _settingsDirty = false;
            }
            catch (PlayerPrefsException error)
            {
                Debug.LogWarning($"볼륨 설정을 저장하지 못했습니다: {error.Message}");
            }
```

### L199–232

수정 기록 `b2c7a84`

```csharp
            if (mapId == null) return;
            if (!_progress.IsCleared(mapId))
            {
                _progress.MarkCleared(mapId);
                _progressDirty = true;
            }
            SavePendingProgress();
        }

        private void OnApplicationPause(bool paused)
        {
            if (!paused) return;
            SavePendingSettings();
            SavePendingProgress();
        }

        private void OnApplicationQuit()
        {
            SavePendingSettings();
            SavePendingProgress();
        }

        private void SavePendingProgress()
        {
            if (!_progressDirty) return;
            try
            {
                _saveRepository.SaveProgress(_progress);
                _progressDirty = false;
            }
            catch (Exception error) when (error is IOException || error is UnauthorizedAccessException)
            {
                Debug.LogWarning($"클리어 기록 저장을 다시 시도할 예정입니다: {error.Message}");
            }
```

### L266

수정 기록 `b2c7a84`

```csharp
}
```
