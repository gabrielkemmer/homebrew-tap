class Yousecure < Formula
  desc "Official Host You Secure Cloud CLI (VPS, Snapshots, Firewall, DBaaS, VPC, S3 IAM)"
  homepage "https://yousecure.io/docs/cli"
  url "https://yousecure.io/cli/yousecure.py"
  version "1.0.0"
  sha256 "4b01bbd6f16605d864322f20e7c077560d32ce032ba83d83d0a65fc37eb64959"
  license "MIT"

  depends_on "python@3"

  def install
    bin.install "yousecure.py" => "yousecure"
  end

  test do
    assert_match "yousecure", shell_output("#{bin}/yousecure --help")
  end
end
