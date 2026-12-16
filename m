Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442508;
	b=tsVpZBYL5c5+FTjIfR6KW9lsfqy6eZvVM8CE2FPM00qTX4gz5EWRaNrrBySkqAe+3KfT
	 Q4WTnRqIaPR7SecS5XVksvY08yXij1kOjfYLJULtKYn9jKxXqLULH1dYfo7zbKUK6bffa
	 7lGxeCvEU/xaip9o1nSxs8YnlxKxlmtbZuLkpcjtJeuJTdL2xEPbI1Sb+KodP9WnGL+Cy
	 +OrgZui08y9wDn+2gxAKXpmgaEgNy1kHXWcq1n6AUW8cOiB96vrE7NRn7t9+uk0hCjt3D
	 OhT8IZCbfRAzIB7xXIWwx4CThhyGV/GvjpXxwj4wVzfHj2R90SFhQXEeaRPzQLOAYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UmHii2s4XEblT1HI9xv4tKOFqvpqKPWepZEg6F0G7aA=;
	b=xTk11XOZGOh6Sziyl2o4aQossj1uW7QxaPT+gHevRzSXeAPBQefg+fHMv1BVCkiOLQ4o
	 Qmj1NoNGrWNgEbVzvxaTs0FiUX5BBkykgJP33VadTnJUmj4K9ecU5x7+5LmXquZMjB6XI
	 aQUJoMoVV8J9agDvB1w9z6UngKMD/sXn9cmJfpoTLV5/lSoz3j9vGAlw9fpIzf2mXqn/7
	 jZwPMw69CQ8EIBlw1VT4VlZcOzUa5W8eIVfIT2UfuV0l/+FNLHHARklzYyhBwbTJGLzjQ
	 okztL2opyJqjVAt9+ZpdDOs/UBO1D7uo+SZ7p8N60e8jYxrpyTvSVdr3sunELRohRtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJCJFTUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165C8606A31D;
	Wed, 16 Dec 2026 17:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJCJFTUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7225B1F00936;
	Wed, 16 Dec 2026 17:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442507;
	bh=UmHii2s4XEblT1HI9xv4tKOFqvpqKPWepZEg6F0G7aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yJCJFTUATWYzFVR7uc+GFcmvGI+GSjeKqJFGyFPDrZU3lEDNv0LEqZMcZTn2g7MZR
	 EaCNRB0KBRShsiT3GQWIdLi0tDvW1yzLAhapuA6RqreBqO2oSa8HBCuFqABVU8WFho
	 uyCuUtr75nn+zupQrZ9ZudwsfFw1IM4e1Pm88Jxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Jason Xing <kerneljasonxing@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 061/631] xsk: set network header on skb at generic transmit
Date: Wed, 16 Dec 2026 15:43:57 +0100
Message-ID: <20261216145255.676481511@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jason Xing <kerneljasonxing@gmail.com>

[ Upstream commit ef7bf0628915c18d9391fb0c1fa78b581ab2c4be ]

When constructing an skb in the XSK generic transmit path, neither
xsk_build_skb() nor xsk_build_skb_zerocopy() calls
skb_reset_network_header(). After __finalize_skb_around(), the
network_header offset defaults to 0 (pointing to skb->head). The
subsequent skb_reserve(skb, hr) moves skb->data forward by hr bytes,
but leaves network_header still at 0. This makes skb_network_offset()
return a negative value (-hr).

When such an skb reaches a tunnel driver like ipgre_xmit(), the call
chain pskb_inet_may_pull() -> pskb_network_may_pull_reason() computes:

    pskb_may_pull_reason(skb, skb_network_offset(skb) + nhlen)

The negative int from skb_network_offset() is implicitly promoted to
unsigned int, wrapping around to a huge value. This triggers the
DEBUG_NET_WARN_ON_ONCE(len > INT_MAX) in pskb_may_pull_reason().

Call trace from syzkaller:
  ipgre_xmit+0x958/0xcd0 net/ipv4/ip_gre.c:658
  __netdev_start_xmit include/linux/netdevice.h:5400
  netdev_start_xmit include/linux/netdevice.h:5409
  __dev_direct_xmit+0x4b6/0x730 net/core/dev.c:4942
  __xsk_generic_xmit net/xdp/xsk.c:1079
  xsk_generic_xmit+0x277a/0x40a0 net/xdp/xsk.c:1120

Reset the network header so skb_network_offset() is valid (0). For the
non-CHECKSUM_PARTIAL case, unlike AF_PACKET, AF_XDP does not need to
locate the real L2/L3 boundary: an AF_XDP frame is always a complete,
opaque blob from userspace. So resetting the network header is enough
to restore the invariant and avoid the crash.

Note this is not sufficient for CHECKSUM_PARTIAL skbs, where drivers
derive the L2/L3 split from the header offsets for checksum offload;
that will be handled separately after this patch.

Fixes: 3914d88f7608 ("xsk: Respect device's headroom and tailroom on generic xmit path")
Cc: stable@vger.kernel.org
Reported-by: James Sawyer <jamessawyer@outlook.com>
Reported-by: syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f16c1b285c9f63994eec
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Tested-by: James Sawyer <jamessawyer@outlook.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261120073917.63158-1-kerneljasonxing@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Moved skb_reset_network_header() from xsk_skb_init_misc() to just after skb_reserve() in both xsk_build_skb() and xsk_build_skb_zerocopy(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 6fa2320f751c7..59955165de4e2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -640,6 +640,7 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 			return ERR_PTR(err);
 
 		skb_reserve(skb, hr);
+		skb_reset_network_header(skb);
 	}
 
 	addr = desc->addr;
@@ -702,6 +703,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				goto free_err;
 
 			skb_reserve(skb, hr);
+			skb_reset_network_header(skb);
 			skb_put(skb, len);
 
 			err = skb_store_bits(skb, 0, buffer, len);
-- 
2.53.0



