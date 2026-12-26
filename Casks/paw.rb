cask "paw" do
  arch arm: "arm64", intel: "amd64"

  version "0.38.0"
  sha256 arm:          "815fd85e83369b3e8b327c094e96542ef4261838b2fa7045525133b806d30c1d",
         intel:        "5cb9cf8c6f49e9217385707d1f9b46d2de9fed28255d60757125ca150c741ec3",
         arm64_linux:  "98f88081b8c58bd03948e3b1cf99e3cded3c72536b15c66ea6913b18d6725278",
         x86_64_linux: "205631adeaeccea7fe508fb08bc93b01439213692da6ddd4b66d34480f502e27"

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
