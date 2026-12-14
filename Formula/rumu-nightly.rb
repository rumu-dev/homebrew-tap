class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612140731"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612140731-aarch64-apple-darwin.tar.gz"
      sha256 "8779950b58357b8bb2ca5fb858cc38628836ca248802520b400c3e814656e008"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612140731-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67072249f2c028889a13296a3aa4219d417fb0327752b6db02d8629632b93bd1"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612140731-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65a7eea1be22b132b3359bf51ceb42b718b5c7f74b6fdf5d485d13d1af1980b0"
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
