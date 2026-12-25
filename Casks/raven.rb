cask "raven" do
  version "3.1.0"
  sha256 arm: "de783bff1fe5efcaa8a1973025a5739d06bebbe461bbcae1a75dc9432dec9c45"

  on_macos do
    url "https://github.com/fahadjibransheikh/homebrew-flock/releases/download/raven-v#{version}/Raven_#{version}_aarch64.dmg"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "Raven.app"

    uninstall quit: "com.fahadsheikh.raven"

    zap trash: [
      "~/Library/Application Scripts/com.fahadsheikh.raven",
      "~/Library/Application Scripts/com.fahadsheikh.raven.agenda",
      "~/Library/Application Scripts/com.fahadsheikh.raven.widget",
      "~/Library/Application Scripts/V5U2937FW6.com.fahadsheikh.raven",
      "~/Library/Application Support/com.fahadsheikh.raven",
      "~/Library/Caches/com.fahadsheikh.raven",
      "~/Library/Containers/com.fahadsheikh.raven",
      "~/Library/Containers/com.fahadsheikh.raven.agenda",
      "~/Library/Containers/com.fahadsheikh.raven.widget",
      "~/Library/Group Containers/V5U2937FW6.com.fahadsheikh.raven",
      "~/Library/Saved Application State/com.fahadsheikh.raven.savedState",
      "~/Library/WebKit/com.fahadsheikh.raven",
    ]
  end

  name "Raven"
  desc "Desktop email client"
  homepage "https://github.com/fahadjibransheikh/homebrew-flock"

  livecheck do
    url "https://github.com/fahadjibransheikh/homebrew-flock/releases"
    regex(/raven-v(\d+(?:\.\d+)+)/i)
    strategy :github_releases
  end
end
