using { /Fortnite.com/Devices }      # Post-Process & Audio Player 両方ともここ
using { /Verse.org/Simulation }

intro_effects_device := class(creative_device):

    # 20 秒後に演出トリガ
    @editable
    IntroDelay : float = 22.0

    # 紫色にするポストプロセスデバイス
    @editable
    DayPurple  : post_process_device = post_process_device{}

    # 雷鳴を鳴らすオーディオプレーヤー
    @editable
    ThunderSFX : audio_player_device = audio_player_device{}

    OnBegin<override>()<suspends> : void =
        # ゲーム開始時は念のため両方 OFF
        DayPurple.Disable()
        ThunderSFX.Stop()

        Sleep(IntroDelay)          # 0-20 秒：通常空／無音

        # 20 秒目に演出発動（戻さなくて可）
        DayPurple.Enable()         # 空を紫へ固定
        ThunderSFX.Play()          # 雷鳴１回再生
