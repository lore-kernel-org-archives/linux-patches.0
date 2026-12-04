Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380475;
	b=0hZ60zELIJeyJk3eCYBUInuv4lur1XITSYHTIBXbmW1tWLGE6wjsK3tQo7Gezgt1PheO
	 uWOQeG00JS6hbCulo1H5u+JFdoXV3INlDHYG6rDFkC3nKsGF4UXMVcvt6Nieyee1wuEOJ
	 7FJD90I1w3zvZvgYDYuObYFuwZWyWbLcCIEVtZtBc55/qzG8fEk4Mw/EtJDloejslemDS
	 m1K1zXmczBtM9Q9LkKAvalUMp5wJta2DAm47phEoDjGFOmM9iJPmDHcdytn3KbHTfCH18
	 QYg5bdBUF29ks5m0aB7cfu9NEmumtBA90cCdyOnmfufFxoGF0PQGGU4QlyK+CMcjhew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0VICg9Cy8lMJFUDpuJilmqtucMaXXrNYdVpRqPSusgg=;
	b=21FXnNBrFf4k8yZ6Yj/4mpIvsKnifIt99Tsx2yL0QX6oogRHiNceozID5g0oh5vAJrcL
	 vijGQLoFP+GwFFP7tEa/NTC7/+wBT0b84m4XpuZoganwP9LN6/RF5qXfI3VmVDmLBtKgy
	 4sB/lbfNHCCue1TpFkPmjDrHVU+T9ZeGWgL3bMzsit87JQmEBJ9UtBnq/gOGYObwhgoNM
	 01oV3h3GbMGipEaIxeBbMkOhFIEOU8X2URQJdimL+R3eWEMe6pNEyu6BYLuAurFcm0pP8
	 Fa5ZAfZmKA9LjpjdNe+rldoIHC20LwZSoyfLL5qZlg0wH6nGnQB1suvbH72ACofVvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VU9jBQGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E651E606A690;
	Fri,  4 Dec 2026 10:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VU9jBQGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2495E1F000C2;
	Fri,  4 Dec 2026 10:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380474;
	bh=0VICg9Cy8lMJFUDpuJilmqtucMaXXrNYdVpRqPSusgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VU9jBQGW59apOh0lODCfJw9vO7TZ95HVuu+ld37tDxo456tbtAHHIN0PylVVAx+7F
	 GfAi835YSKcZKuBk2Dp//m5tkC7gwnYYmVw3Te7SON9qtQU2F7W2IMrhTWjsq7yxIo
	 FLo/1061qijGQYA8+6Cv+4SH9nHGMYtxC8BOZr8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 289/742] bpf: Require CAP_PERFMON for dumps of xlated insns
Date: Fri,  4 Dec 2026 19:02:33 +0900
Message-ID: <20261204100642.718790470@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index ecf4f30b0ad92..2ae40bfcf8a86 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5237,7 +5237,8 @@ static int bpf_prog_get_info_by_fd(struct file *file,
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



