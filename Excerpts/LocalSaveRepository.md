# LocalSaveRepository.cs

[개요](../README.md) · [코드 목록](../docs/Code.md) · [작업 이력](../docs/History.md)

진행도는 임시 파일을 거쳐 저장하고 음량은 PlayerPrefs에 기록합니다.

공동 작업 파일에서 제가 수정한 줄만 발췌했습니다. L은 팀 프로젝트의 줄 번호이며, 각 구간은 독립 실행용 코드가 아닙니다.

### L5–6

수정 기록 `b2c7a84`

```csharp
using System.IO;
using UnityEngine;
```

### L13–15

수정 기록 `b2c7a84`

```csharp
        private const string MasterVolumeKey = "audio.masterVolume";
        private const string SfxVolumeKey = "audio.sfxVolume";
        private const string BgmVolumeKey = "audio.bgmVolume";
```

### L19

수정 기록 `b2c7a84`

```csharp
        public LocalSaveRepository(string progressFilePath) => _progressFilePath = progressFilePath;
```

### L22–29

수정 기록 `b2c7a84`

```csharp
        public SettingsData LoadSettings()
        {
            var settings = SettingsData.CreateDefault();
            settings.MasterVolume = Mathf.Clamp01(PlayerPrefs.GetFloat(MasterVolumeKey, settings.MasterVolume));
            settings.SfxVolume = Mathf.Clamp01(PlayerPrefs.GetFloat(SfxVolumeKey, settings.SfxVolume));
            settings.BgmVolume = Mathf.Clamp01(PlayerPrefs.GetFloat(BgmVolumeKey, settings.BgmVolume));
            return settings;
        }
```

### L32–38

수정 기록 `b2c7a84`

```csharp
        public void SaveSettings(SettingsData settings)
        {
            PlayerPrefs.SetFloat(MasterVolumeKey, settings.MasterVolume);
            PlayerPrefs.SetFloat(SfxVolumeKey, settings.SfxVolume);
            PlayerPrefs.SetFloat(BgmVolumeKey, settings.BgmVolume);
            PlayerPrefs.Save();
        }
```

### L41–56

수정 기록 `b2c7a84`

```csharp
        public ProgressData LoadProgress()
        {
            try
            {
                var progress = JsonUtility.FromJson<ProgressData>(File.ReadAllText(_progressFilePath));
                if (progress != null && progress.HasMapList) return progress;
                Debug.LogWarning("클리어 기록의 맵 목록을 읽을 수 없습니다.");
            }
            catch (FileNotFoundException) { }
            catch (DirectoryNotFoundException) { }
            catch (Exception error) when (error is IOException || error is UnauthorizedAccessException || error is ArgumentException)
            {
                Debug.LogWarning($"클리어 기록을 불러오지 못했습니다: {error.Message}");
            }
            return new ProgressData();
        }
```

### L59–67

수정 기록 `b2c7a84`

```csharp
        public void SaveProgress(ProgressData progress)
        {
            string temporaryPath = _progressFilePath + ".tmp";
            File.WriteAllText(temporaryPath, JsonUtility.ToJson(progress, true));
            if (File.Exists(_progressFilePath))
                File.Replace(temporaryPath, _progressFilePath, null);
            else
                File.Move(temporaryPath, _progressFilePath);
        }
```
