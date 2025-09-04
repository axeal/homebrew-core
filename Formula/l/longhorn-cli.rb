class LonghornCli < Formula
  desc "Preflighting, operating and troubleshooting a Longhorn cluster"
  homepage "https://github.com/longhorn/cli"
  url "https://github.com/longhorn/cli.git",
      tag:      "v1.9.1",
      revision: "96213ad06604063d8d9289f5b279bd3b2ee0dd22"
  license "Apache-2.0"
  head "https://github.com/longhorn/cli.git", branch: "master"

  depends_on "go" => :build

  def install
    commit = Utils.git_head
    date = Time.now.utc.strftime("%Y-%m-%dT%H:%M:%SZ")

    ldflags = %W[
      -s -w
      -X github.com/longhorn/cli/meta.Version=#{version}
      -X github.com/longhorn/cli/meta.GitCommit=#{commit}
      -X github.com/longhorn/cli/meta.BuildDate=#{date}
    ]
    system "go", "build", *std_go_args(ldflags:, output: bin/"longhornctl"), "./cmd/remote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/longhornctl version")
  end
end
