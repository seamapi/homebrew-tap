cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.69.0"
  sha256 arm:          "bccc07b6b0ad87d949f3b61d2d1f34d25a9a1d97156e4cae1ec8800847dd950e",
         intel:        "4a013040c859c7921e82ad47b680e2f3c7450228357039b6f4e167104c42bf82",
         arm64_linux:  "1dd7c1f8743148f1003447f949757dd80e1ef8d59e5310344ae5e45c30f8a2b2",
         x86_64_linux: "54c57dca9791f4119f83cd55d0d3ba44b1b037d499589589133a682d00620dd4"

  on_macos do
    zap trash: [
      "~/Library/Caches/seam",
      "~/Library/Logs/seam",
      "~/Library/Preferences/seam",
    ]
  end
  on_linux do
    zap trash: [
      "~/.cache/seam",
      "~/.config/seam",
      "~/.local/state/seam",
    ]
  end

  url "https://github.com/seamapi/cli/releases/download/v#{version}/seam-v#{version}-#{os}-#{arch}"
  name "Seam CLI"
  desc "Command-line interface for interacting with the Seam API"
  homepage "https://github.com/seamapi/cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  container type: :naked

  binary "seam-v#{version}-#{os}-#{arch}", target: "seam"
  generate_completions_from_executable "seam-v#{version}-#{os}-#{arch}",
                                       "completion",
                                       "--loader",
                                       base_name: "seam"
end
