# PIONEER 게임 플레이

[QA 포트폴리오로 돌아가기](../README.md)

**[Windows 64비트 다운로드 (ZIP, 36.9MB)](https://github.com/ZH2777/PIONEER-Portfolio/releases/download/win64-b758a4c/PIONEER_Win64_b758a4c.zip)** · [릴리스 및 빌드 정보](https://github.com/ZH2777/PIONEER-Portfolio/releases/tag/win64-b758a4c)

## 실행 방법

1. Windows 64비트용 `PIONEER_Win64_b758a4c.zip`을 내려받습니다.
2. ZIP 전체를 한 폴더에 압축 해제합니다.
3. `PIONEER_Data` 폴더와 같은 위치에 있는 `PIONEER.exe`를 실행합니다. Unity 설치는 필요하지 않습니다.

## 포트폴리오 5~7쪽과 함께 볼 스테이지

오브젝트를 배치해 공의 경로를 바꾸고 맵마다 정해진 개수만큼 별을 모으면 클리어합니다.

| 스테이지 | 개발 중 발견한 문제 | 현재 맵에서 확인할 점 |
|---|---|---|
| **2-9** | 별 세 개가 아래쪽에 모여 있어 위쪽 장치를 일부 건너뛸 수 있었습니다. | 별의 위치를 따라가며 바람과 반사판이 공의 경로를 어떻게 바꾸는지 살펴보세요. |
| **2-12** | 위쪽 회전 반사판 두 개를 거치지 않고도 클리어할 수 있었습니다. | 주황색 X가 표시된 칸과 옆의 일반 칸에 같은 오브젝트를 놓아 보세요. 공은 두 칸 모두 지나가지만 오브젝트는 일반 칸에만 놓을 수 있습니다. |

[맵 테스트와 변경 과정](History.md) · [반사판 상호작용과 회귀 테스트](QA.md)
