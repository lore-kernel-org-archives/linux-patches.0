Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433005;
	b=oaCekF971bOKfiXamOGy7h6pPpcySd0jx+dr6NuY3A7YADXLnpX/5090ZjyC8zsF7f3x
	 7TJik4P9yMrdQ/+Lkfmp0EIkkyQfQT1hwgy+XiDdlZjkJWa6f3353JMlbcxHMByvCghvG
	 IHN9Pzsm3r4jI47BtK2ZovYgx7nzCFFT3f1a5vx5buY3YbSfnpaXXrbXDB81L3IrauDZs
	 H6HNWURW9nlz1N/6dIaoDozrpxjhbsN2EEIKCNQVp5PJiQAMJjaTjgYwt/ddH6eIKTVXi
	 XoJ3EqNn4URvYWwwCO4xy7VUr7PuRNtB6XKzS3GjcUcG9Necjd3T05EWXJwAiK5Kx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4anf6AFCFkZpTzB/eQ9SlTsaD3KtCwAPRxmgaiVXemI=;
	b=USYmciyl3DopoMiLxWmFZy3NglgnpTid5hWyIlHalaqk/N2GmQi3KBW5zzhvl3DM0VhJ
	 TR6Clp641i2Lv5NU/lALUMGyd6qmF64A2uYe8we84Z7HCAfcMwVUQ0gQNK88mkuLmR4me
	 qHTZE6KbJe1Z9kMADwPHpWH2WyynLWj6tglcxmGI+ru5QSE8t9zyylkMxETv7FoRlRlML
	 AwxBI8NDDnUAGMMiz110gm/BzsksV9ca2IViLI+46LoyMDsj3u/+rS2rHomgmVBgWG1sH
	 xNJxxZTUjIH101LZfVCpj5X4gaEW7KCRpo1XQA+3LiDE7ryJDi6oOzQ0cMicY6kmhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CWOZMlhW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4A8606A31D;
	Wed, 16 Dec 2026 14:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CWOZMlhW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC99C1F00936;
	Wed, 16 Dec 2026 14:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433005;
	bh=4anf6AFCFkZpTzB/eQ9SlTsaD3KtCwAPRxmgaiVXemI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWOZMlhWl5+q7jT0uGqYorTaXGSOlpkFCcYcu+73T0ENdndSyfBgckS0NMVhS1SwV
	 GHlH8e9/KmLuRGGFebAvG07mDw+ioFv5FEBAy0T8qMVgo40DXTzRMFWgfdzftKKCVU
	 H3JRtIBhgv+k8AjjEEGMFTFsWdnybEXBd951FKPc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0051/1124] tcp: fix division by zero in tcp_cong_avoid_ai()
Date: Wed, 16 Dec 2026 15:36:32 +0100
Message-ID: <20261216145343.956066219@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Mohammad Shahid <mdshahid03@gmail.com>

[ Upstream commit 19727ac1afdaa3dac66e0f75daca7c3d156e1ca9 ]

The tcp_cong_avoid_ai() function divides tp->snd_cwnd_cnt by
the argument w without checking whether w is zero.

Since w is an unsigned value, the condition tp->snd_cwnd_cnt
>= w does not prevent division by zero when w is zero.

The function is also exposed as BPF kfunc through the bpf-tcp-cc
allowlist. The BPF verifier does not enforce a nonzero value for
this argument.

Return early when w is zero to prevent division by zero.

Fixes: e78aea8b2170 ("bpf: tcp: Put some tcp cong functions in allowlist for bpf-tcp-cc")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261126164150.8838-1-mdshahid03@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_cong.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 0f99405a78b11..ec7eceb00c895 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -472,6 +472,9 @@ EXPORT_SYMBOL_GPL(tcp_slow_start);
  */
 __bpf_kfunc void tcp_cong_avoid_ai(struct tcp_sock *tp, u32 w, u32 acked)
 {
+	if (unlikely(!w))
+		return;
+
 	/* If credits accumulated at a higher w, apply them gently now. */
 	if (tp->snd_cwnd_cnt >= w) {
 		tp->snd_cwnd_cnt = 0;
-- 
2.53.0



