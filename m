Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443372;
	b=haX9NzHp1IFs+pWcSxZDldt8G/KhWiwDGJhpT/zePqbfXgKIv8xGhA1llE2kSVJrTqjL
	 C1V3joeQ5pxS6rbrAW7UtyHJjDYzJy8xCLbzBJLQHBEd4qAD+/gMUJBS9Zip6jy42VGf/
	 4we/oCutaoago3YPyGKkViWEFSvYpCgQ7GaXErr7mlW5JMO33ett0xccr0WJlVc+qEywC
	 dxYLZRB2D6dL3x9tQp0ZYx9n+tyDVteVx7URfgstTG59sWwaFztWRXKGq+1i/Phc/tUwi
	 xPX/o5mARj70Eeo+hp3CfvzHB1PrIkVc7nFCyOZFIUtUxBF3ncc9E0K7Pp2qTHJYzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oypRjUbzZ3Aa7ZLnUtUzq/4C+5ZOMZ1WoaeP/up00So=;
	b=K/IcJa+5VJP1cxvTQa9uEinu13fKaKWa/tZZW9PvwD9AAbgUuRwKXbKUDskzUgrOdK4n
	 2F3dRO86eCgBvAUs9S5uzWNqkfiVp7/DXHdO0qi3WHXz4ZcvRn+pKo6NcjgOVC9QNb+cQ
	 zAc4jRA9KMhBVDh0qGhR2urwJ3G9Si3GCKk9ESr+ItiY544dzBv62D5Lg4AkqOM7mTA2L
	 zrplrs3RQRNatyLLokztGSQUVJLoVUaCsWxXRIW4i1zvJVUJFEGHR3gW/yZGls7eXiSb9
	 xetbaeZ7NQBUaE6UQ56G6e60MWIbljYss9f8hYlC9eQL/USUJbfwgv7A5j1dzI+hYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e97qLd21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3463F606A321;
	Wed, 16 Dec 2026 17:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e97qLd21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88ED71F00936;
	Wed, 16 Dec 2026 17:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443372;
	bh=oypRjUbzZ3Aa7ZLnUtUzq/4C+5ZOMZ1WoaeP/up00So=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e97qLd21Xnffw7MuIBxYq7l6fuXbjYMqNU/bAAaI0aMsQOaJWgVPM5btJhfZSM9ir
	 NQpj0voy9G5qdY7aAyyVu4hnN+8HuRY7xXdhbmN2hjQyatpMUP7XjHN2bDQ89RBeDC
	 +f7IywmFOJRI1mr+35R6vglaTiaoWCcKLnv17S9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Michal Luczaj <mhal@rbox.co>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 360/631] net: splice: Drop unused @pipe
Date: Wed, 16 Dec 2026 15:48:56 +0100
Message-ID: <20261216145303.649162647@linuxfoundation.org>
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
index 60492c155d4bb..2eb611d39f000 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2925,10 +2925,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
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
@@ -2956,8 +2954,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -2976,8 +2973,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -2995,8 +2991,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -3008,7 +3004,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -3019,7 +3015,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0



