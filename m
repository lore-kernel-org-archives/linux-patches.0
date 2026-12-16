Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442660;
	b=hCEjb1KQXchcZkkKXmw3CUoD7FSkY+x090gb2xQ317HvkWWKhM+NfBsX/NsyGGq9V1k/
	 AnnSU0i/TMjSIg6a0YICMt2CYRCEL1wtQa53BeCwLwRzjweUlDjnYg1WmdfKopuhscPo6
	 2B7R/oUVwrwFsyQp1wSslw0zcVLi13dl/gHMi0NRcLEV+E4LOb3bBIBDrAvWFmkjNCgXp
	 X25E4bFNnVlSRTN+6BaIY4v22GVYXFnlcblcyKl7yMz83NpqHLYqkWnSrSbFg5h01jsBn
	 +KDfovr/jGW7M5hAzijQttG8k/Ta9y8xK8d/rNxZirLPadXr91rRubNUz6qUbNvVmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=boDYi7xyQZqRxUMxnXRkh7A2huJlUwwsv9g+im54ytw=;
	b=z8pLFAEWTvcpf09Wnjv8VP51E22goaV7kN/MRVYnj+RITT+PjAjF4C2GT8IZzjZVuwnF
	 3YrmomdQOctXi0sIlHO9GcYskKaJMUqCHOKeZU4YvZj1MZtCW5qX4piMzjqnaabaz/jY0
	 IFnIyOIRlR0P4scSQZiIvGbiwhFzguHQsC1vcVgvF8ouCUC6B3tI3iClaEl9CEurotia8
	 RArRF8ZwogdifMHpBazX7W4MzzZjbUfmAkZr5Xno1dlV9Bj1kniuskRK67BTBIydmkI80
	 RjF5wNyhQYJZgXoluhEJGJeyjCFeulOmY40D+bHmBNI9Q1GmE93Mlzvg9H0BB4rcbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L67IeQAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D85606A322;
	Wed, 16 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L67IeQAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644E01F00936;
	Wed, 16 Dec 2026 17:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442659;
	bh=boDYi7xyQZqRxUMxnXRkh7A2huJlUwwsv9g+im54ytw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L67IeQAGnqwvZvYtl8RmmUN+ZLqnDGgz3vQCm7GQCQuktJVu/DopqHDxtUTA/B4vb
	 EDjUQQ66LCNOAxZjky1UlwbpSeTSYQMs1rkZP+KkeZRpitQsrxTXQjEWd67aCgjWaf
	 xDY7js2d2jKwiqwDeIqR6eTn3GAJlEom0UmNc2uk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Lutz <kpanic@ff3l.net>,
	Sven Eckelmann <sven@narfation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 078/631] batman-adv: clear skbuff timestamp on send
Date: Wed, 16 Dec 2026 15:44:14 +0100
Message-ID: <20261216145256.131725484@linuxfoundation.org>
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



