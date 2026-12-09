# Written by reylosql/reylo's release workflow (.github/scripts/channels.sh) for each release.
class Reylo < Formula
  desc "Infer types for SQL queries from the database itself"
  homepage "https://reylo.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.1/reylo-darwin-arm64.tar.gz"
      sha256 "0df7eca58bf05626d3630c2380840398b96eab8643d4230ed557021b3392fecd"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.1/reylo-darwin-x64.tar.gz"
      sha256 "17280e1a36cadcc22b1d6aec35f306dea6eb4c625e65bba811274997aac4aff1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.1/reylo-linux-arm64.tar.gz"
      sha256 "f4727e70d7db72a7b030b37409c091921fde032723c9f4b4c85815d15b169e7c"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.1/reylo-linux-x64.tar.gz"
      sha256 "2e653e35cd399323400e26fda0179d739af4495fabd3e3f79edb7516f4481249"
    end
  end

  def install
    bin.install "reylo"
    prefix.install Dir["LICENSE*", "NOTICE.md"]
  end

  test do
    assert_match "reylo #{version}", shell_output("#{bin}/reylo --version")
    (testpath/"app.db").write ""
    system bin/"reylo", "run", "create table users (id integer primary key, email text not null) strict",
           "--url", "sqlite:#{testpath}/app.db"
    assert_match '"cardinality":"many"',
                 shell_output("#{bin}/reylo analyze --sql 'select email from users' " \
                              "--url sqlite:#{testpath}/app.db --format json")
  end
end
