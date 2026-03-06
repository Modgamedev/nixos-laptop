{
  description = "Flake for Laptop, PC, Server";  # Описание флейка (допустимо любое)

  ###########################################################
  # Внешние источники, откуда берётся код, модули и функции #
  ###########################################################
  inputs = {
    nixpkgs-unstable.url     = "github:nixos/nixpkgs/nixos-unstable";  # Пакеты и модули NixOS нестабильной ветки
    nixpkgs-stable.url       = "github:nixos/nixpkgs/nixos-25.11";     # Пакеты и модули NixOS стабильной ветки 25.11 
    # Пакеты и модули Home-Manager
    home-manager = {
      url                    = "github:nix-community/home-manager";  
      inputs.nixpkgs.follows = "nixpkgs-unstable";                     # Home Manager берёт nixpkgs из указанного input (не тянет свои пакеты)
    };
    # Фреймворк оформления темы для NixOS и Home-Manager
    stylix = {
      url                    = "github:nix-community/stylix";        
      inputs.nixpkgs.follows = "nixpkgs-unstable";                     # Stylix берёт nixpkgs из указанного input (не тянет свои пакеты)
    };
  };

  ###########################################################
  #                 Конфигурации хостов                     #
  ###########################################################
  outputs = { self, nixpkgs-stable, nixpkgs-unstable, home-manager, stylix, ... } @inputs:

            ################ Переменные ###################
            # B1.1 ### Системные пакеты для ноутбука  #####
            ###############################################
    let
      laptop-system = [
        stylix.nixosModules.stylix
        ./system/stylix.nix
        ./system/00-common_system.nix                                     # Системные настройки для любой машины 
        ./system/10-hardware_laptop.nix                                   # Настройки железа
        ./system/11-brightnessctl_system.nix                              # Управление яркостью экрана
        ./system/12-udisks2_system.nix                                    # Сервис автомонтирование съёмных носителей
        ./system/15-bluetooth_system.nix                                  # Блютуз
        ./system/16-audio_system.nix
        ./system/20-tty_system.nix                                        # TTY: шрифт, приветствие, автологин
        ./system/30-iwd_system.nix                                        # Wi-Fi
        ./system/40-greetd_system.nix                                     # Логин менеджер
        ./system/50-users_system.nix                                      # Пользователеи, группы, права
        ./system/60-systemdboot_system.nix                                # UEFI загрузчик systemd-boot
        ./system/steam.nix
        ./system/amnezia.nix
      ];
             ###############################################
             # B1.2 # Пользовательские пакеты для ноутбука #
             ###############################################
      laptop-home = [
        ./home/00-common_home.nix                                         # Пользовательские настройки для любой машины 
        ./home/stylix.nix
                      # Окружение / рабочий стол
        #./home/gtk.nix                                                    # 
        ./home/niri/niri.nix                                              # Wayland-композитор
        ./home/waybar/waybar.nix                                          # Панель 
        ./home/mako/mako.nix                                              # Уведомления
                      # Терминалы / утилиты
        ./home/foot_home.nix                                              # Терминал
        ./home/bash.nix                                                   # Настройка bash (SHELL)
        ./home/dircolors.nix                                              # Цвета терминала
        ./home/fonts.nix                                                  # Шрифты для терминала и GUI
        ./home/delta.nix                                                  # Git diff tool
        ./home/bat.nix                                                    # Улучшенный cat для файлов
                          # Приложения
        ./home/neovim/neovim.nix                                          # Редактор кода
        ./home/unityhub.nix                                               # Игровой движок Unity
        ./home/firefox.nix                                                # Браузер
        ./home/git.nix                                                    # Контроль версий
        ./home/lazygit.nix
        ./home/udiskie.nix                                                # Авто-монтирование съемных носителей
        #./home/swaylock.nix                                               # Блокировка экрана
      ];
    in

    ###################################################################
    ##############    Секция C: Конфигурации для машин       ##########
    ###################################################################
    {
    nixosConfigurations = {
             ###############################################
             # С1.1 ####### Конфигурация ноутбука ##########
             ###############################################
      laptop = nixpkgs-unstable.lib.nixosSystem {                            #
        system = "x86_64-linux";                                             #
        modules = laptop-system ++ [                                         # Модули системные
          { networking.hostName = "laptop"; }                                # Имя хоста
          home-manager.nixosModules.home-manager                             # Модули Home-Manager 
          {
            home-manager = { 
              useGlobalPkgs = true; 
              useUserPackages = true;
              backupFileExtension = "backup"; 
              users.mod.imports = laptop-home;
            };
          }
        ];
      };
    };
  };
}

