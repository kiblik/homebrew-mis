cask "perfect-offline-translator" do
  version "1.6.3"

  on_arm do
    sha256 "a6c723981b6975b79b51fc150e440909fcd02ce2006a7cf9b49f0a56bad97863"

    url "https://github.com/wilderko/perfect-offline-translator/releases/download/v#{version}/Perfect-Offline-Translator-macos-arm64.dmg"
  end
  on_intel do
    sha256 "5db00c44a01aa44b28b242d5165e8e5c69783064d652592b5e1cffef2f3e6506"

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
