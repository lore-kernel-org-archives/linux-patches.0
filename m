Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380556;
	b=DblFhKa/qx1OjFutynADC9GQw/+iOHQC8sxzjjaNKMA6LnlPCJPPfCJXFlfZvgw/Iv5/
	 b/vkA0NUKELYPP0K7lE7Q7kem7rcatAVYel5tzKH/4l+0OF+ofg74COLQ3DZDbfAkWKG7
	 6jIeUUusDaJTzVpGKihVlcP6gmr1F76epK7F7L67G1qAk0KHqMvSnF0GL/SFzOw/ZUSiB
	 rWcH+enXNXMSxFgo/eQKOxeJ+QDaEAG1yklXVl5mO184ca9LNcQosTXr185bw/0e5RnQz
	 Bv5hr67MgRzs5nTPZ8jLJKnYsIV9tPRR1DzLeJslrUYu5/om9AzfQlyFruUMSYr791A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQHx6Lym2agLb5v08I76ZvtArFRfu0+5gynYpezW+Ng=;
	b=Pb20KOcenkS8+L9XeKvHbUiub9pUcyi8z9FdkVrZJyTC4j2AuaLNM4AMhGias/9r+ayn
	 npnkiFbRuIuW5BaXutt3cBuyYBOTpRXA8bcHqwH5FezHcRrJ70RNxpDDbhForGFj40lxy
	 w9FrI4LFfLsp+faxbzxfOTGDTW9/mYWozORQTjkJYiWCt+DBiRiDFRNw1IlU7w3z1rgoa
	 Urd+muIqAo/rblidZLhhNrtFOQmUH79c3uS/Xj7+aarj5/Gqw3SkM9apNmLNeYThkGmj4
	 M+yV/3S1C461fS/nD8/kiqzcoCHeHTyAlckjfm1ICveIPdu5bCJKDLE9ExMyYeCLXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nI7yHjeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A552606A680;
	Fri,  4 Dec 2026 10:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nI7yHjeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BB51F000C2;
	Fri,  4 Dec 2026 10:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380556;
	bh=rQHx6Lym2agLb5v08I76ZvtArFRfu0+5gynYpezW+Ng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nI7yHjehymlG2RmzJzxJx4pSb98qiJWXcnrDzL510Wwn8wuteMUzO0nUBOU7q6x6h
	 uodk0D4dQylOjRVPbzxFYPwLR03lXkbSorGk05UJaW0ETUwYDm3CzWBSOLVp0tnwD8
	 y77Lz0Ax0lzOyMJTTcCc/m6DrSYAflxIFfdyB1gw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 326/742] bpf, sockmap: Clear the redirect target after the stream parser runs
Date: Fri,  4 Dec 2026 19:03:10 +0900
Message-ID: <20261204100643.682053914@linuxfoundation.org>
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

From: Sechang Lim <rhkrqnwk98@gmail.com>

[ Upstream commit 14f6b10422d640695803c621687f790f6f3d2401 ]

A stream parser can call bpf_sk_redirect_{map,hash}(), which store the
target socket in skb->_sk_redir. sk_psock_strp_parse() never clears it,
and it shares storage with skb->_skb_refdst, so skb_dst_drop() later
passes the socket to dst_release():

  KASAN: null-ptr-deref in range [0x0000000000000128-0x000000000000012f]
  RIP: 0010:percpu_counter_add_batch+0x24/0x220
  Call Trace:
   dst_release.part.0+0xc9/0x180
   skb_release_head_state+0x1cc/0x2f0
   sk_skb_reason_drop+0xbc/0x420
   strp_done+0xcf/0x150
   sk_psock_destroy+0x85e/0xb10

Drop the dst before the parser runs, as the verdict paths do, and clear
the redirect after it. The parser's redirect was never used.

Fixes: e3526bb92a20 ("skmsg: Move sk_redir from TCP_SKB_CB to skb")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261126101950.1682160-1-rhkrqnwk98@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index c4bc16115c9e1..e2009a6be5819 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -1120,7 +1120,9 @@ static int sk_psock_strp_parse(struct strparser *strp, struct sk_buff *skb)
 	prog = READ_ONCE(psock->progs.stream_parser);
 	if (likely(prog)) {
 		skb->sk = psock->sk;
+		skb_dst_drop(skb);
 		ret = bpf_prog_run_pin_on_cpu(prog, skb);
+		skb_bpf_redirect_clear(skb);
 		skb->sk = NULL;
 	}
 	rcu_read_unlock();
-- 
2.53.0



