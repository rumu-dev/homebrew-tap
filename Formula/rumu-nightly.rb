class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612222251"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612222251-aarch64-apple-darwin.tar.gz"
      sha256 "f9767fec3daf57a4e635a69bceb96a40b302f9dbfbabed8fc52dce41cc445f5f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612222251-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81b729c78792306893235bf42fa7d35be4a372c8b662092803b07271d2eaae99"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612222251-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e64cff30ce68dc958f1d9a7478d6f028fb4e1efff02908fd670ff7ae8b54d939"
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
