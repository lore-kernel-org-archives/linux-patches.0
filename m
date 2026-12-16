Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444172;
	b=d73sJ4F+57cGqgHoY5m3eABCydKz6Ji5nekTe44WwGIhEXlpyM1y09njkEimJpJXbepx
	 QupBoAG/QFMENz9vt391KNhcvurtx998UOe8w510K6wtVaRIzs7MwHu4uZlsY2G1KfHe5
	 9bPHmWQB6NE1nmJrHzQlbWTmOCrEu2FPfDDVudm0Mv7xLRD50CcGWa3mo9uKnTtXMqARv
	 efBbaL8QZvneVVyUm5EaKTWi6Oi6vEb1RV2Yzc4Rp7RFknsF4QqtbVDcFxpzhSUZXXUTA
	 UPxApWhltnwzfxuRUfKsIXk9ujGDQSxOtheXFAsTdGIKf4HJzOZYqqn84jmXuIZTA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO1SF5ah+hhar5f0jJ3VCMxpuun7gyj4B1kKVk2072Q=;
	b=5C8OyUZ04fLpjgArEEIx+Q+WtXBpjqZ96YaRVF61GLEFJD9OrzNdCLOD+7XXYBySwDKQ
	 WxJEvmB1ishIqKJw4LuRhAvi+4VFlMSU5ckSB+ldANnSz9LBC9zEBoz/USfXgx3Mu8hEw
	 VoCbEP5dPvxhPCmeq59TY4avaRiW2cjeH3RltLf9Ef92bcPxKT4wlAaFcR4orPuggyl66
	 3LYKFykv5jv5ZIyvFcvXu94pyYvlMEkoOTW6rzwPQAyR/78+jTKiMkciVOpTVxOtD619Z
	 eYaqaPMVewlpUkv2XWmX79xUwHSw09S0lEQUbiyyjUqq3jpTTsvxKcd69AdHfrCFdeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qVdyQp5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C145B606A31D;
	Wed, 16 Dec 2026 18:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qVdyQp5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2216E1F00936;
	Wed, 16 Dec 2026 18:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444172;
	bh=AO1SF5ah+hhar5f0jJ3VCMxpuun7gyj4B1kKVk2072Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qVdyQp5d6IAOz0vC7Iurbz7WBuJ0do7uMQOP6+fjpiTphyTYebA+7RtmjXfRVc1Fo
	 xHZ5qyP6qpX+2tmaDw2AtfIXJhi4UgBdh/dsmouVGWgRfagH2D5GX14idJ/Muwg5NR
	 5IyN+8Szc3vojLO6N7BESkDtuMISyQbXNRbIiRTY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 019/540] net: Make skb_ext_put_mctp() idempotent
Date: Wed, 16 Dec 2026 15:44:36 +0100
Message-ID: <20261216145246.752625243@linuxfoundation.org>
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

From: Jakub Sitnicki <jakub@cloudflare.com>

[ Upstream commit dbe45b209edf9b43ec56a1e6858c055c1eb332c3 ]

The MCTP flow extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Handle the
release in __skb_ext_del(), which is currently missing, and make
skb_ext_put_mctp() safe to call from both paths.

This will let __skb_ext_put() release the MCTP key without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Acked-by: Jeremy Kerr <jk@codeconstruct.com.au>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-2-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index b72d6af920a0b..c535b483aeee7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6685,8 +6685,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
 #ifdef CONFIG_MCTP_FLOWS
 static void skb_ext_put_mctp(struct mctp_flow *flow)
 {
-	if (flow->key)
-		mctp_key_unref(flow->key);
+	if (!flow->key)
+		return;
+
+	mctp_key_unref(flow->key);
+	flow->key = NULL;
 }
 #endif
 
@@ -6698,13 +6701,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 	if (skb->active_extensions == 0) {
 		skb->extensions = NULL;
 		__skb_ext_put(ext);
-#ifdef CONFIG_XFRM
-	} else if (id == SKB_EXT_SEC_PATH &&
-		   refcount_read(&ext->refcnt) == 1) {
+		return;
+	}
+
+	if (refcount_read(&ext->refcnt) > 1)
+		return;
 
+#ifdef CONFIG_XFRM
+	if (id == SKB_EXT_SEC_PATH)
 		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
-	}
+#ifdef CONFIG_MCTP_FLOWS
+	if (id == SKB_EXT_MCTP)
+		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
+#endif
 }
 EXPORT_SYMBOL(__skb_ext_del);
 
-- 
2.53.0



