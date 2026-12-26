class Svgmark < Formula
  desc "Turn ASCII diagrams into SVG, with color tags and hand-drawn rendering"
  homepage "https://github.com/8gears/svgmark"
  version "0.2.2"
  # The binary embeds Excalifont, licensed OFL-1.1; its licence ships next to it.
  license all_of: ["Apache-2.0", "OFL-1.1"]

  on_macos do
    on_arm do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:f77d2dd90c3c18491ee26455392382dafdc59970ff10ed8522d2764fc2043455", header: "Authorization: Bearer QQ=="
      sha256 "f77d2dd90c3c18491ee26455392382dafdc59970ff10ed8522d2764fc2043455"
    end
    on_intel do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:a67b0f93c0b84e643ffecf8829cd14f4b2f57329a4089d4ed3c4cc33ac4923b2", header: "Authorization: Bearer QQ=="
      sha256 "a67b0f93c0b84e643ffecf8829cd14f4b2f57329a4089d4ed3c4cc33ac4923b2"
    end
  end

  on_linux do
    on_arm do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:3866b427e0f8b0b7a4cde93eaf2ba7a1ebd25e0b773d890690bccd360d98efd4", header: "Authorization: Bearer QQ=="
      sha256 "3866b427e0f8b0b7a4cde93eaf2ba7a1ebd25e0b773d890690bccd360d98efd4"
    end
    on_intel do
      url "https://8gears.container-registry.com/v2/svgmark/dist/blobs/sha256:2dfcc00a848feee4055fc3923f91760d35261ea2691e46d479bec0f6b99f091b", header: "Authorization: Bearer QQ=="
      sha256 "2dfcc00a848feee4055fc3923f91760d35261ea2691e46d479bec0f6b99f091b"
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
