class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612220013"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612220013-aarch64-apple-darwin.tar.gz"
      sha256 "ceea5fb1c3f2a9d8a36c20a3b1ea8e5f2e51b2edc80d971db931541ab2457130"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612220013-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e23b47c762d0b8ae118cff1f654c8e40a08d3f76da9f8c9e79e5fc4f1d05f79"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612220013-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1458eb445114a135f9c2d6cef6056145e379f7bab0e29f776629669c43fbc4f"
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
