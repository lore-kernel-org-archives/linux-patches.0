Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440802;
	b=rhB94Sq5LfNGsT9rSlKGQ0QaIevlhw93WbK+fCPMK8q6B+XbKv2NRUTLWHLHga+x/f3U
	 m3naCM1k5uQRSbRpoRRlqGlbgrQ06Tz1s0A7J1OAmlKl+uHDAi2PTNXmLDrN4a7dF0Hue
	 lZKgQJjfBGcPK7BqtRi62ot7/krfbRnnKoHG+J+FkztX9IsMCL6F4CLzknHh3MrbMsDkn
	 7fAAf/hN6HlypkVHmPLbZMZcwX06JZr9S2YdnrIpQzU1vIxHEY6GLbm7TMFPkN/V5gdz9
	 WMwLeWIewJ/s0HphIsU5uov5fmvyjTN4tJHvtIeNSnshLcP+yxa1fBElGNYzq1VtLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpoDACqauXiu7ny5ZREAuDMf+R9ILN0L+XF7Aqiszp4=;
	b=5twQleWgf+kafYEbkk26oDrZcizuHLHURaIszEMnQTmmlGeHNjsmPNxs4OiE4B4ITx4B
	 gViJrKHff0b4lqCUrSXnYQ6dZkBixhq1IsHPvr21glwUGJ8kcrLwDzWNKaT52QkxPO6Hz
	 e+E+RxPYndXObV7ECtFBrURSZblf7zWV4L4hvWwyPcgCblpRdMmNrFplS2mmij6v/gCJW
	 GjrXsBIAbYJL5+IylbuinwLrvl/AwybfCDw6eii2Ye7Nw8L+FwZWHyOsJIUS3nRhqDQDc
	 6G03KIvH5rcabg5Zoi4U7P/ZJQRBmEltkQWmrMtK6arj470D7Rq9Lah7S8qkAu7Gbsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfautLEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57FD606A321;
	Wed, 16 Dec 2026 17:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vfautLEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E9E1F01568;
	Wed, 16 Dec 2026 17:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440802;
	bh=UpoDACqauXiu7ny5ZREAuDMf+R9ILN0L+XF7Aqiszp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vfautLENY6eo5B8iK8kT92Iw5QNpbaHRBR85/o2qK0u/HZXE63kcfVFQd4pE/HcNX
	 QAkuvTqyh734HdR5T6/zf43jHQCJoP7C5eKD/Vo4ufppekDXxPfrAXIIn59L+SiOZS
	 k3M4OewL5tgXrPDp0g3IBTNhkua+zZjN83EV0uaI=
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
Subject: [PATCH 6.12 181/747] ipv6: rpl: unclone the skb before modifying the packet
Date: Wed, 16 Dec 2026 15:44:11 +0100
Message-ID: <20261216145310.585180468@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index c0d6664b2c16d..682f82cdc08c0 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -587,15 +587,12 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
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



