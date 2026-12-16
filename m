Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444711;
	b=hEcPo98U2xkzmqX/ROEco73UT8mwInJbX3cN82A0OD3GXhk21PnDl4GEGUR/w6gzgM2N
	 KKv8TDs3prl9Qb4TEHFvuLs5zIgtsrNybaciNwrBiVymlJ0RubvWhbByHwk7t7xLu6yLD
	 dG/CdiIztTP9Vkpa2PwvzfHbrXILkPTZOj8Umr2bqpibfWNtZJwWbE/i5RFX8Lr1rbwO3
	 dhkzVhwBOrsUuMNtWZ4uPdquuag1YFByrSG5RtBSeVeiGkbH2wASzCFq1A6O0pb8ASNpj
	 IOfVpoUOj/skqQ80LUsHCIwxLUdod3/gP1TfpTVZodR23QjKL/uTB+09lrhJm6oQc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JTP73VG7SCIrIyTmd/AOT5r9KgjaYr8sNgpyebX7a6w=;
	b=NcgvJCtn6wh9JBXv9ipsoHqRW9mYVCEi+uwZOgB7S2xmnsyU6NxBAngPND/QWHxzoe3X
	 my4/ECOBQF3D7a1XTnWB4cpH73BlxCw3O55efxsbiyDW9V/we7VjelltvabNpAovOfdDt
	 x9mXxV/6SdF5JaRhXUfxhuuvGxQQ8ya+5nXs4MbiC253VXl9hGgRfJGxUDvBQtW+oIeAY
	 rkzVNN/WHur1lGlyZKJwj2RiPM4kZY0ZrXPu1UFDz4ryt38srUGrMHpIIA7PbWimtD8Xg
	 3bqKWST0GzKpALxyg9SC2e8VaxqJDtYyh/VSqPT110DyvktD+JlfDydg1DHSTHWlg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mdJaJE3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5FA606A333;
	Wed, 16 Dec 2026 18:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mdJaJE3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFAC81F00936;
	Wed, 16 Dec 2026 18:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444711;
	bh=JTP73VG7SCIrIyTmd/AOT5r9KgjaYr8sNgpyebX7a6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdJaJE3G/T/o0XcTJb1U+9abCXoaVf4kddg0+KHB53Sk6RW75A8JBaZohrPi1th5C
	 K+OEHYMia3nfYI2VuXhxJeFjttzQRS9ALLOVxwmXjQS7eqggBnPhzHlLM8xVqsbRm6
	 cp87hgPaLq5w6OkL+k/tbCd9MlZseHFe/qqvgQ0s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 165/540] bpf, sockmap: Clear the redirect target before the sk_msg prog runs
Date: Wed, 16 Dec 2026 15:47:02 +0100
Message-ID: <20261216145250.703894633@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

[ Upstream commit e4c2fe0b9a6206420cc71e1ba4675238b43cb18f ]

bpf_msg_redirect_{map,hash}() store the target in msg->sk_redir, without a
reference. After the prog has run, sk_psock_msg_verdict() makes SK_PASS a
redirect if this field is set. But tcp_bpf_send_verdict() runs the prog
again on a cork, and on the rest of a partly sent message. Nothing clears
the field between runs. Thus SK_PASS without a new target is a redirect to
the old target. If that sock is already free, this is a use after free.

Clear msg->sk_redir before each run, as the skb verdict paths do with
skb_bpf_redirect_clear(). Only SK_PASS without a target changes. It now
sends the data on psock->sk. Then sendmsg() can return another value. A
redirect that applies to more bytes uses psock->sk_redir, with its own
reference. The counts msg->apply_bytes and msg->cork_bytes stay as today.

Fixes: e5cd3abcb31a ("bpf: sockmap, refactor sockmap routines to work with hashmap")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-13-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 8048a347388d8..9be8c251d2fd8 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -932,6 +932,13 @@ int sk_psock_msg_verdict(struct sock *sk, struct sk_psock *psock,
 
 	sk_msg_compute_data_pointers(msg);
 	msg->sk = sk;
+	/*
+	 * The prog may have run on this sk_msg before: it is a cork, or the
+	 * rest of a message of which only a part was sent. The target of that
+	 * run is not the target of this run, and the sk_msg holds no reference
+	 * to it.
+	 */
+	msg->sk_redir = NULL;
 	ret = bpf_prog_run_pin_on_cpu(prog, msg);
 	msg->sk = NULL;
 	ret = sk_psock_map_verd(ret, msg->sk_redir);
-- 
2.53.0



