{ ... }: {
  # Синхронизация файлов между устройствами.
  # Системный сервис (а не home-manager), потому что это фоновый демон
  # вроде PipeWire из audio.nix: не привязан к графической сессии
  # и должен стартовать при загрузке системы.
  # Папки и устройства настраиваются через веб-интерфейс
  # (http://127.0.0.1:8384): их ID нельзя выразить декларативно заранее,
  # поэтому модуль не трогает то, что настроено руками
  # (overrideDevices/overrideFolders по умолчанию false).
  services.syncthing = {
    enable = true;

    user = "nurmalm";
    group = "users";

    # Всё пользовательское — в $HOME: дефолтная папка синка ~/Sync
    # (dataDir задаёт HOME процесса), конфиг — в XDG-каталоге.
    # В Syncthing 2.x база-индекс (SQLite) по умолчанию лежит в configDir
    # (опция databaseDir) — поэтому в юните --data совпадает с --config.
    dataDir = "/home/nurmalm";
    configDir = "/home/nurmalm/.config/syncthing";

    # 22000/TCP (протокол обмена) + 21027/UDP (local discovery).
    # Файрвол сейчас не включён, но опция самодокументирует интент
    # и правила заработают сами, если включим networking.firewall.
    openDefaultPorts = true;
  };
}
