cask "lancert" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.7.0"
  sha256 arm:          "651ea4852542d95af70d213f7841a9a1f13159d798145db5ebc4dc2b1ef64f50",
         intel:        "aa237562abb4a9dcc7af0caaf9b0d4deeaa09f9e91d3301aec96738cba8b1d93",
         arm64_linux:  "6efc3f68adf345027f1c32f2fb970e3dee07ec5be1b33f7b239434aa3beb6009",
         x86_64_linux: "8a122f3e98eb05e5303915b89a19e20d989f4972b1a7cd6726edf903112cd5c1"

  on_macos do
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/lancert"]
    end
  end

  url "https://github.com/lucor/lancert-cli/releases/download/v#{version}/lancert_#{version}_#{os}_#{arch}.tar.gz"
  name "Lancert"
  desc "Local HTTPS certificates for private IP addresses"
  homepage "https://lancert.dev/"

  livecheck do
    url "https://github.com/lucor/lancert-cli"
    strategy :github_latest
  end

  binary "lancert"
end
