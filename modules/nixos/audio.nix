{ ... }: {
  # Аудио под студию (Bitwig): PipeWire в NixOS включён по умолчанию
  # (вместе с alsa/pulse/wireplumber), здесь только донастройка под DAW.
  security.rtkit.enable = true; # realtime-приоритет для PipeWire — ниже задержки, без щелчков
  services.pipewire = {
    # JACK-эмуляция: бэкенд «JACK» в Bitwig подключается напрямую к PipeWire
    # (модуль сам подставляет libjack от PipeWire через LD_LIBRARY_PATH).
    jack.enable = true;

    # Низкая задержка: quantum 256 @ 48 кГц ≈ 5.3 мс.
    # Если появятся щелчки/треск — подними quantum до 512 или 1024.
    extraConfig.pipewire."10-low-latency" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.quantum" = 256;
        "default.clock.min-quantum" = 32;
        "default.clock.max-quantum" = 2048;
      };
    };
  };
}
