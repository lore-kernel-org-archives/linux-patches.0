Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440396;
	b=Y5i/mqyT56/+Vk0Kl3sBTlO/8fLnIAZoKHtTtsXwAN1fVDMewQqA5WGddnXLL6CgR8wU
	 r34/RSKJb0QelxN932M97zqvrc7CQflhR0O4UBWs02OungQgH628QtKF+NiAs8ykmcpSk
	 uWKbGQhAlTDqLltf3iwQvIwq/b/NZM2sSWGRvdQIGbAvBIZrc8rWr6yGttQk1z9vqUPVg
	 eh2YEkExdGfvDHwoIqdEffMkv6WWS7/UbPlcQPleVZSQZVZ5tu7tPYNMvqbaB9VoGMV0p
	 LpKZBQkMItiDH22K9H1OBApBnbm6kwi+GCKOlEXa+LR/SJicPMu50E0prYC97ki/BEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ajOJ9nYUYfvYctXqgHmhp1hFXKW5uyyCZgGxpPkn4+I=;
	b=2gCkNnrAa+6zU6vKAQQ3lkEgxM+GMSTOJOsl40pmb5Pd0z+H4H/LaMhHYUQ0Iq3Cc1H9
	 2imbQ8GcbzW+C2dmccJEhWwlY0nLFYcOJpQYIr/uBSKrqy48pj0F+obDsUOGnXUKdBHrQ
	 qV36aIfoJuIiWjYhtPA5fErvkHSnfTGz1MDZFctUICH/EZv0zNt3o7OjZCmMNeEUKG8a/
	 p/tO9dd6iuyS5g6WutsHgo4R9JXM8wrGubN2oEwknG4auPHQKt565IGkkiOcKEmYAyc5l
	 eNHHr/TcOnUOb5TJQdZvWU401D6xkl8V7YzFKxxrQGxrfUZiyC8+ZAeZccIxJLSQHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ps5LEn4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F38606A321;
	Wed, 16 Dec 2026 16:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ps5LEn4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897881F01567;
	Wed, 16 Dec 2026 16:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440396;
	bh=ajOJ9nYUYfvYctXqgHmhp1hFXKW5uyyCZgGxpPkn4+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ps5LEn4xbMjN54y4EP8S55Yr1u7oV0XUk/B7XC1VaRrHAdZi8N82pcoWnSoq3HpXr
	 AhF5gYG4Q/HDwlE6HvSn7yZnRK8vfRqtfus7LfZRzYcfcNRLAsMFUA/ngGez/S6AXp
	 fXSm3lRhY3gbWCILM5KjsV3xAB6eiLVnYFbocumo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Westphal <fw@strlen.de>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 016/747] net: Make skb_ext_put_mctp() idempotent
Date: Wed, 16 Dec 2026 15:41:26 +0100
Message-ID: <20261216145305.974610390@linuxfoundation.org>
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
index 13f62c6881940..5a6b9e741108b 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7224,8 +7224,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7237,13 +7240,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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



