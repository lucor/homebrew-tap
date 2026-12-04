cask "paw" do
  arch arm: "arm64", intel: "amd64"

  version "0.35.1"
  sha256 arm:          "d8a540f81a71d3a015d3493a20a1c73025194f43b371a679e5db8a693c642383",
         intel:        "35b68bb9cb54ee93061289879b60465379cc6cb8de58009e46951239ecee8aae",
         arm64_linux:  "3b14740225f6c5d911ed74cf6a7883a037ea2dba6835777b68a0d513e148c615",
         x86_64_linux: "43336daec50dcd00361936fc9f000f352bd3c1da7c54453e2aba56d73ace79b3"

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
