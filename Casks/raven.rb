cask "raven" do
  version "2.3.0"
  sha256 arm:          "cc1f33572aeaf407e68ced626fb25abc0aa5367bf2f755d8dbf722013f7e3fab",
         x86_64_linux: "3f5e579c0bf964d962a1e92f06c5ba672c1ed8c2d7f762e2fd1e2c324dc36d52"

  on_macos do
    url "https://github.com/fahadjibransheikh/homebrew-flock/releases/download/raven-v#{version}/Raven_#{version}_aarch64.dmg"

    depends_on arch: :arm64
    depends_on macos: :ventura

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
  on_linux do
    url "https://github.com/fahadjibransheikh/homebrew-flock/releases/download/raven-v#{version}/Raven_#{version}_amd64.AppImage"

    # The Mac app is sandboxed and updates through Homebrew; only the AppImage replaces itself.
    auto_updates true
    depends_on arch: :x86_64

    # Version-less target, so the in-app updater replaces the file in place.
    app_image "Raven_#{version}_amd64.AppImage", target: "Raven.AppImage"

    # Homebrew only places the AppImage, so add an app launcher entry. Install
    # steps run with a sandboxed $HOME, so home paths use `base: :home`, and
    # Exec uses ~ for sh to expand when the launcher starts Raven.
    postflight_steps do
      run "/usr/bin/curl",
          args:           ["-fsSL", "https://github.com/fahadjibransheikh/homebrew-flock/releases/download/raven-v{{version}}/raven-icon.png"],
          stdout_path:    "raven.png",
          network_access: true
      copy "raven.png", ".local/share/icons/hicolor/512x512/apps/raven.png", target_base: :home
      write_file ".local/share/applications/raven.desktop", <<~DESKTOP, base: :home
        [Desktop Entry]
        Type=Application
        Name=Raven
        Comment=Desktop email client
        Exec=sh -c "exec ~/Applications/Raven.AppImage"
        Icon=raven
        Terminal=false
        Categories=Network;Email;
      DESKTOP
    end

    uninstall_postflight_steps do
      remove [".local/share/applications/raven.desktop",
              ".local/share/icons/hicolor/512x512/apps/raven.png"],
             base: :home
    end

    zap trash: "~/.local/share/com.fahadsheikh.raven"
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
