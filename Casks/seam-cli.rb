cask "seam-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.73.0"
  sha256 arm:          "611cb0e30324ed1b20b1a7c9a8845f4527df623d72c3102bbc798be5b9e98986",
         intel:        "55dd1f4f59d44daaf8082ee34ba1cc298e84f50cd1c3b1ef9a593a9ee1a05e0c",
         arm64_linux:  "3a4e9ba98f68a08ff7c015ae9917aefba7a2a76c93f822a6be84f1d50e4fd03f",
         x86_64_linux: "d74da7c01159d031cb09a94d43e073d3e40c2d7ffbc442d5364557357bd81e82"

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
