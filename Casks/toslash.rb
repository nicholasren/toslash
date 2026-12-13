cask "toslash" do
  version "0.1.3"
  sha256 "3de94a235cffc1bc1c58201f952b80b94da42748be9e056e8624d2ea0762efa8"

  url "https://github.com/nicholasren/toslash/releases/download/v#{version}/ToSlash-#{version}.dmg"
  name "ToSlash"
  desc "Menu bar short links for local servers and saved pages"
  homepage "https://github.com/nicholasren/toslash"

  depends_on macos: :sonoma

  app "ToSlash.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ToSlash.app"],
        writable_paths: ["ToSlash.app"],
        writable_base:  :appdir
  end

  uninstall quit: "io.github.nicholasren.toslash"

  zap trash: [
    "~/Library/Application Support/ToSlash",
    "~/Library/Preferences/io.github.nicholasren.toslash.plist",
  ]
end
