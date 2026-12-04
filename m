Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382115;
	b=1+D5OInFuMRaz/gCZA9Bg1xdCQtg5zKvMUUS5JBZy5YiP4jiDxw36JFd+K8Fm1oazPVv
	 3tyGlHRhyyrUwY5QCV4LPlq+3fFwILkUH3ErWB8nUfTEy8O1spGfF/HZP5rPgF8Jo5Lji
	 dcgt3yzv4oJr/Dz6551cQ050N3ffxKsTBp3u7aVUV1TGwnPlnTfHWG5yXjkZea7jI/XKw
	 ZlmZJwRjkZXQpU8iH7QeH5LVCDG3Xj//g6QTryEx/nbRYhc1nVu6yrwAF36l5ovp4QKNk
	 2CV5/SHmtz1n7nMXmmwO4J6ZiH4GpKDjZ4ND+s86Zl+fcOZ3BwycRKLXflUyHHm5h3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ClKAOCiqtDsJY5vFI09VVjoigA9JSzuskcfo1d6PVDA=;
	b=PZL7zsLoVzM6B4XGXIZ/jtYpUwNLf+dp+9mimtk0KQObMgNXyRLETeeEKZ+7nrpoS4Xc
	 fhPPYV0s9QABGx5Xkv9YHTicd+83X9RUzq8RsnsYqc4LbL7qFjgs78Hm3CvRC7Xje2BC3
	 jyOI97aXW5U20V/09KxB5F8cj6Svq4zMj/i32NajZZvRI4YFvZ3OpP1km4RqfeJvDzHiy
	 CDwuOCETJtPDEfMwFTPTD5OY9xXUIq+kUPiCGX85y6DfENgc3iqsmiOjRmhBwcD+ni5RR
	 7orRqwJpvAxaVt0T1CqtSYl0NbqmUf891jnYJCyKl0C+GDkALUF7ETvY8KCbb2BYCXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZSG5W7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D9C606A322;
	Fri,  4 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZSG5W7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0721F000C2;
	Fri,  4 Dec 2026 11:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382115;
	bh=ClKAOCiqtDsJY5vFI09VVjoigA9JSzuskcfo1d6PVDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SZSG5W7A8+8T3Ft5xaSN2L9C81HayTZ6tKp8b0z+GW7NrdiAoTXvsz5jxO6StkvKS
	 rwfb7KFd6C7Lj+0Eqw8rblqZ08ytlz3+yvVvZZXHvFKlwW2BJQdj+DwDUIIFk0zFtH
	 c5aSur3QkeYXAJFOPSSFqRi+jSzRzuqFpvPYf3Qg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 313/703] bpf: Require CAP_PERFMON for dumps of xlated insns
Date: Fri,  4 Dec 2026 19:03:32 +0900
Message-ID: <20261204100636.107263200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit b8aa487429d46a72881933c026a6ca2a8e72d6d2 ]

The verifier puts addresses of the kernel to insns: for ksyms, inlined
helpers and hidden arguments. The dump of xlated insns hides the ones of
maps and calls only, the others look like constants by then. Give no
dump, as for a blinded program, to who has no CAP_PERFMON and can't read
kallsyms.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-30-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 40738a2354d10..c0901ade5b80c 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5092,7 +5092,8 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		struct bpf_insn *insns_sanitized;
 		bool fault;
 
-		if (!prog->blinded || bpf_dump_raw_ok(file->f_cred)) {
+		/* The verifier puts addresses to ld_imm64 and mov insns */
+		if (bpf_dump_raw_ok(file->f_cred) || (!prog->blinded && perfmon_capable())) {
 			insns_sanitized = bpf_insn_prepare_dump(prog, file->f_cred);
 			if (!insns_sanitized)
 				return -ENOMEM;
-- 
2.53.0



