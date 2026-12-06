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

  version "0.1.0"

  on_macos do
    on_intel do
      sha256 "b971af44f6edd843417ff8f77265ccc4b9439142ae4c456e4cbf34ab8b3e72df"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "2099376cbbffa1d9d86da125d22dfa361ebb1e22bcd3d57b0a80e2dcf7f436d7"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "b21a58337123ee45e90507511b55862fa4965574d863e974ff0599a5a46abc66"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "25b121edc0fd6a966bbda8d3b2e46f72b792af495d39d3865234cb057b223524"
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
