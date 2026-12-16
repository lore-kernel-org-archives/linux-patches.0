Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432897;
	b=Ha80Z4LgB7K9sY21m7pFzAdVW/1lbN0wbQHmteTIKRplcjdq1M2IpipARAVwjhkjFnHk
	 n4bAYJPBcCJ1OH7NT2a97J6spJPSqz29dw83xsV7pIH511gQFd1dEz8HtRtdNZOhbXpDT
	 wgc1vgFtaxJlBGje+iVleuliJPG20Eh0Y+bFdIqqrGcXYbjJRP5LTnvr0oops6EsX+kKZ
	 6cgInKgq5ADB9q70xGdmDSqIX8WVBDcZkqPBPd7aABmwSlLgAFqOlto4Ggcj/oC0uKdCe
	 SGh5xHHSVnk7vjpZOnVoEXAQFDaJBGuAQBaLnMuxUBF2g70D3lBZsF7kTOscNBKIRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fr3w7l7if7TlxwI/7TKquBwWqHieFzwP/iNeWX7GigQ=;
	b=BBdOIAvAdAb8mLf4TIzkGkJLKZp3DVtBjd7CMVRIqd53LRMzLise2pQYwIVlUew392A8
	 mbv1VyOdQ6gOyckNQ0arVvbU901qX9D3HW8dMBfIA6wQoOBCoJBcFzVoWAUenKz6dh0Vy
	 WY6orDAfY3p1yJb4SV0laWPZhfY2qRckqHnWVbF5Gc4vnq3YrlsOR5uTU6yPYLL9+6QcK
	 ccZFpYr3HQkUY+8DgtqJ1rrTuos+E5kBwyJPFKZ/lh5g2Jr735RVxOWW9rpQLWHHGGNeW
	 gwC/8Ab/t8a9io9QOy2dRaaZ6Q/GX3c7F5WDXZOXGJamQ4hle8KTjK06ompNH9TVErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjqHj5Ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900DD606A338;
	Wed, 16 Dec 2026 14:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjqHj5Ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7C11F01565;
	Wed, 16 Dec 2026 14:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432897;
	bh=Fr3w7l7if7TlxwI/7TKquBwWqHieFzwP/iNeWX7GigQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjqHj5Baaee5PrzdqDmd4LyL6VCcEwh40RpC/jwLncLRZA+PPQljaDc2KO08yUxJN
	 5KlpcewO4RKufXnG+s0PtLwi4xdVIKJjswplGX20mBGCgGOBTlNQF29efc6S2X5nBu
	 JKLZSjmLO7PtmpZsATbIYq5x/nhoYlRFiMDE9aLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lutz <kpanic@ff3l.net>,
	Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0013/1124] batman-adv: clear skbuff timestamp on send
Date: Wed, 16 Dec 2026 15:35:54 +0100
Message-ID: <20261216145343.047110993@linuxfoundation.org>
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

From: Sven Eckelmann <sven@narfation.org>

[ Upstream commit 29430956eb5720ab86a57cd1b6118eaa795bfdd5 ]

When a packet is forwarded, it can contain a tstamp in CLOCK_REALTIME. But
fq's scheduler expects a the CLOCK_MONOTONIC timestamp. If the timestamp
wasn't reset, it will simply drop the packet (horizon_drops).

commit 8203e2d844d3 ("net: clear skb->tstamp in forwarding paths") already
fixed this problem for the IPv(4|6) code base. A similar approach is taken
here with the more skb_clear_tstamp() helper function.

Fixes: fb420d5d91c1 ("tcp/fq: move back to CLOCK_MONOTONIC")
Reported-by: David Lutz <kpanic@ff3l.net>
Closes: https://www.open-mesh.org/issues/489
Tested-by: David Lutz <kpanic@ff3l.net>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/batman-adv/send.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 929b6dd34c107..97d5e72a8b596 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -92,6 +92,7 @@ int batadv_send_skb_packet(struct sk_buff *skb,
 	skb->protocol = htons(ETH_P_BATMAN);
 
 	skb->dev = hard_iface->net_dev;
+	skb_clear_tstamp(skb);
 
 	/* dev_queue_xmit() returns a negative result on error.	 However on
 	 * congestion and traffic shaping, it drops and returns NET_XMIT_DROP
-- 
2.53.0



