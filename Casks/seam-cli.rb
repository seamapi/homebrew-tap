cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.75.0"
  sha256 arm:          "e82e9887e4b65b179090a282f0898987908a724255cc4384c2ef97f44ac78687",
         intel:        "cd6be41eaead0e82d631a833a75062714a0067a19270f7f47adf8d2a44f3f969",
         arm64_linux:  "4e948a64eb34c8dcd37b75369c0fe740bcc9967a34882ced83f0416bca6b3716",
         x86_64_linux: "20558de2d84947fe0a4d89513940301d7fdaca939a95ac0c00f2b52658801494"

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
