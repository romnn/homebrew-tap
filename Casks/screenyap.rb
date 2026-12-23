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

  version "0.3.0"

  on_macos do
    on_intel do
      sha256 "76dd40995635e3b9db0122e2e96c3f12451cc404aa3acee1d3b5d1ab4dc835b6"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "fb8bcb7b1b1707b93e0fc4361182aaa2bd871861e7dbcc5db5a3244cdafca482"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "26fcf78911c9b027a10b773b907b88695a5d9b6b04404c507219a94f845e8fdc"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "4973858e2969220378bfb8fc5e9022e2c689e9dcb991a686b2b5b24508061121"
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
    and the client libraries of PulseAudio and PipeWire, which desktops come with.
    Then run `screenyap setup` once.
  EOS
end
