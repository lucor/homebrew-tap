cask "paw" do
  arch arm: "arm64", intel: "amd64"

  version "0.36.0"
  sha256 arm:          "8a30d3b6c73916723672474edd3926eac3cc03f13c62d455cfe69cd82321e64b",
         intel:        "4f8b7ddcd7f62b54f0ed61f7ef478fc42e86c6ec192520d6aa63812e698d3a49",
         arm64_linux:  "61c04b6cc3957879ca2c090d8c63a51d5de2f80174b2edb0113fcf9ef20fc063",
         x86_64_linux: "0335a4b1e94fbd79e694a5c6347f2f6577133c052d38233482a102bc7366581f"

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
