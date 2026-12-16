Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436765;
	b=41YzYdyO+t+g4H+BCmDcPdCQPorgpj1q71vRmDKcaMgi+jmxGN/vaNZqzfUp8JFcAmno
	 1MW5Vf5ORycIopIe8k/nGDrZa3PF/kwdlSGazbr2QCORsPcYeQNl+QrvHuI1xYOOafv8p
	 Y5MRfxLW508fHUAuwnSyQlotl81A7TWOYY1bYrHm8Coj+vlTDA3c5KINc10uoKNRJ+knJ
	 5RQuUf1uMDy0cPzqgF1rrBRZ0dWyeXx3uQ5diC7H/TIHGiYkgirH7IhSQdhvxBtUdv6Dg
	 OBa9vgcR3QxznmJZsVrz4KMgv2sSb9ZE7/QSd9wDPGJymZoIWWdHKDFLZLsY8M4WwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nBi7ARM08PyXRn/z8IK4BNvpMeJmGFw/cKDwoQ9STyE=;
	b=TTBH9+9v8ld8Zba+N5Ukyk1VSwWjv5BxegCMry+BudENwX2wjau69+j/RHMECeKJBlzN
	 8I6h3gfNCyzluuYBcMDGBaFRGYcg48hl6qt4+o7igQ4GeyPAaC8mhydm6OQvTiKyfANWT
	 WatTjGxi41Wn6S8I1Xtuk2wF2U76mkaCcoA/McFnm5eAWK5cC1j5r0HCXQ2/MWB9OD70k
	 dUvy8z+kioWKOGqmMmugvMOUE/FrSkwdCokGoHt+HxEDJC/OvputQmWjc3ZVg+P86M/TZ
	 kfd1eUbC/VYfQK+JLDMauM8r3ApAD7EomjOO5xkq69mwQvS+ZqF3dOrPZHikOZarMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ROnsOa7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93058606A31D;
	Wed, 16 Dec 2026 15:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ROnsOa7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAA91F01562;
	Wed, 16 Dec 2026 15:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436765;
	bh=nBi7ARM08PyXRn/z8IK4BNvpMeJmGFw/cKDwoQ9STyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ROnsOa7Bcx6BSwFsxVPRbfyvlDzUXM/VMt2CukL0KE5vfiOvr+RxLmEVbUpl883Eh
	 lq97B8P3UGUEqTKZpZcMkh3c1ieNCPnCLh9WIWQsql9+lMHRExVbwNjdwc3MuDh0Oy
	 nRh6QSJGKvY0QOwKRfiZ9hy5vXCrKN3Wfv/ZAv1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lutz <kpanic@ff3l.net>,
	Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 049/986] batman-adv: clear skbuff timestamp on send
Date: Wed, 16 Dec 2026 15:38:28 +0100
Message-ID: <20261216145330.745897565@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 20d85c681064a..345cbdc7f38af 100644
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



