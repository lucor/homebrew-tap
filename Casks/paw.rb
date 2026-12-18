cask "paw" do
  arch arm: "arm64", intel: "amd64"

  version "0.37.0"
  sha256 arm:          "90b3a49dc53ae1f4932dbf976eeb8d5a1b4535e54c8797b5bfc0a0eaceb81fa7",
         intel:        "847fd1a4b9939eaa70242820616fc8508a33ef0baca36f6e77706e60731c30bd",
         arm64_linux:  "af2724d95566307ae3c76c85bf13fa4b956392cb818a898deccf2a5747383f3b",
         x86_64_linux: "df373217d9964b5215a84633d72704e902315250dad170275accc2d15f4afe16"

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
