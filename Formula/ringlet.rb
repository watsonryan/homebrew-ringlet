class Ringlet < Formula
  desc "Read-only disk usage analyzer for the terminal"
  homepage "https://github.com/watsonryan/Ringlet"
  url "https://github.com/watsonryan/Ringlet/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "c44d2f14d12238cf795f77b92ef3667371e4709e4051b3fa59a9438c33bc9e65"
  license "MIT"

  depends_on "cmake" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "cairo"
  end

  def install
    system "cmake", "-S", ".", "-B", "build", "-DBUILD_TESTING=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_equal "ringlet #{version}", shell_output("#{bin}/ringlet --version").strip
    (testpath/"fixture").mkpath
    (testpath/"fixture/note.txt").write "ringlet"
    report = JSON.parse(shell_output("#{bin}/ringlet --json --apparent fixture"))
    assert_equal 1, report.fetch("files")
    assert_equal 7, report.fetch("bytes")
  end
end
