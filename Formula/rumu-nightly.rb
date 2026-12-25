class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612252237"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612252237-aarch64-apple-darwin.tar.gz"
      sha256 "98ab12c04df0720a0fbb9ad1351ea2c4422ac38a369e0d262a2479e3963d2fef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612252237-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b989ae6fc77a343c7058916e3cf2513578a7c701af06f6a5bb9a888255e602b4"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612252237-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "096147c9ecad4e2440ad461cd496496fba69c7813b06fcda9153921a6ff41b0b"
    end
  end

  def install
    bin.install "rumu"
  end

  def caveats
    <<~EOS
      rumu listens on http://localhost:7878. Open it with the token in ~/.rumu/token:
        http://localhost:7878/#token=<contents of ~/.rumu/token>
    EOS
  end

  service do
    run [opt_bin/"rumu"]
    keep_alive true
    working_dir Dir.home
    process_type :interactive
    # rumu takes the login shell's environment (PATH and all), not
    # launchd's minimal one, for the tools it runs.
    environment_variables PATH: std_service_path_env, RUMU_LOGIN_SHELL_ENV: "1"
    log_path var/"log/rumu.log"
    error_log_path var/"log/rumu.log"
  end

  test do
    assert_match "rumu ", shell_output("#{bin}/rumu --version")
  end
end
