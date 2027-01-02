cask "perfect-offline-translator" do
  version "1.7.4"

  on_arm do
    sha256 "f47d8ff72289547ed0947e58c5a8e9ad30bb5f25243ba752e230fdc47875f91f"

    url "https://github.com/wilderko/perfect-offline-translator/releases/download/v#{version}/Perfect-Offline-Translator-macos-arm64.dmg"
  end
  on_intel do
    sha256 "6d49ac691859ce940c4f40f822023fd9da6a8c612ecd042247bb77352ee34875"

    url "https://github.com/wilderko/perfect-offline-translator/releases/download/v#{version}/perfect-offline-translator-v#{version}-macos.zip",
        only_path: "perfect-offline-translator-v#{version}-macos"
  end

  name "Perfect Offline Translator"
  desc "Offline context-aware AI translator with OCR"
  homepage "https://github.com/wilderko/perfect-offline-translator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Perfect Offline Translator.app"

  uninstall quit: "Perfect Offline Translator"

  zap trash: [
    "~/Library/Application Support/PerfectOfflineTranslator",
    "~/Library/Caches/PerfectOfflineTranslator",
  ]
end
