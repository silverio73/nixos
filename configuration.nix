# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Africa/Maputo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
 # services.xserver.displayManager.gdm.enable = true;
  #services.xserver.desktopManager.gnome.enable = true;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

 # nixpkgs.config.allowUnfree = true;


  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "altgr-intl";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.soliveira = {
    isNormalUser = true;
    description = "Silvério Oliveira";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = false;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vscode
    git
    postman
    qbittorrent
    pkgs.php84
    pkgs.php84Packages.composer
   # nodejs_20
    google-chrome
    jetbrains.phpstorm
    libreoffice-fresh
    hunspell           # Para correção ortográfica
    hunspellDicts.pt_PT
    corefonts        # Aqui está a Times New Roman, Arial, Comic Sans, etc.
    vista-fonts       # Aqui tens a Calibri e Cambria
    google-fonts

    gimp
   
    prisma-engines
    nodePackages.prisma
    openssl   

    beekeeper-studio
    video-downloader
    pkgs.nodejs_22
    laravel    
    yarn
   dbeaver-bin

    onlyoffice-desktopeditors
   
    wasistlos
    nettools

    burpsuite      # Proxy para teste de segurança web [citation:1]
    sqlmap         # Detecção de SQL injection
    nikto          # Scanner de vulnerabilidades web
    gobuster       # Força bruta de diretórios
    ffuf           # Fuzzing web


    metasploit     # Framework de exploração
    exploitdb      # Base de exploits
   
    armitage
    postgresql




    python3
    python3Packages.pip
    python3Packages.virtualenv

    theharvester   # Coleta de emails e subdomínios
    recon-ng       # Framework OSINT

    aircrack-ng    # Suite para auditoria Wi-Fi
    airgeddon      # Script para ataques Wi-Fi
    bettercap      # MITM framework

    john           # John the Ripper
    hydra          # Força bruta de logins
    hashcat        # Quebra de hashes (precisa de GPU)
    

    nmap           # Scanner de portas
    masscan        # Scanner de portas rápido
    wireshark      # Analisador de pacotes
    tcpdump
    # Multimédia e Utilidade
    vlc
    bitwarden-desktop  # Recomendado para as tuas senhas do Supabase
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  ];






  services.power-profiles-daemon.enable = false;

  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      START_CHARGE_THRESH_BAT0 = 40;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };



services.postgresql = {
    enable = true;
    package = pkgs.postgresql_16;
    
    # Adicionamos "silverio" à lista para o NixOS ficar satisfeito
    ensureDatabases = [ "lions_fashion_db" "silverio" ]; 
    
    ensureUsers = [
      {
        name = "silverio";
        ensureDBOwnership = true;
      }
    ];

    authentication = pkgs.lib.mkOverride 10 ''
      local   all             all                                     trust
      host    all             all             127.0.0.1/32            md5
      host    all             all             ::1/128                 md5
    '';
  };



  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  nixpkgs.config.permittedInsecurePackages = [
    "beekeeper-studio-5.3.4"
  ];


# 1. ZRAM: Cria RAM virtual comprimida (Essencial para os teus 12GB voarem)
  zramSwap.enable = true;
  zramSwap.memoryPercent = 50;

  # 2. Limpeza de "Lixo": Mantém o SSD de 160GB sempre com espaço
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # 3. Thermald: Impede que o T460 "frite" ao compilar Laravel
  services.thermald.enable = true;

  # 4. Performance do Disco (SSD)
  fileSystems."/".options = [ "noatime" "nodiratime" "discard" ];

hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver # <--- O nome correto é este agora
    ];
  };


# Limita o tamanho dos logs para não encher o SSD de 160GB
  services.journald.extraConfig = "SystemMaxUse=100M";

  # Melhora a resposta do sistema sob carga pesada
  services.earlyoom.enable = true;


environment.variables = {
    PRISMA_QUERY_ENGINE_LIBRARY = "${pkgs.prisma-engines}/lib/libquery_engine.node";
    PRISMA_QUERY_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/query-engine";
    PRISMA_SCHEMA_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/schema-engine";
    PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING = "1";
  };
    # Ajuda a poupar bateria sem desligar o Wi-Fi bruscamente
    # Mantém a fluidez da ligação
   # PCIE
}
