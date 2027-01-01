class Metroguty < Formula
  desc "Sample-accurate metronome for the desktop and menu bar"
  homepage "https://github.com/hundily/MetroGuty"
  url "https://github.com/hundily/MetroGuty/archive/a6411220facb96eaac67587e8218f1de9bbfedb7.tar.gz"
  version "1.0"
  sha256 "4616d8b10b0ab5a893418b69d4d9eac78624653cf40743516b1ecc2c0cb05196"

  depends_on macos: :sonoma

  def install
    ENV["METROGUTY_HOMEBREW"] = "1"
    system "./build_app.sh"
    prefix.install "build/MetroGuty.app"
    (bin/"metroguty").write <<~SH
      #!/bin/bash
      exec /usr/bin/open "#{opt_prefix}/MetroGuty.app"
    SH
  end

  def caveats
    <<~EOS
      Para abrir o app, rode:
        metroguty

      Para que ele apareça na pasta Aplicativos:
        ln -s "#{opt_prefix}/MetroGuty.app" /Applications/
    EOS
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"MetroGuty.app"
  end
end
