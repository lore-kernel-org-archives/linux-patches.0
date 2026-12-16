Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441307;
	b=mtGSwUce7MSxRscRh0ibwvQIPg/hCVF/rgLMGYTaaHw5FYw3FnYXVcBqpsHFjlYvxN8X
	 +AVWO76bYDjneC66Lg+MM+23lqbjIS2+iFVchZoOIXWM4bC4YmetDzyz3pHqL815ym2j4
	 l52wNhiiYWlHKbX7Nq0zG8aPZbtojW9/9FYu+cYpfiKe4W7Y1u0OwIf8wZT+lC5YHYD7I
	 zvz/B/WsKp++hhX5yebe6p8WmOXXRId+vVuFHgrDJxCgzxyLCf0EPs3kAYZ+4qXHRxpta
	 D8yeLVz78bqLog7zl8TYcml2D3K7deVnCcBFCcrI3fbmIZGEQcGWwSSCpl2QGtkLmQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pddCD1HpmIFxmd5IyERZNBwrElpsrYk6PDMY9jIWVis=;
	b=mFd68AfQJrurJ0q4K+IhTjv7ck9IR0HjK3Qxz7GSH4lVfTGYUpl+HkvcquGgVAFidlKk
	 XiYwSvlRF20Hb08iGbmG5xz2cJ6FHl7dtZqa4lP3yWnKbvyPwLtbl7+KdAjqh6n1fbSmK
	 jSXd1CZKolm8XN5+ZUthhhFncw6TyrwWKA6FzQWPqBk61QQz1GXFP6LSh/rkUa/jAGDSI
	 G6zwXufWPlhSHEhlh1PmuMGDKdlBloQAPrLh9Y6ZExAy0aLlWZAIucKy5zQ4g/FZc+mj3
	 Yhhke8vCKlatg9rcCgObydv18wp0ZbBHCSwYrm2BDPXh00EU7zgGRQkde8u7UB59Lcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KA5zGxJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216FB606A326;
	Wed, 16 Dec 2026 17:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KA5zGxJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D481F00936;
	Wed, 16 Dec 2026 17:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441307;
	bh=pddCD1HpmIFxmd5IyERZNBwrElpsrYk6PDMY9jIWVis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KA5zGxJp6bPeKF5BtQi79/jYVe+slpRTLE6L65Fb4kjaJUxi6sJjLGm1+VeGNn6wn
	 NKRmgf46NIL48SQLsqYWQ6oQDYZF6/ZOyMWAZZKTerSeqv3SCFu3WsReRkIib37gwb
	 LzMgbMbCaOsRWgkGw8D90T8PjIT/WpXJTcsfkCfE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 376/747] ipv4: icmp: dont quote decrypted payload in icmp errors
Date: Wed, 16 Dec 2026 15:47:26 +0100
Message-ID: <20261216145316.157403946@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Todd Freed <toddfreed@meta.com>

commit 098c4ae912cd1e6fcb10d3df4cfd685272ffad6a upstream.

An ICMP error quotes as much of the invoking packet as fits in 576
bytes. If the device had decrypted the packet (as indicated by
skb->decrypted), then the ICMP error is sending part of it back out onto
the network in cleartext.

The two offloads encrypt different parts of the packet:

- kTLS encrypts the TCP payload. The TCP header is in the clear on the
  wire, so a quote of the IP header and the TCP header, without the
  payload, would be fine.

- PSP encryption also covers the TCP header. The quote could include
  just the IP header, but then that's not really useful. Linux receivers
  want to look at the L4 layer on the quoted packet to look up the
  related flow, so such a truncated ICMP error packet is just dropped
  (icmp_socket_deliver()).

A decrypted PSP skb carries SKB_EXT_PSP, so the two could be told apart,
and an error about a kTLS skb could still quote up to the TCP header.
But then whether the TCP header of a PSP packet goes out in cleartext
would depend on the extension not being lost anywhere between the
device and here, while skb->decrypted is what the device itself set. So
don't send an error about a received decrypted skb at all.

On Tx, skb->decrypted is also set. An error about a locally originated
skb (skb_iif is 0) is sent in full as before, if it is routed to a local
address (RTCF_LOCAL on the route to the packet's source address).

iptables REJECT, and nft reject in the ip and inet families, send their
ICMP error with icmp_send(), through nf_send_unreach(). So now, a
received packet which the device decrypted, and which hits such a reject
rule in the PREROUTING, INPUT or FORWARD chain, or in an inet ingress
chain, is dropped without a reply, like a drop rule. nft reject in the
netdev and bridge families builds its own error
(nf_reject_skb_v4_unreach()); a separate nf patch applies the same rule
there.

Packets which weren't decrypted are rejected as before, and so are
locally originated ones in the OUTPUT chain, if the error goes to a
local address as above.

The next patch does the same for ICMPv6.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261023234640.1459291-1-toddfreed%40meta.com
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Suggested-by: Björn Töpel <bjorn@kernel.org>
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-5-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/icmp.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/net/ipv4/icmp.c
+++ b/net/ipv4/icmp.c
@@ -786,6 +786,18 @@ void __icmp_send(struct sk_buff *skb_in,
 	if (IS_ERR(rt))
 		goto out_unlock;
 
+	/* Don't send parts of a decrypted skb onto the network. A received skb
+	 * was decrypted by the device, and the transport header may have been
+	 * encrypted. The different offloads can't be distinguished in all cases
+	 * so simply don't send the error.
+	 *
+	 * A locally originated skb to be encrypted may be quoted if its source
+	 * address (target of the error) is local.
+	 */
+	if (unlikely(skb_is_decrypted(skb_in)) &&
+	    (skb_in->skb_iif || !(rt->rt_flags & RTCF_LOCAL)))
+		goto ende;
+
 	/* peer icmp_ratelimit */
 	if (!icmpv4_xrlim_allow(net, rt, &fl4, type, code, apply_ratelimit))
 		goto ende;


