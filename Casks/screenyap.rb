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

  version "0.3.1"

  on_macos do
    on_intel do
      sha256 "4bd026638c4054d14f2bc8f8a2595ed53eaa106e9e0a3a5ce5b537d6af690041"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_amd64.tar.gz"
    end
    on_arm do
      sha256 "e2f2f990d130482e576df13485a736bb753101d302dc60165e038231c9f236c8"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "b4b5f2d4a827b0b1d7869ba7af9ca074a7892989326d9ef30ac48190ea50e0f3"
      url "https://github.com/romnn/screenyap/releases/download/v#{version}/screenyap_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "013f7cd8b126f22248822b7f4c18b5aae0c7fb96432f1c7bfaf443c8cbb4ac2d"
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
    On Linux, screenyap needs Ubuntu 22.04 or newer, or another system with glibc 2.35
    and libstdc++ 12, and the client libraries of PulseAudio and PipeWire, which desktops
    come with.
    On Intel and AMD it needs a CPU with AVX2.
    Then run `screenyap setup` once.
  EOS
end
