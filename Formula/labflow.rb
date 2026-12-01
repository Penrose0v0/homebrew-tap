class Labflow < Formula
  desc "Agent-native research workflow CLI for running experiments on remote servers"
  homepage "https://labflow.huyang.ai"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Penrose0v0/Labflow/releases/download/v0.1.0/labflow-0.1.0-darwin-arm64.tar.gz"
      sha256 "c02ce5d051edce6f6fa1b8af984aa77c0f1a592d5011c278851857d521dcbf7d"
    end
    on_intel do
      url "https://github.com/Penrose0v0/Labflow/releases/download/v0.1.0/labflow-0.1.0-darwin-x86_64.tar.gz"
      sha256 "5f4e359acca0c0ca874cc89a09e44126d24ac794160fcfa5e0fb1469af87a403"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Penrose0v0/Labflow/releases/download/v0.1.0/labflow-0.1.0-linux-arm64.tar.gz"
      sha256 "d80a49839744bfd23e64a9eb380b197bdd8381faba65a767a78fc184913f03e3"
    end
    on_intel do
      url "https://github.com/Penrose0v0/Labflow/releases/download/v0.1.0/labflow-0.1.0-linux-x86_64.tar.gz"
      sha256 "84a71c2b27ad8b987d8e9e5ba63ecb2b97e1515d74388793af7dae016e5c319d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"labflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labflow --version")
    system bin/"labflow", "init", testpath/"ws"
    assert_path_exists testpath/"ws/labflow.yaml"
  end
end
