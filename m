Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868511;
	b=IWNBVsdX492M51j0tl6Rs2/JCBVqEE/5WvWo3t3Cq9FLAsG/V6BAyCtLJfBtwucqJJr5
	 dY+mlD/a9KKQZBC0PfdBRxZ+pYj+yQZdQXLprsm0IAOsymYP20owc/NR4KqPypUw1hSew
	 7JNEbXXZiS16hithVyA19ETrG1k+ZcmPlhE6+n/jpdhtDEE7omxmCTyGIQnN+aRfmfplW
	 2CA7PwUD9jRzOULM79cvlMdUokkP2pdLKyUmiche51iiZ8oC7MBcMBTHu/GMdBq73EkTS
	 NBYJakD1tASKfA+6/IcmlLSocYFvzQNq7zyfe52xYm+VgRbHZzpMG22KDjPTzqjqWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ANZzt8BjT+s3SigQn8Sbwb6LaV53e01/GYXrHYP//oI=;
	b=O8f6zO32wtSAcNVCw37PVDcaMOr4KMvxztHfulJHdf665zKel3YiJ/42QMzzOp0c7xI0
	 jVRqcZzwQUj/Zeqw/KdIaN0rMQzoDeS43ytvKAlGSaaHjv41tcn/BeLcOf/zQZWhNZehs
	 76gVaNwOaGHSz8X8tRoaO2FtxYuNEanla2vn3gpxVMitFjFO90f9AL3xkaOXO6hh8hS6Q
	 FdVTYOt3pufpHBuGIi416QZt25aWo+EHvhRdwvw6jc0FmCghsy1nS2KzT/3IDxPRdd2Rv
	 yW1aRPYLNOAKgh4FallCc94F2e1Y7SlXbeadCViIjH3lP5SxtdwfypuHcOso6a5bcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yBmDFMM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABE1606A31A;
	Mon, 21 Dec 2026 15:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yBmDFMM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C5D1F000D9;
	Mon, 21 Dec 2026 15:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868511;
	bh=ANZzt8BjT+s3SigQn8Sbwb6LaV53e01/GYXrHYP//oI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yBmDFMM3r9BKtziDZakJ6/l2ayivofO7jHctCXOfEVvLmZ1sdiK16HlTQRdjuI1ca
	 TJi131oLATVlQWbOXCWXkro67xTM5LuuzFAI0BzrW79wa6XBxo2R/6fvBK5nBVHaOd
	 phI/fh8J7zft4WvPJRzFUZTmtCtXzy8cY13nLA5g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Bjoern Doebel <doebel@amazon.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 003/359] net: skbuff: limit folio refcount when rearranging skb frags
Date: Mon, 21 Dec 2026 16:48:23 +0100
Message-ID: <20261221155106.079214300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

commit c4c0e59c6b75b620af0bbfd09417c4b314cf658f upstream.

Various networking features take additional references to frag pages
that are still referenced elsewhere when rearranging skb frags, for
example software GSO segmentation, TCP receive coalescing of clones, SACK
shifting and MTU probing. This is an effective way for multiplying folio
references held by an skb, allowing for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use skb_frag_try_ref() and skb_frags_try_ref() in skb_segment(),
skb_try_coalesce(), skb_shift() and tcp_clone_payload(). All of these can
already fail, and their callers handle that.

skb_split() can still add one reference when splitting a frag. But each
split also allocates a new skb that is charged to the socket, reaching
the refcount limit that way would require a lot of socket memory, and the
references go away once the data was acked, so it's not that relevant in
practice. Making skb_split() fail is more involved, so let's leave it alone
for now.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-2-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Backport to 7.3: adjusted to this older code base. In skb_shift(), the
  reference is taken before the frag is copied to the target (upstream
  takes it after), so the check sits before the copy. In skb_try_coalesce(),
  frags backed by page_pool are still reference-counted through a separate
  helper here, so the new limit check only covers regular pages and the
  page_pool path is left as is — the same approach the already-queued
  patches of this series take. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c     | 42 ++++++++++++++++++++++++++++++------------
 net/ipv4/tcp_output.c |  8 +++++---
 2 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index cd3e24a05d8b3..af1e5697f952a 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4321,7 +4321,8 @@ static int skb_prepare_for_shift(struct sk_buff *skb)
  * the length of the skb, from skb to tgt. Returns number bytes shifted.
  * It's up to caller to free skb if everything was shifted.
  *
- * If @tgt runs out of frags, the whole operation is aborted.
+ * If @tgt runs out of frags, or we cannot take an additional frag reference,
+ * the whole operation is aborted.
  *
  * Skb cannot include anything else but paged data while tgt is allowed
  * to have non-paged data as well.
@@ -4400,7 +4401,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 			to++;
 
 		} else {
-			__skb_frag_ref(fragfrom);
+			/* Nothing has been committed yet. */
+			if (!skb_frag_try_ref(skb, from))
+				return 0;
 			skb_frag_page_copy(fragto, fragfrom);
 			skb_frag_off_copy(fragto, fragfrom);
 			skb_frag_size_set(fragto, todo);
@@ -5109,7 +5112,10 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			}
 
 			*nskb_frag = (i < 0) ? skb_head_frag_to_page_desc(frag_skb) : *frag;
-			__skb_frag_ref(nskb_frag);
+			if (!skb_frag_try_ref(nskb, skb_shinfo(nskb)->nr_frags)) {
+				err = -ENOMEM;
+				goto err;
+			}
 			size = skb_frag_size(nskb_frag);
 
 			if (pos < offset) {
@@ -6248,6 +6254,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 {
 	struct skb_shared_info *to_shinfo, *from_shinfo;
 	int i, delta, len = from->len;
+	bool cloned;
 
 	*fragstolen = false;
 
@@ -6309,6 +6316,25 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 
 	WARN_ON_ONCE(delta < len);
 
+	/*
+	 * A clone keeps referencing its frags, so we need our own references.
+	 * Nothing was added to @to yet: we only steal the head of @from above
+	 * if it is not locked, and the head of a clone is always locked.
+	 */
+	cloned = skb_cloned(from);
+	if (cloned) {
+		if (skb_pp_frag_ref(from)) {
+			for (i = 0; i < from_shinfo->nr_frags; i++) {
+				if (!skb_frag_try_ref(from, i)) {
+					/* Drop the references acquired so far. */
+					while (i--)
+						skb_frag_unref(from, i);
+					return false;
+				}
+			}
+		}
+	}
+
 	memcpy(to_shinfo->frags + to_shinfo->nr_frags,
 	       from_shinfo->frags,
 	       from_shinfo->nr_frags * sizeof(skb_frag_t));
@@ -6316,17 +6342,9 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	if (from_shinfo->nr_frags)
 		to_shinfo->flags |= from_shinfo->flags & SKBFL_SHARED_FRAG;
 
-	if (!skb_cloned(from))
+	if (!cloned)
 		from_shinfo->nr_frags = 0;
 
-	/* if the skb is not cloned this does nothing
-	 * since we set nr_frags to 0.
-	 */
-	if (skb_pp_frag_ref(from)) {
-		for (i = 0; i < from_shinfo->nr_frags; i++)
-			__skb_frag_ref(&from_shinfo->frags[i]);
-	}
-
 	to->truesize += delta;
 	to->len += len;
 	to->data_len += len;
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index fffae85f8b388..1b2d09d8d7b22 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2646,10 +2646,12 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 	}
 commit:
 	WARN_ON_ONCE(len != probe_size);
-	for (i = 0; i < nr_frags; i++)
-		skb_frag_ref(to, i);
-
 	skb_shinfo(to)->nr_frags = nr_frags;
+	if (!skb_frags_try_ref(to)) {
+		skb_shinfo(to)->nr_frags = 0;
+		return -ENOMEM;
+	}
+
 	to->truesize += probe_size;
 	to->len += probe_size;
 	to->data_len += probe_size;
-- 
2.53.0



