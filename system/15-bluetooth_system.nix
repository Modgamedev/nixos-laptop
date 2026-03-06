##                Имя: 11-brightnessctl_system.nix                 ##
##       Цель: Установка CLI-утилиты управления яркостью экрана    ##
#####################################################################
{ ... }:

{
  hardware.bluetooth = {
    enable = true;        # включает сервис bluetooth (bluez)
    powerOnBoot = true;   # включает адаптер при загрузке

    settings = {
      General = {
        AutoEnable = true;       # автоматически включает контроллер
        FastConnectable = true;  # быстрее reconnect (умеренный рост энергопотребления)
      };
    };
  };
}

