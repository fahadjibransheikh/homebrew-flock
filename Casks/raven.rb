cask "raven" do
  version "4.0.4"
  sha256 arm: "ddbe286ce1fa6478efea0126857c09ca0ca9812a781c9cfa8caab9bfd459635e"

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
