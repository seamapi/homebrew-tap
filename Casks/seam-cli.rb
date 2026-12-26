cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.73.1"
  sha256 arm:          "81a5b2857835161f6cbcea97401123480708cef4eb864f0176ee5e7b2a2f631a",
         intel:        "b51c4c3f1b33915b36b65b8abb83be7102cfeabf480badc95456e8399130329d",
         arm64_linux:  "879481b2534925fdd8c0d0eb29f67a3b1f7a618ba0ab051ac41a072bc5c90ac0",
         x86_64_linux: "29021df7efed09320a6ff7ec9e57987d762069b32cf33c7b87bb1c6439261dc3"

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
