cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.70.0"
  sha256 arm:          "2bfb9afd0469bb57806dc465ee15bdd545f5babc4545ea9bcfbe6f3cf9fa580b",
         intel:        "7a04bcacd943c4d809421d978d69b53fd545d0598f7e9a43c473cf92e18a69f9",
         arm64_linux:  "12af9a006bad4f5daefc9ab85c7604b867d39cd1ae8870f53cc1e0e30414526b",
         x86_64_linux: "0676907792776cf9e34255834704c2eb3e4abe359a50b08a83b3b74e852b379d"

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
