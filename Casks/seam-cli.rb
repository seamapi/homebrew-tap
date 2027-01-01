cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.77.0"
  sha256 arm:          "4ea8872e0ff11755c2a8b68f0fd9d05f426b6486ea351785a651a9a5dec1f1a6",
         intel:        "929771d7a468219b302a819d2301aa51577f17a87980a92f0afff8f3605b0c54",
         arm64_linux:  "f84a46b49d3a3e09a71b82a7a885a06f8783b10cedd7ed24353e16233c67f843",
         x86_64_linux: "1238c7bcd90f2c714954dedc3e1abf1e27523509abfc908a26c780ae83027fae"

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
