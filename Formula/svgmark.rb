class Svgmark < Formula
  desc "Turn ASCII diagrams into SVG, with color tags and hand-drawn rendering"
  homepage "https://github.com/8gears/svgmark"
  version "0.2.1"
  # The binary embeds Excalifont, licensed OFL-1.1; its licence ships next to it.
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:6665820fb723000202fa3ae1bc77f340fced70847159304f5fcd5b8197ddd65e", header: "Authorization: Bearer QQ=="
      sha256 "6665820fb723000202fa3ae1bc77f340fced70847159304f5fcd5b8197ddd65e"
    end
    on_intel do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:47de363b2b04c1ca823f7b3f41ea312c40405d9a72cb0f9df9846b54ebfe151d", header: "Authorization: Bearer QQ=="
      sha256 "47de363b2b04c1ca823f7b3f41ea312c40405d9a72cb0f9df9846b54ebfe151d"
    end
  end

  on_linux do
    on_arm do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:0db50dcb476ea6715abfda1a903d7f612e9239af3ecf60da321768c24cccb0c2", header: "Authorization: Bearer QQ=="
      sha256 "0db50dcb476ea6715abfda1a903d7f612e9239af3ecf60da321768c24cccb0c2"
    end
    on_intel do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:836c9d776eb91fd1f09db3355f0c5b8301af090553cd3e88121a223ee08c7b5f", header: "Authorization: Bearer QQ=="
      sha256 "836c9d776eb91fd1f09db3355f0c5b8301af090553cd3e88121a223ee08c7b5f"
    end
  end

  def install
    bin.install "svgmark"
    prefix.install "Excalifont-LICENSE.txt"
  end

  test do
    (testpath/"box.bob").write "+---+\n| a |\n+---+\n"
    assert_match "<svg", shell_output("#{bin}/svgmark #{testpath}/box.bob")
    assert_match version.to_s, shell_output("#{bin}/svgmark --version")
    system bin/"svgmark", testpath/"box.bob", "-o", testpath/"box.png"
    assert_equal "\x89PNG".b, (testpath/"box.png").binread(4)
  end
end
