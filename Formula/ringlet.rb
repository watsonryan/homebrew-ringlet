class Ringlet < Formula
  desc "Read-only disk usage analyzer for the terminal"
  homepage "https://github.com/watsonryan/Ringlet"
  url "https://github.com/watsonryan/Ringlet/releases/download/v0.1.0/ringlet-0.1.0-source.tar.gz"
  version "0.1.0"
  sha256 "b42b9b71e6d1de5679606f2ff4d79a5615004af332060ad2c4732091ae5d5134"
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
