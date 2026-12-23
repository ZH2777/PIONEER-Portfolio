# C# 기여 목록

[처음으로](../README.md) · [작업 이력](History.md)

2026년 12월 21일 main 기준으로 마지막 수정자가 제 계정인 줄을 모았습니다. 공백과 주석도 줄 수에 포함합니다. 줄 수는 변경 위치를 찾기 위한 정보입니다.

| 파일 | 수록 방식 | 해당 줄 / 전체 | 담당 내용 |
|---|---|---:|---|
| [MapStarGoalEditor.cs](../Source/Editor/MapStarGoalEditor.cs) | 전체 파일 | 58 / 58 | 설정이 빠졌거나 별이 부족한 맵을 경고합니다. |
| [TriggerSidesDrawer.cs](../Source/Editor/TriggerSidesDrawer.cs) | 전체 파일 | 21 / 21 | 에디터에서 블록의 필수 진입면을 선택합니다. |
| [BallController.cs](../Excerpts/BallController.md) | 본인 작성 구간 | 58 / 492 | 벽에서 되돌아올 때 같은 반사판이 두 번 작동하지 않도록 처리하고, 바람 도착 칸에서는 방향 복원보다 반사를 먼저 적용합니다. |
| [BallModel.cs](../Excerpts/BallModel.md) | 본인 작성 구간 | 45 / 102 | 맵별 목표 수를 관리하고 별 획득 개수로 클리어 여부를 판단합니다. |
| [DirectionalInteractor.cs](../Excerpts/DirectionalInteractor.md) | 본인 작성 구간 | 30 / 31 | 이동체가 어느 방향으로 블록에 진입했는지 전달합니다. |
| [IDirectionalInteractor.cs](../Source/Scripts/Ball/IDirectionalInteractor.cs) | 전체 파일 | 11 / 11 | 이동체가 진입 방향을 제공하는 공통 인터페이스입니다. |
| [MapGrid.cs](../Excerpts/MapGrid.md) | 본인 작성 구간 | 16 / 102 | 배치 영역과 금지 타일을 구분합니다. 배치 영역 제한은 공이나 바람의 이동에 적용하지 않습니다. |
| [MapRoot.cs](../Excerpts/MapRoot.md) | 본인 작성 구간 | 6 / 217 | 맵의 별 목표와 배치 영역을 게임 로직에서 사용할 수 있도록 연결합니다. |
| [MapStarGoal.cs](../Source/Scripts/MapObject/MapStarGoal.cs) | 전체 파일 | 21 / 21 | 클리어에 필요한 별 개수를 맵마다 지정합니다. |
| [MapTestDriver.cs](../Excerpts/MapTestDriver.md) | 본인 작성 구간 | 2 / 120 | 주석 처리된 테스트 예시의 별 획득 로그를 맵별 목표에 맞췄습니다. |
| [PlacementBlockedTile.cs](../Source/Scripts/MapObject/PlacementBlockedTile.cs) | 전체 파일 | 25 / 25 | 플레이어가 오브젝트를 놓을 수 없는 칸을 표시합니다. |
| [ReverseBallTile.cs](../Source/Scripts/MapObject/ReverseBallTile.cs) | 전체 파일 | 51 / 51 | 데칼코마니 공을 맵에 배치하는 타일입니다. |
| [ReverseBallController.cs](../Excerpts/ReverseBallController.md) | 본인 작성 구간 | 226 / 233 | 원본 공의 변위를 반대로 적용합니다. 별을 얻거나 사망했을 때 두 공의 상태를 연결합니다. |
| [Rotate90Object.cs](../Excerpts/Rotate90Object.md) | 본인 작성 구간 | 5 / 42 | 입력 방향의 두 축을 맞바꾸고 반사판 기울기에 따라 부호를 정합니다. |
| [RotateReflector.cs](../Excerpts/RotateReflector.md) | 본인 작성 구간 | 32 / 66 | 반사판의 방향과 화면상 회전 상태를 저장하고 재시작하면 복원합니다. |
| [Trigger.cs](../Source/Scripts/Obstacle/Trigger.cs) | 전체 파일 | 213 / 213 | 필요한 면에 처음 진입할 때만 상태를 갱신하고, 모든 조건을 만족하면 내부 오브젝트를 켭니다. |
| [ObjectSound.cs](../Excerpts/ObjectSound.md) | 본인 작성 구간 | 6 / 26 | 게임 관리자가 없는 단독 맵에서도 효과음을 재생하도록 했습니다. |
| [InGameManager.cs](../Excerpts/InGameManager.md) | 본인 작성 구간 | 2 / 176 | 클리어 전환 조건을 설명한 주석 두 줄입니다. |
| [InGameUIController.cs](../Excerpts/InGameUIController.md) | 본인 작성 구간 | 1 / 462 | 현재 남은 변경은 닫는 중괄호 한 줄로, 기능 구현 실적에서 제외했습니다. |
| [MapLoader.cs](../Excerpts/MapLoader.md) | 본인 작성 구간 | 28 / 222 | 맵을 로드할 때 필요한 별 수를 읽고 공에 전달합니다. |
| [ClearState.cs](../Excerpts/ClearState.md) | 본인 작성 구간 | 1 / 21 | 클리어 상태의 역할을 설명한 주석입니다. |
| [PlacementPreviewView.cs](../Excerpts/PlacementPreviewView.md) | 본인 작성 구간 | 36 / 423 | 배치 금지 칸에 X 표시를 그립니다. 표시용 오브젝트가 물리 충돌을 만들지 않도록 분리했습니다. |
| [AudioController.cs](../Excerpts/AudioController.md) | 본인 작성 구간 | 8 / 138 | 전달받은 음원에 효과음 믹서 그룹을 지정해 재생합니다. |
| [GameManager.cs](../Excerpts/GameManager.md) | 본인 작성 구간 | 66 / 266 | 진행도 및 음량을 읽고 변경된 항목을 저장합니다. |
| [TitleUIController.cs](../Excerpts/TitleUIController.md) | 본인 작성 구간 | 2 / 241 | 타이틀 화면의 설정 변경과 저장 동작을 연결합니다. |
| [LocalSaveRepository.cs](../Excerpts/LocalSaveRepository.md) | 본인 작성 구간 | 46 / 69 | 진행도는 임시 파일을 거쳐 저장하고 음량은 PlayerPrefs에 기록합니다. |
| [ProgressData.cs](../Excerpts/ProgressData.md) | 본인 작성 구간 | 2 / 40 | 저장한 진행도를 읽을 때 맵 목록의 유효성을 확인합니다. |
| [InGameUseCasaeChecks.cs](../Excerpts/InGameUseCasaeChecks.md) | 본인 작성 구간 | 7 / 739 | 목표 미달 클리어가 발생했는지 집계하고, 목표를 달성하면 클리어 화면이 표시되는지 확인합니다. |
| [SimEngine.cs](../Excerpts/SimEngine.md) | 본인 작성 구간 | 5 / 2238 | 시뮬레이션의 별 획득과 목표 판정에 참여한 구간입니다. |
| [SimModel.cs](../Excerpts/SimModel.md) | 본인 작성 구간 | 2 / 256 | 시뮬레이션에서 맵별 목표를 저장합니다. |
| [SimModelBuilder.cs](../Excerpts/SimModelBuilder.md) | 본인 작성 구간 | 2 / 620 | 맵의 목표 정보를 시뮬레이션 모델에 전달합니다. |
