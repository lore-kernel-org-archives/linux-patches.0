Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433296;
	b=e6VEVp0+d7GbJvu5kkToqz9O6PiN9QD15yw83GjMKlIjSY5bqyf2mhOny4U7/LLsYkr1
	 Ow+eBae07L7nJscQdwP5qCqujRqumrDlJ3yrN4LRAule5HF4R4VfalQrp3sHMVKZzzSQJ
	 aKpz/Y3XaMEaPyiDm4z40FZAyz7yvXa9c+W8xOeWxLPtB6hJRTZWonwGi6RSN7IEzfk7L
	 o2HbwxEWhqjFJlcGjv6e+4deiHXdLYNXu1h2JPS7xBueOJl2tRS6DlIIniVQAMW5ybM2s
	 MFNxoiOjhd4JPkZmVFCWhTzJ+cbqYFttC0TVzukQ/0FYJSVTCdQokvU12kN2OPMRXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K5ZsxkLkye/qKGMGq4+HG4DKsSxFaYwTGPaTL7YzxM4=;
	b=0CRT6Fn2O0ivFhw+YsBseZ7SNsdQVf8lB9BcEzyoRuZveC04kzYPN34z7dw6P+QiYz1l
	 UQKs+LSVM9LxIO4DHHFl8Y5ykwpM6hH/Qq3Tv6tHd9HJAAwWbG/p7D0WItdXKJMGRKw35
	 m1FDa65XsmkfJSK3rbK/KjEi7QkOx3PmComQk95NrPRg9UCuevjMVnFKYm/OgaUEvWL4y
	 j8z4qwSbUUWx2awIke6d/Q5Ey3DCO/ar+ZQe7FHPtI0wITmXfbPnCyfuL/jnirPn/9azO
	 il5G9BVJ7AEELH3Dcc4G6bvkA10CsZNVEOvZm4EGCdmSXKgNjdhfSMRsd9JZkmVgXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ne256XBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305C0606A31D;
	Wed, 16 Dec 2026 15:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ne256XBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85CEB1F00936;
	Wed, 16 Dec 2026 15:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433296;
	bh=K5ZsxkLkye/qKGMGq4+HG4DKsSxFaYwTGPaTL7YzxM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ne256XBqfN+iA+R1e8ZMYYKvN85xNPDcxsA8aJJ0Aa2Cw7778ibF7atkPWV4jdQs0
	 00suWTJnfW1aP5dMTmvZxZrtPNyml0LD+Hml4sde1oVTajUeIeQCr1Yrja7Epsvt++
	 MqWMq+Bh8OJ9+LFa8pacxAEU6Gp8s1kmnhj7GeFI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0153/1124] ipv6: rpl: unclone the skb before modifying the packet
Date: Wed, 16 Dec 2026 15:38:14 +0100
Message-ID: <20261216145346.413618132@linuxfoundation.org>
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

From: Andrea Mayer <andrea.mayer@uniroma2.it>

[ Upstream commit 322fe17ee64e65bab4788a68f40879fe700a54ba ]

ipv6_rpl_srh_rcv() modifies the SRH and the IPv6 destination address
without ensuring the packet data is writable. The skb may be cloned, for
example by an AF_PACKET socket receiving on the ingress device.
ipv6_rpl_srh_rcv() then writes into the packet data shared with the
clone. A read from that socket can return the modified packet instead of
the received one.

Fix this by replacing the existing pskb_expand_head() with skb_cow(),
which also unclones a cloned skb, and still makes room for the new
header. After patch "ipv6: rpl: fix skb->csum updates in
ipv6_rpl_srh_rcv()", Segments Left and the destination address are
written into the packet after this call. On failure, the packet is
dropped with SKB_DROP_REASON_NOMEM.

Depends on patch "ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()".

Found by the Sashiko review of an SRv6 patch, and reproduced in a VM
without kernel changes or error injection: an AF_PACKET socket on the
ingress device reads the modified packet. With this patch, it reads the
packet unmodified, as it was received. The failure path was tested with
failslab.

Fixes: a2f4c143d76b ("ipv6: rpl: Fix Route of Death.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260925133807.32-1-andrea.mayer%40uniroma2.it
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261206184514.38-3-andrea.mayer@uniroma2.it
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/exthdrs.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index a1581391b05b6..8e00dff52c0da 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -584,15 +584,12 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	skb_postpull_rcsum(skb, skb_network_header(skb),
 			   -skb_network_offset(skb));
 	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
-	if (unlikely(!ohdr->segments_left ||
-		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
-		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
-				     GFP_ATOMIC)) {
-			__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)), IPSTATS_MIB_OUTDISCARDS);
-			kfree_skb(skb);
-			kfree(buf);
-			return -1;
-		}
+	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_OUTDISCARDS);
+		kfree_skb_reason(skb, SKB_DROP_REASON_NOMEM);
+		kfree(buf);
+		return -1;
 	}
 
 	oldhdr = ipv6_hdr(skb);
-- 
2.53.0



