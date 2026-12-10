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

  version "0.2.0"

  on_macos do
    on_intel do
      sha256 "dd64f881acd2c2a0b96a370f5f1bd9c894c42285859b4022d76a397d52943719"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "8e4a476afefc0e15a81aeda4341becd31f504deeb75ab122a76ef29655059ef8"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "c83091e79380136bf0b43531f35c8d17c5cd7bbecd26c3867c6a7d734b6297d4"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "a98c205b65ccfcb0dbae7b1a2b94aa2035b87356c4d3956fadb5145861ca920b"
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
