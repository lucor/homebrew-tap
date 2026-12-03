cask "paw" do
  arch arm: "arm64", intel: "amd64"

  version "0.35.0"
  sha256 arm:          "49fa97e10bb9682d0c35703604cb4a85a0e1fa83a52745caac7e68c7573b5fe8",
         intel:        "7c3651a11b7d889ad901fde62d1cc7442be3d34a4846f7c73c46bbce34e0fea7",
         arm64_linux:  "3b30232283a7ffa5e2408da52dc9bbd9577578480a6b21f9e97ff6057315a736",
         x86_64_linux: "8e96fcac4e03f6a6e764ce314cf9fca47b5df6e941864d11bdb64b7913deda8c"

  on_macos do
    url "https://github.com/lucor/paw/releases/download/v#{version}/Paw_#{version}_darwin_#{arch}.dmg"

    app "Paw.app"
  end
  on_linux do
    url "https://github.com/lucor/paw/releases/download/v#{version}/Paw_#{version}_linux_#{arch}.tar.xz"

    binary "paw/usr/local/bin/paw"
    artifact "paw/usr/local/share/applications/dev.lucor.paw.desktop",
             target: "#{Dir.home}/.local/share/applications/dev.lucor.paw.desktop"
    artifact "paw/usr/local/share/pixmaps/dev.lucor.paw.png",
             target: "#{Dir.home}/.local/share/icons/hicolor/512x512/apps/dev.lucor.paw.png"

    caveats do
      path_environment_variable "#{HOMEBREW_PREFIX}/bin"
    end
  end

  name "Paw"
  desc "Open source password manager"
  homepage "https://paw.pm/"

  livecheck do
    url "https://github.com/lucor/paw"
    strategy :github_latest
  end
end
