Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440502;
	b=TswCLTMA9VHOH77D1/WJwVPCTVkwTwBkqpOHs8duxCwzYWROgDu7dyfXPrsU7dEN5AX2
	 QmXaTlInz8lLIz1mFmrTEBasfZkKuR/zsBrd8kI8QzRb4yorVgEs4u8+S7m5HnYeHuBZ2
	 4W/TW6EM4e/EOZ1NpebDyi7pPJjFRRTJHUh0AW0uV+E3S8mmMVOZnHrThxwasO2GzOpUq
	 8UYixIP50v67cu98l5rzmTIg7ofuL0H/zsKszzm7ZdK+/+uVRKpp0YgDam/kit5Nj6k5y
	 fTMM//fSliYo2OGWFXHNcbUOPyqWS2nKFUpJcaI+r9yP59of58p0gq1snHFYNudijrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mS6QLZ2QShF6hxo4ahrd2wD8iMwV3RXjq9U5lUQw0Cs=;
	b=NjuERJLlNjemOS8izMXNGlaeRlBBCG99srkFj43k2ptb1D6B0pLpCITOh7j7TEyNT3nq
	 6ZDh2XhNTRqbUYe/NBOShIxUMIVkWutGv68ObRSqOFdoBYyUx1HGSIgcIgqMB4KA7h7ZU
	 W81SXV24Fq6BGncT02RU3aARQ7RKjY2bIiuK1sBcPFQRO8SUKDRiwcDr/0K4X8YBIFMSz
	 8++Y+Fy1E9/bvMH7ldUoabRTCEFl5EjZJI+mM6KTyXtMHF3Ci/ffUhafbNj96UjH2kmQG
	 la7RqFvwINLufGhNPG0+/T5MQoyKLAVHDgiX1qJBCVWRZPbbpiy90LyP658g7GpcljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEr+cZmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D78606A338;
	Wed, 16 Dec 2026 17:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEr+cZmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDFA1F01570;
	Wed, 16 Dec 2026 17:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440501;
	bh=mS6QLZ2QShF6hxo4ahrd2wD8iMwV3RXjq9U5lUQw0Cs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YEr+cZmYZJcGcs/+bM+UN6IFholdhbq8DuXmiX5wYiflcsGk8nE2svgZxfiy9EFVk
	 0WuUpJGGOL19L1GUqndBENphM5XdO2QxFY7b+dezr4b5zS1VIQ66rDleU/Os5sM4tS
	 Inp+DkUXrQM2B9IPjRbtIddcsZI9yYVjAq7e7DSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lutz <kpanic@ff3l.net>,
	Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 090/747] batman-adv: clear skbuff timestamp on send
Date: Wed, 16 Dec 2026 15:42:40 +0100
Message-ID: <20261216145308.107382907@linuxfoundation.org>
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
index 0379b126865d7..5c03f37ba958e 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -97,6 +97,7 @@ int batadv_send_skb_packet(struct sk_buff *skb,
 	skb->protocol = htons(ETH_P_BATMAN);
 
 	skb->dev = hard_iface->net_dev;
+	skb_clear_tstamp(skb);
 
 	/* Save a clone of the skb to use when decoding coded packets */
 	batadv_nc_skb_store_for_decoding(bat_priv, skb);
-- 
2.53.0



