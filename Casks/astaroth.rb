cask "astaroth" do
  version "0.1.0"
  sha256 "cc2aaaefbc242c9d33b5458136d79a00ad07ae733d5265253ae394624446c86f"

  url "https://github.com/Ayyasythz/astaroth/releases/download/v#{version}/Astaroth_#{version}_aarch64.zip"
  name "Astaroth"
  desc "Synced Spotify lyrics in a Dynamic Island-style overlay"
  homepage "https://github.com/Ayyasythz/astaroth"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Astaroth.app"

  # The app is signed ad hoc and not notarized, so Gatekeeper would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Astaroth.app"],
        writable_paths: ["Astaroth.app"],
        writable_base:  :appdir
  end

  uninstall quit: "io.github.ayyasythz.astaroth"

  zap trash: [
    "~/Library/Caches/io.github.ayyasythz.astaroth",
    "~/Library/WebKit/io.github.ayyasythz.astaroth",
  ]
end
