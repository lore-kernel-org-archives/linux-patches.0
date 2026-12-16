Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444464;
	b=Wx4tnYjT2DctmxoLr/WKZGmU+AZh3yxyV4Yqph9kzadjNSi1hwaN8z8+iN3jg0xiyRm8
	 Jrea7qk0FVKgJVUtJj798Nec2seh1Gtd0+TFwshUHrMuIo0uAs77jqXZRdUd5EziV2Vww
	 uVI+Td4MS+lOWjnP7favCm4kIB+nqj/2xpe/ZBNqQT03xpWrQiWIj46o4HG7L2vuJfAID
	 1swExIypFatpMGpajDyM26m9XLrOGujiJJMFBL78Y5vxxJBP/ZgTVXW8m5KhPLbyh8nvr
	 hGohZOCTpVIwBiAoF/GSRT+kbwlBc32PK/+XZP27pNwwJqMplS4lwmHLNYEvAFVvBDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FyofU/PnYXmKYSeNN9ttcPstKQsKk0Q+Y4ur2CKF8+A=;
	b=BhUKyOute3AjEYASih+dAg54+H6dMhQ0b8O6zlYmSQtXXvZl1JjlOnRsk3h6tMtaDooc
	 MCHh+jsFAOsuqo4vhFwZnSuuElWAEcEuO/0OttC5znr3bd0fQ80Gr0QsppWcJDUUAL+QN
	 lf5/1CaEbmkFUguxCDxfCFQRSnriHLk41cGkLkoSi6fC+JmPfrGFDB3Ujxx75n6yrvqhL
	 fgixUvCVKE1AVtsJue935jGNggR4ZImhIFWFzhbi+699J9sSc+l12xTjGmzNceuDtIvbg
	 BsHP33UA+cUaMpNIal/6EN6td7NgzPhQaRwJZzv/rP1mAKAmqKLn8/3GkFy4mNUeSsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CeL18fT1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83F5606A696;
	Wed, 16 Dec 2026 18:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CeL18fT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E211F00936;
	Wed, 16 Dec 2026 18:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444464;
	bh=FyofU/PnYXmKYSeNN9ttcPstKQsKk0Q+Y4ur2CKF8+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CeL18fT1ycttviJuPr0s/1VGfxviv9OfcsgGnOlXT4wBkRd+XMt0ZYJgF6moAYyr2
	 rE5GJ0ilRvoFlrvyvLiWg/I/D6NiuzLOhXKlP92/sQbP1kLOULCbrjTmX3QlgP5onV
	 7CKL+Cu5vAobiSrrRBtWfTJXdIeuIfGkIrxpFzQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lutz <kpanic@ff3l.net>,
	Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 081/540] batman-adv: clear skbuff timestamp on send
Date: Wed, 16 Dec 2026 15:45:38 +0100
Message-ID: <20261216145248.333652567@linuxfoundation.org>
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



