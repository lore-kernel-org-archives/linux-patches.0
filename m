Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916213;
	b=y7LVysOLZTp57fw1hw7qnD+K1XsMXD2qepQcWyCJDirI2ss5mHkR/h9FL+aVc8hMwgKA
	 oP92oCopmrxtXP+95j7mIr59tEW0erOSldEZv5PvQULfr3qv1JSopRJLLOzUoKYQ7GTSq
	 oVr/VFHM0zIHYhcRKuAoJAp4LadBydKhOUHAAFTe3zVsf+ULAaJ8G5QJdDp0UTXcUnlY2
	 pMORTSQGlfl/b7gT33bD9WGzIVTp6fAP2kroRMzbvT/0ckVWUqWeah6OBY7UIrmrk69id
	 6BbpTAS47/2prlwHk44FAtDQv8bmrS5L15bs+0DrVFwNiwYH/oTSEbCMMh5W/G5eqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v12DvJfgtPpN/B5rg+vp5kyxR/To+HhUbJ6+4zg1IfY=;
	b=ER/OXdNkfIwQpLrItB4O/QH42qa00mcY+u4Oh9WmA/wIk+GmIeEWe80IHEbdvbdlN4z6
	 tzK7ybQFroXw3Z7Qkue297aKT9eUVpCkH/grAp4bCY/Os+lNlcxeRcC7tJLk53UCECMqw
	 48UZ5CdZ0BwfXLo3CjjQfCrPIBZ0nP4QwgXqR/pQXhPDXnRJAsboyRjUHq/EYXAT6w66p
	 AM0Hvz6AUA00YufZCPZq0dPLoDOXpuoFWwJ4EPXaKGi35roW44Z1BZRp5UtVOj3k4bXLW
	 Wm7LrrnDyVknzbvZs9DG4ws7xiFco3uXHMA6f0RsYsYqTmk54bSP/sEX+xsJg/B/45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aa0lBdRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC33606A325;
	Thu, 10 Dec 2026 15:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aa0lBdRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D462A1F0092B;
	Thu, 10 Dec 2026 15:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916213;
	bh=v12DvJfgtPpN/B5rg+vp5kyxR/To+HhUbJ6+4zg1IfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aa0lBdRqecKfaGvqsr2/movAAQMJ173erZpIG4h6UYKF2lvE5gP1LmihWJeHw2PZU
	 rjInLyc0X3Wt/kseExZFonEnZAdn4lKOIlNGm4UZIl5SeSwVKpgVdekqfP+3ERxHxG
	 PUlHIhC+pbC+lDzDlKRrlBUmToZMQA0yLgx3I6hI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 298/502] net: skbuff: preserve fclone lifetime when freeing stolen heads
Date: Thu, 10 Dec 2026 14:37:26 +0100
Message-ID: <20261210134031.081087348@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 86706ffa990ecd46a4326f8eecbccbbd60a6cb8d ]

skb_morph() can give an skb from skbuff_fclone_cache a page-fragment
head without changing its fclone tag. IPv4 reassembly can produce such
an skb, which can subsequently reach the GRO stolen-head path.

napi_skb_free_stolen_head() puts the shell into the ordinary NAPI skb
cache without dropping its fclone_ref. If the embedded companion is
still live, KASAN poisons it along with the original, and later cache
reuse or eviction can overwrite or free the allocation underneath it.
A mirrored batman-adv DAT packet retained in a plug qdisc reproduces a
KASAN use-after-free in plug_dequeue().

Use kfree_skbmem() for fclones in napi_skb_free_stolen_head(), retaining
NAPI caching for ordinary skb heads. Also use kfree_skbmem() in
kfree_skb_partial(), whose stolen-head branch has the same assumption
about the allocation cache. This releases the shell according to its
allocation kind and preserves any live companion without freeing the
data that has been transferred to the receiving skb.

Fixes: f450d539c05a ("skbuff: introduce {,__}napi_build_skb() which reuses NAPI cache heads")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Link: https://patch.msgid.link/20261030042329.74461-1-kylebot@openai.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adjusted the kfree_skb_partial() hunk to match the older skbuff_cache name in place of net_hotdata.skbuff_cache. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index c732edf871bc6..31e58c67587e1 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1337,6 +1337,10 @@ void napi_skb_free_stolen_head(struct sk_buff *skb)
 		skb_orphan(skb);
 		skb->slow_gro = 0;
 	}
+	if (skb->fclone != SKB_FCLONE_UNAVAILABLE) {
+		kfree_skbmem(skb);
+		return;
+	}
 	napi_skb_cache_put(skb);
 }
 
@@ -5784,7 +5788,7 @@ void kfree_skb_partial(struct sk_buff *skb, bool head_stolen)
 {
 	if (head_stolen) {
 		skb_release_head_state(skb);
-		kmem_cache_free(skbuff_cache, skb);
+		kfree_skbmem(skb);
 	} else {
 		__kfree_skb(skb);
 	}
-- 
2.53.0



