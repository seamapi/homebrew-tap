cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.71.0"
  sha256 arm:          "760e0bd18ee0541bd5d711b24b10db4cd7f71a2c3cfd957d14dae7bcebd2d124",
         intel:        "3d9357d7219c3b80cd2823390d01ea118a184fd260cd14de956020d730df1ee6",
         arm64_linux:  "371e7f4019920bef2caa61a7c8969dc45fede82f8dd9aa607d1f6e2d5dd12be2",
         x86_64_linux: "1690d2cff360b248a55a2298c3cff9da8e10a13543410c77f542511402cc142b"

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
