Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389159;
	b=GiTkND0Bwj/d8mJjGrDOWGYF6k6PnNul6e4P+8nU2pbke5p9YL9ptboiQ1rdyr4KdM9C
	 RnrICinTZyJQGr3Osp8VIUlBUFzU2LdgvwTPlHbTt9+zVc3dOeN8f+d4j6ajEYn2dTti9
	 JqYnFY6zkt3JmCH0mpTRk8016UHtGD8OCSQRK+BT/pOXk/Ibqoz+lyFb5Vt+pHSnbevgT
	 E/NenZ1mtEJ2XmR+fNsPTg4XT1p8vJytbC+ZMwFr1wDLSx1oKegnZQSVThxgtgV0+D0JQ
	 aST//msZZqJCl2AWHwbW+2lO+DYCHuTSVOz63tw584H3lHkIeNhxsHxVY/YX6HgGNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9Wm20k7L/jA8LIC74V90da4D9ZVviRL/No9SfviIoU=;
	b=OrDI9/b+BKn3WPbZzOs2202PrD/vFI7W3BInJFDNWs2zzSovrAy9fdTNjd/E7ZFg9pi+
	 xnyYIsKTs7l31eZ5pA1slId4EJCvX2aAvPpy1gWyVYMwp5igHqsqfLQ4wSsr13Btqewri
	 76y89fgkMX2ya0gFcFuvbBvCsmNCChIFzpgFcAOkWU7pNv5E6QD0qvnyY/n+CujxmcDmo
	 EOeRX/hMXzS3R53HPrsnYh1R5es3dzDY2YAF8KDXBDXSsuvwJ/n1uhXVG11nwv3SQfaMA
	 ZFe+BFouCgInrMqCRHyQcYkfy7Pwi0RLp6dkHlNblV2raEPgEV/PItGHga2jIz7/y8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v2mY40Bc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE86606A322;
	Fri,  4 Dec 2026 12:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v2mY40Bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823371F000C2;
	Fri,  4 Dec 2026 12:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389158;
	bh=F9Wm20k7L/jA8LIC74V90da4D9ZVviRL/No9SfviIoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v2mY40BcZ+HBK5E7/zA8qJrtga2nPnYMnjmwjn3YzvFD2SM7Q8OWKmi/SeT3nAEqS
	 X4q46z9nfambH1Nkl2zSyETNU9GbV3PCccKq1bHa6DAbhPD4WtyejijugwSJCPvQ6U
	 XNswo7J97TESGaEiJvrX5lqH/YEOWpWd4vHare6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0884/1059] bpf: Require CAP_PERFMON for dumps of xlated insns
Date: Fri,  4 Dec 2026 19:06:55 +0900
Message-ID: <20261204100706.912413151@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 87fc358fc8775..05b7f13e57e5b 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4103,7 +4103,8 @@ static int bpf_prog_get_info_by_fd(struct file *file,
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



