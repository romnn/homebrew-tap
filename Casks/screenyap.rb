# This file is written by screenyap's release workflow. DO NOT EDIT.
cask "screenyap" do
  postflight_steps do
    on_macos do
      if_path_exists "/usr/bin/xattr" do
        run "/usr/bin/xattr",
            args:         ["-dr", "com.apple.quarantine", "{{staged_path}}/screenyap"],
            must_succeed: false
      end
    end
  end

  version "0.1.1"

  on_macos do
    on_intel do
      sha256 "75110b213cddfc0c5cb5b8e3b5a8eb67b3a699a1fecea194d525c68dea844d36"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "57b26af249600b3f7fb003b29995ef923b867bcc1cea844185011c3dc9508975"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "1ed40506075caff15a8580484d5c4f986d5716cd1cf5eab7db5af9d3a67587c0"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "1363672254d7a9f0f4b98f9dfe9e13d61c8432227c695fd21678976e72153d6a"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_arm64.tar.gz"
    end
  end

  name "screenyap"
  desc "Talk and draw on your screen for a coding agent"
  homepage "https://github.com/romnn/screenyap"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "screenyap"

  caveats <<~EOS
    On Linux, screenyap needs Ubuntu 24.04 or newer, or another system with glibc 2.39,
    and records through the system's GStreamer. On Debian and Ubuntu:
      sudo apt install gstreamer1.0-pipewire gstreamer1.0-plugins-good \\
        gstreamer1.0-plugins-bad gstreamer1.0-plugins-ugly gstreamer1.0-libav
    Then run `screenyap setup` once.
  EOS
end
