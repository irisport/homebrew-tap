cask "irisport" do
  arch arm: "aarch64"

  version "0.1.0"
  sha256 "67ab0fca156d11b43f0de49bebbc7a6c5b6c1e64d786925efe0e05f4e6efc095"

  url "https://github.com/JacoryCYJin/irisport/releases/download/v#{version}/Irisport_#{version}_#{arch}.dmg"
  name "Irisport"
  desc "macOS menu bar task inbox and quota monitor for AI coding agents"
  homepage "https://github.com/JacoryCYJin/irisport"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Irisport.app"

  zap trash: [
    "~/Library/Application Support/Irisport",
  ]

  caveats <<~EOS
    Irisport is currently not notarized with an Apple Developer ID.
    If macOS blocks the app on first launch, run:
      xattr -cr /Applications/Irisport.app
  EOS
end
