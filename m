Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436803;
	b=MnriyFdR0ArBdpFepRPRXPM2/QQiCPKXyAZAFWXxqYmJhDvTkU8UznVNB4OL0YirqIzq
	 ez9nD92Sq+/8LhZDKUauy+A1wSmssfj5MzIglL+Rw+tbqYSB6ZsTYk+p0gs2jadNHCSMC
	 dhVfi8LW+4Xh9Vw9iQo/anFk5NRceHw2uUPMzbNOAMNux9RMGqT1oCLNDFUFGUjxv8nKP
	 7Bsice9avUXkO/MnQKa/W8T4/Ffsu46vM+uwIOtQVekUVExbEL+jePor6pEZ/JdDK82cg
	 T5iVg0CukPZ/pNUwlWqcIChtbI6AscRAqzBH5b6qck9xM6tUZ18iEafeBkBIPN9ofxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evRFf/87N+DVktv0k2mvka/pycAErapfRiWpTBipxVE=;
	b=1hXKwLy3hVHTTmRpMlHNUPpvr/D2UBPxGWjSD86Ma4HFS2G1uvzmakJ8GW6fhCtVQNFm
	 Z5w+qnqTLgfJt6nTKaPjF1mS3R7k3NJrZ905qzq9WiuaLi6XlsS9z/2jlTdvgBbQI4dib
	 mM9Tot9R2aUNlIP7JSJzUb4yFC6AWckwevb/X2ShqV0qwu2Wh/r6x0zYBvv2HCN+dOFVw
	 M/VpEvoh1l0FVKd6U3t3PzkLzRWwC34EGl4p6CHmeESs+etyMVvbmTH+jyiwJcx/Rng+N
	 RDXH3NG60BYDAndl72QjkedknHOU66AvVTiXvJQpRJlInw4IpLnH9VnaB34Z2Z+DJjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pbjmKwFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57BA606A321;
	Wed, 16 Dec 2026 16:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pbjmKwFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9441F01567;
	Wed, 16 Dec 2026 16:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436802;
	bh=evRFf/87N+DVktv0k2mvka/pycAErapfRiWpTBipxVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pbjmKwFx+uO2T2DNPexPREATeaP2bxaUA+fdsdQERA0oAidpL3yIy2Jk2wUWWjP/A
	 dUWYSOKm1dfNdmfowUwdy8OlNulQ6QVHQfbHoYNe0g9EbP8i+EgXGklAT0hm6lZIwE
	 ciJy28G3jwTn4KC4NzblkfhwElCO92Zr+03XD7TI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jason Xing <kernelxing@tencent.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 025/986] xsk: prevent CQ desync when freeing half-built skbs in xsk_build_skb()
Date: Wed, 16 Dec 2026 15:38:04 +0100
Message-ID: <20261216145330.053306930@linuxfoundation.org>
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

From: Jason Xing <kernelxing@tencent.com>

[ Upstream commit 3dec153ae484e3b2ddac841156e197ba54c8df94 ]

Once xsk_skb_init_misc() has been called on an skb, its destructor is
set to xsk_destruct_skb(), which submits the descriptor address(es) to
the completion queue and advances the CQ producer. If such an skb is
subsequently freed via kfree_skb() along an error path - before the
skb has ever been handed to the driver - the destructor still runs and
submits a bogus, half-initialized address to the CQ.

Postpone the init phase when we believe the allocation of first frag is
successfully completed. Before this init, skb can be safely freed by
kfree_skb().

Closes: https://lore.kernel.org/all/20260419045822.843BFC2BCAF@smtp.kernel.org/
Fixes: c30d084960cf ("xsk: avoid overwriting skb fields for multi-buffer traffic")
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Jason Xing <kernelxing@tencent.com>
Reviewed-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Link: https://patch.msgid.link/20260502200722.53960-6-kerneljasonxing@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ef7bf0628915 ("xsk: set network header on skb at generic transmit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index d56bb195aa515..a131a43f6cb68 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -928,8 +928,6 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 			return ERR_PTR(err);
 
 		skb_reserve(skb, hr);
-
-		xsk_skb_init_misc(skb, xs, desc->addr);
 		if (desc->options & XDP_TX_METADATA) {
 			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
 			if (unlikely(err))
@@ -1023,7 +1021,6 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 			if (unlikely(err))
 				goto free_err;
 
-			xsk_skb_init_misc(skb, xs, desc->addr);
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
 						       xs->pool, hr);
@@ -1073,6 +1070,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 		}
 	}
 
+	if (!xs->skb)
+		xsk_skb_init_misc(skb, xs, desc->addr);
 	xsk_inc_num_desc(skb);
 
 	return skb;
-- 
2.53.0



