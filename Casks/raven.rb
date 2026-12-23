cask "raven" do
  version "3.0.8"
  sha256 arm: "545b720431b21da74afc18338e336f24a6b39fb8a8ea77f557390b87a83b1042"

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
