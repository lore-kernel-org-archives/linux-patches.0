Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440293;
	b=2zdQQfuXcYRlKWmiDTj6uzySxiXedPpCoq/SZNOKXzmMdn1a6s4oGZgfJRh+j6pRDhXJ
	 QgChLtEPx7WcS6cPQbwDQwAzntY24qOYLlKovQcOXYLaL8L8F0t8GgpZi//iu4tTZ9BgA
	 e/BYKRqNrOrBtuVM/uvcGOzxpPezq28DONuVkNnNfin0s6MDuWqoO+Obx4/nmyBZXFel5
	 UuBeeqYAhyGCNILzYJGOWiKXivkvO6tXDK6hD1tU7t/tvFyc2LxT9EqtKij8PxInNGFn6
	 fFcBOy3vZdbsYWP9t6zAVbLJBFotqobjmYgcecjOni9WPc4SHk/q6ZZdfwtF+wmfQMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnTU4OFlGe8wdh7cQQ1qdHGB3wzC+RWQH982asDkGL8=;
	b=2h0Vntug9kMxyjAvVlkwgx1ykwGQvSMvOvg7SnQBiaOTLP0CxlBupAB5GCtDsJFZA8RS
	 XBahikCYk1A3caEVT33hhnLto6hWF4Hu/GBU0UQ72eARiekLiOM9V74cMV1ebdwHBnI/7
	 GgI5XeE37rL5/CsDOg4JKK65EZwug1d8KZKn9diiV37UUm1i/9osVdkmE/S+5LkEzz1TR
	 zJ7V4dlZnQ6cftkVvVudE3m7ZEaMF3PCTWtqXee5gAIo15fjXT7vazXO44Z/IHLeOBgOE
	 GrOTxM3xAV5pMtmhFtR4fXzF53+J/e8KLfmUty1AoIGydLj5pJc4Bpx59HTge0ICtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r7f6PKBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAAF606A31D;
	Wed, 16 Dec 2026 16:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r7f6PKBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF731F00936;
	Wed, 16 Dec 2026 16:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440293;
	bh=HnTU4OFlGe8wdh7cQQ1qdHGB3wzC+RWQH982asDkGL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r7f6PKBbQkZLvFCJD7fRY/SGWLYrwcxTMhRO0URYPGDYZ8onxnjk+5p5qDpH1y9XK
	 rUQve6IA9n+K4kMejq0/a9njdawdUanlcsmpNLBO+qlQrmXTQtlFL8+PmWkF39Jyg3
	 sjpjXmIEdXfHZN3B8qvHmr2mFBjbis6T3gsqa4yY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Michal Luczaj <mhal@rbox.co>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 010/747] net: splice: Drop unused @pipe
Date: Wed, 16 Dec 2026 15:41:20 +0100
Message-ID: <20261216145305.796307291@linuxfoundation.org>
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

From: Michal Luczaj <mhal@rbox.co>

[ Upstream commit 1024f1207161bd1c9e3460d4ca94ab8f4f48519a ]

Since commit 41c73a0d44c9 ("net: speedup skb_splice_bits()"),
__splice_segment() and spd_fill_page() do not use the @pipe argument. Drop
it.

While adapting the callers, move one line to enforce reverse xmas tree
order.

No functional change intended.

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Michal Luczaj <mhal@rbox.co>
Link: https://patch.msgid.link/20250702-splice-drop-unused-v3-1-55f68b60d2b7@rbox.co
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ee511454c59b ("net: skbuff: limit folio refcount when splicing from sockets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8458711360b77..54ce8392328be 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3128,10 +3128,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
 /*
  * Fill page/offset/length into spd, if it can hold more pages.
  */
-static bool spd_fill_page(struct splice_pipe_desc *spd,
-			  struct pipe_inode_info *pipe, struct page *page,
-			  unsigned int *len, unsigned int offset,
-			  bool linear,
+static bool spd_fill_page(struct splice_pipe_desc *spd, struct page *page,
+			  unsigned int *len, unsigned int offset, bool linear,
 			  struct sock *sk)
 {
 	if (unlikely(spd->nr_pages == MAX_SKB_FRAGS))
@@ -3159,8 +3157,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -3179,8 +3176,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -3198,8 +3194,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -3211,7 +3207,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -3228,7 +3224,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0



