Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445109;
	b=mIRLoTgYN/UlH5d/fH9i9JZUemow83WzhyfLCDTYNVV7gT5wYLWse/4+yjgjo+o015MH
	 x38Drl48wgxhL8eVVGDIdCXT9Hao5+VvDj3btG56aCAHPpULkE974NTF5ggSjBXIr3IRA
	 8/MeyUasfrQyafXpLqWPUxizUeJXHAjPD/9i4+Nho1urbtAU9xORwUUqLKpqepy4LHkTD
	 +OeVy5XQKGN3MUW4S2RxLheJblMFAHaQS/hWkx0w1rcds3NO4T4fQNgYYneeOYHLHE8qi
	 oFXERpFbgfHtwlBPiN3hiFSrx3YAwf6Zx6x220PMsU8K36Xk4fPlFH+JIMRLRl/I12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E9LOwG1AnbQzHfqRgWvA1sdAf+WyeQPlMtQIy55r4c0=;
	b=Mt4SW6B0b/oKp3SxE0KoJAkVE+s87TTU4PFVYycrmW6ey42Ffh6+XFLplutVvj5Wjbna
	 xQx0r+RuXXeiuRO6tPQCOcQ46UAnGNQv4vIPeUYEEbGsltEbdkQvUhmoMaNUqqgkGufeN
	 FFxQFPfvDSV0kcSjQzBHGH/uJ5/TDdeICjzOqT+Gf8XJIjQvF0zL3cKhpMtEt66jJYv8K
	 FIKL0BEfcq9blfX2UcuNUqr3cQzrcd6dNW5mf+L2bVTwAxwF/q7uoTnha6jpDs/sutk72
	 8QzMXyDEI5ISMxhqGRijRuzIpYQRwkDDg8aKWmtMS0q1u8l2qlT6UVZwgIz1OKj8OvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=joK7GnPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9492606A31D;
	Wed, 16 Dec 2026 18:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=joK7GnPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126DB1F00936;
	Wed, 16 Dec 2026 18:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445109;
	bh=E9LOwG1AnbQzHfqRgWvA1sdAf+WyeQPlMtQIy55r4c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=joK7GnPfL+X4YutvL3PQJ3OlqCsG8B+qR1vZI5zuQY5aL7JPH9F48pa/5HLZ/XutF
	 NAHopdH3azHG7dOih+pY9gfa4bYhoDSjfl9ANqhJsYoDMfh6qUEVaK86fJ+PWcG6gp
	 gvkls9DejRJZt9MP7XzZiCOBar4iT4doCvD4Yks4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Michal Luczaj <mhal@rbox.co>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 342/540] net: splice: Drop unused @pipe
Date: Wed, 16 Dec 2026 15:49:59 +0100
Message-ID: <20261216145255.781434175@linuxfoundation.org>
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
index f7b2611f0dbf2..7653dbf746f40 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2658,10 +2658,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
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
@@ -2689,8 +2687,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -2709,8 +2706,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -2728,8 +2724,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -2741,7 +2737,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -2752,7 +2748,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0



