{
  config,
  lib,
  pkgs,
  ...
}:
let
  brandAssets = ../branding/assets;

  vkPlymouth = pkgs.stdenvNoCC.mkDerivation {
    pname = "plymouth-theme-vk";
    version = "1.0.0";
    dontUnpack = true;
    installPhase = ''
      mkdir -p "$out/share/plymouth/themes/vk"
      cp ${brandAssets}/logo-mark-512.png "$out/share/plymouth/themes/vk/logo.png"
      cat > "$out/share/plymouth/themes/vk/vk.plymouth" <<EOF
[Plymouth Theme]
Name=VK
Description=VK — Private family OS
ModuleName=script

[script]
ImageDir=$out/share/plymouth/themes/vk
ScriptFile=$out/share/plymouth/themes/vk/vk.script
EOF
      cat > "$out/share/plymouth/themes/vk/vk.script" <<'EOF'
Window.SetBackgroundTopColor(0.05, 0.08, 0.11);
Window.SetBackgroundBottomColor(0.11, 0.16, 0.22);

logo.image = Image("logo.png");
logo.image = logo.image.Scale(256, 256);
logo.sprite = Sprite(logo.image);
logo.sprite.SetX(Window.GetWidth() / 2 - logo.image.GetWidth() / 2);
logo.sprite.SetY(Window.GetHeight() / 2 - logo.image.GetHeight() / 2);

fun refresh_callback()
{
}

Plymouth.SetRefreshFunction(refresh_callback);
EOF
    '';
  };

  vkWallpaper = pkgs.stdenvNoCC.mkDerivation {
    pname = "vk-wallpaper";
    version = "1.0.0";
    dontUnpack = true;
    installPhase = ''
      mkdir -p "$out/share/wallpapers/VK/contents/images"
      cp ${brandAssets}/wallpaper-3840x2160.png \
        "$out/share/wallpapers/VK/contents/images/3840x2160.png"
      # Also provide a common desktop size alias
      cp ${brandAssets}/wallpaper-3840x2160.png \
        "$out/share/wallpapers/VK/contents/images/1920x1080.png"
      cat > "$out/share/wallpapers/VK/metadata.json" <<EOF
{
  "KPlugin": {
    "Id": "VK",
    "Name": "VK",
    "Description": "VK — Private family OS",
    "License": "LicenseRef-Proprietary-Family",
    "Authors": []
  }
}
EOF
    '';
  };

  vkSddm = pkgs.stdenvNoCC.mkDerivation {
    pname = "sddm-theme-vk";
    version = "1.0.0";
    dontUnpack = true;
    installPhase = ''
      mkdir -p "$out/share/sddm/themes/vk"
      cp ${brandAssets}/wallpaper-3840x2160.png "$out/share/sddm/themes/vk/background.png"
      cp ${brandAssets}/logo-horizontal.png "$out/share/sddm/themes/vk/logo.png"
      cat > "$out/share/sddm/themes/vk/metadata.desktop" <<EOF
[SddmGreeterTheme]
Name=VK
Description=VK — Private family OS
Author=VK
Copyright=(c) family
License=Proprietary-Family
Type=sddm-theme
Version=1.0.0
Website=
Screenshot=logo.png
MainScript=Main.qml
ConfigFile=theme.conf
TranslationsDirectory=translations
Theme-Id=vk
Theme-API=2.0
QtVersion=6
EOF
      cat > "$out/share/sddm/themes/vk/theme.conf" <<EOF
[General]
background=background.png
logo=logo.png
EOF
      cat > "$out/share/sddm/themes/vk/Main.qml" <<'EOF'
import QtQuick
import QtQuick.Controls

Item {
    id: root
    width: 1920
    height: 1080

    property int sessionIndex: sessionModel.lastIndex

    function tryLogin() {
        sddm.login(username.text, password.text, root.sessionIndex);
    }

    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        color: "#B30E141C"
    }

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        spacing: 20
        width: Math.min(400, root.width * 0.4)

        Image {
            anchors.horizontalCenter: parent.horizontalCenter
            source: "logo.png"
            width: parent.width
            fillMode: Image.PreserveAspectFit
        }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Private family OS"
            color: "#9AA3B2"
            font.pixelSize: 16
        }

        TextField {
            id: username
            width: parent.width
            placeholderText: "Username"
            text: userModel.lastUser
            color: "#F2EDE4"
            placeholderTextColor: "#9AA3B2"
            background: Rectangle {
                color: "#1A2332"
                border.color: "#C4A574"
                radius: 6
            }
            Keys.onReturnPressed: root.tryLogin()
            Keys.onEnterPressed: root.tryLogin()
        }

        TextField {
            id: password
            width: parent.width
            echoMode: TextInput.Password
            placeholderText: "Password"
            color: "#F2EDE4"
            placeholderTextColor: "#9AA3B2"
            background: Rectangle {
                color: "#1A2332"
                border.color: "#C4A574"
                radius: 6
            }
            Keys.onReturnPressed: root.tryLogin()
            Keys.onEnterPressed: root.tryLogin()
        }

        ComboBox {
            id: session
            width: parent.width
            model: sessionModel
            textRole: "name"
            currentIndex: sessionModel.lastIndex
            onCurrentIndexChanged: root.sessionIndex = currentIndex
            background: Rectangle {
                color: "#1A2332"
                border.color: "#C4A574"
                radius: 6
            }
            contentItem: Text {
                text: session.displayText
                color: "#F2EDE4"
                verticalAlignment: Text.AlignVCenter
                leftPadding: 10
            }
        }

        Button {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Sign in"
            width: 160
            onClicked: root.tryLogin()
            contentItem: Text {
                text: parent.text
                color: "#0E141C"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.bold: true
            }
            background: Rectangle {
                color: "#C4A574"
                radius: 6
            }
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            password.clear();
            password.focus = true;
        }
    }

    Component.onCompleted: {
        if (username.text.length === 0)
            username.forceActiveFocus();
        else
            password.forceActiveFocus();
    }
}
EOF
    '';
  };

  wallpaperImage = "${vkWallpaper}/share/wallpapers/VK/contents/images/3840x2160.png";
in
{
  # Display name for os-release / About (repo codename remains sovereign-home).
  system.nixos.distroId = lib.mkOverride 500 "vk";
  system.nixos.distroName = lib.mkOverride 500 "VK";

  boot.plymouth = {
    enable = true;
    theme = "vk";
    themePackages = [ vkPlymouth ];
  };

  services.displayManager.sddm = {
    theme = "vk";
    # Qt Quick Controls needed by the custom greeter QML.
    # Qt 6 folds Quick Controls into the base stack (no qt6.qtquickcontrols2 attr).
    extraPackages = [
      vkSddm
      pkgs.kdePackages.qt5compat
    ];
  };

  environment.systemPackages = [
    vkWallpaper
    vkPlymouth
    vkSddm
  ];

  environment.pathsToLink = [ "/share/wallpapers" ];

  environment.etc."sovereign-home/BRAND.txt".text = ''
    Display name: VK
    Tagline: Private family OS
    Repo / flake codename: sovereign-home
    Surfaces: Plymouth splash, SDDM login, Plasma wallpaper
  '';

  environment.etc."xdg/kcm-about-distrorc".text = ''
    [General]
    Name=VK
    Version=${config.system.nixos.release}
    LogoPath=${brandAssets}/logo-mark-256.png
    Website=
    Variant=Private family OS
  '';

  # Apply VK wallpaper once per graphical Plasma session (idempotent set).
  systemd.user.services.vk-wallpaper = {
    description = "Apply VK Plasma wallpaper";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.kdePackages.plasma-workspace}/bin/plasma-apply-wallpaperimage ${wallpaperImage}";
      RemainAfterExit = true;
    };
  };
}
