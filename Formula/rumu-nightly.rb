class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612160825"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612160825-aarch64-apple-darwin.tar.gz"
      sha256 "16ea5cffa086d9a15ceb69d61b008fb11e9043bf78cd066e6d4c9d148d16c393"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612160825-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "404bd830e66e949d55ceb13b003d9f1ae46ae8fb53471c21c462a1ebb6dab182"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612160825-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0eddb5c3af50b82f2962360b61645f85c4a79e0ab4d423b1f6475b9dd8b5f1f3"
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
