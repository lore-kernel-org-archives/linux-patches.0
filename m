Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911309;
	b=HLfg7VMWoOcD9SezzZDKXeG1n/v3FYI/2WqcE1ymyTGYzWrumfnWnsQX7gls2RO0yd5E
	 JPzO07u6J7+iSyHvaF7kdH2oOmiEWhpI2Y9B+trXKhfk9Y1Ri1FTdiMAEOCrJMsR9dF8/
	 qbnTKi6c780Gy6guukUVeayxo5iasNYLLBtTUIF7uvQT32Bfm/QzN4uLlH7i7ucon3yqP
	 7XbHsKTbsBeYtxUuQZJ2mPtmnnYEfSSEKci5JDAL7RKPXuqK1FqZt5Sv7aD4fWd/aURvx
	 tE5t6PlqQBvypVZTs0UpyELxfZ8DkHsMI6baa9Bt3uhgS95WZ7IMvcSrWYln8IdX+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ci270ySts1Y8+P8poOfWaDRNma9c/fqZivULFQrdj1s=;
	b=5tMtexNA0Z7DlpLOfmFHNRuy0tpBAvq69ICCDOQMVmmGnwF7dh9Ss2b3m4KTsv55RcVd
	 lROrPTbEgDE2gUyPikpOLZbOlHPWRpMoE4maMqWnsjZaiDiUu9MkBbxFJK1up7CaMhqwg
	 befG9r/SKYzNZqbQfU4H3rK+R1WPwPQ6VimaFZXK7juOws3DR66ZeEscfC2esjJR3Y5Pg
	 8Demt4rUpg+8D8WqoCUydvk7v1nJdMRa19+l7+QuKmNFKtTKpZnrKE71H+2W1BXjxl8By
	 qx1A0ZbVfLcQX5zJ8/bsGtMEDRbYuOni58y6owvgJbYZfqfU3NgcFsr7otmC/Rmn9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zihbiRBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB108606A32F;
	Thu, 10 Dec 2026 14:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zihbiRBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476B51F00A06;
	Thu, 10 Dec 2026 14:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911308;
	bh=ci270ySts1Y8+P8poOfWaDRNma9c/fqZivULFQrdj1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zihbiRBSokDfRzPuMXjPo201loAo/PAb87dWkWWXEdkMZBJbHaQlAgUo7KTFHb6BG
	 jxJExu0RMlmobeW4i3MEUSnc/mpvfIvADDpLsHpoWbuBq82IKZl0qvN5dkn6GknrOR
	 FNzCbYZtrx2HdeMK2WmFNmIsrZxYbd25KLSHDonE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 421/509] net: skbuff: limit folio refcount when copying skb frag references
Date: Thu, 10 Dec 2026 14:39:28 +0100
Message-ID: <20261210134034.539147233@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit ee5c8fcd02634e5a694f7fdcd352a0b0eb90de6a ]

Various networking features copy frag references of an skb, for example
when unsharing a cloned skb (AF_PACKET trimming a clone), when copying an
skb (nft dup) or when building NFQUEUE messages. This is an effective
way for multiplying folio references held by an skb, allowing for
exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's introduce skb_frag_try_ref() and skb_frags_try_ref(), which use
try_get_page(), and use them in pskb_expand_head(), __pskb_copy_fclone(),
skb_zerocopy() and pskb_carve_inside_*(). All of these can already fail,
and their callers handle that.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-1-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Replaced missing upstream helpers with try_get_page() for page-backed fragments and __get_netmem() for device-memory fragments. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/skbuff_ref.h |   49 +++++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c          |   35 +++++++++++++++++++++-----------
 2 files changed, 72 insertions(+), 12 deletions(-)

--- a/include/linux/skbuff_ref.h
+++ b/include/linux/skbuff_ref.h
@@ -32,6 +32,29 @@ static __always_inline void skb_frag_ref
 	__skb_frag_ref(&skb_shinfo(skb)->frags[f]);
 }
 
+/**
+ * skb_frag_try_ref - try to acquire a reference on a paged fragment of an skb
+ * @skb: the buffer
+ * @f: the fragment offset
+ *
+ * Like skb_frag_ref(), but acquires page references using
+ * try_get_page(), refusing additional references to a page whose refcount is
+ * at its limit.
+ *
+ * Return: True if a reference was acquired, otherwise false.
+ */
+static __always_inline __must_check bool skb_frag_try_ref(struct sk_buff *skb,
+							  int f)
+{
+	netmem_ref netmem = skb_frag_netmem(&skb_shinfo(skb)->frags[f]);
+
+	if (netmem_is_net_iov(netmem)) {
+		__get_netmem(netmem);
+		return true;
+	}
+	return try_get_page(netmem_to_page(netmem));
+}
+
 bool napi_pp_put_page(netmem_ref netmem);
 
 static __always_inline void skb_page_unref(netmem_ref netmem, bool recycle)
@@ -71,4 +94,30 @@ static __always_inline void skb_frag_unr
 		__skb_frag_unref(&shinfo->frags[f], skb->pp_recycle);
 }
 
+/**
+ * skb_frags_try_ref - try to acquire references on all paged fragments
+ * @skb: the buffer
+ *
+ * Try to acquire a reference on each paged fragment of @skb using
+ * skb_frag_try_ref(). On failure, acquired references are dropped.
+ *
+ * Must not be used on skbs with managed frag references.
+ *
+ * Return: True if all references were acquired, otherwise false.
+ */
+static inline __must_check bool skb_frags_try_ref(struct sk_buff *skb)
+{
+	int i;
+
+	DEBUG_NET_WARN_ON_ONCE(skb_zcopy_managed(skb));
+	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
+		if (unlikely(!skb_frag_try_ref(skb, i))) {
+			while (i--)
+				__skb_frag_unref(&skb_shinfo(skb)->frags[i], false);
+			return false;
+		}
+	}
+	return true;
+}
+
 #endif	/* _LINUX_SKBUFF_REF_H */
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2269,7 +2269,13 @@ struct sk_buff *__pskb_copy_fclone(struc
 		}
 		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 			skb_shinfo(n)->frags[i] = skb_shinfo(skb)->frags[i];
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(n, i)) {
+				/* Drop the references acquired so far. */
+				skb_shinfo(n)->nr_frags = i;
+				kfree_skb(n);
+				n = NULL;
+				goto out;
+			}
 		}
 		skb_shinfo(n)->nr_frags = i;
 		skb_shinfo(n)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
@@ -2313,7 +2319,6 @@ int pskb_expand_head(struct sk_buff *skb
 	unsigned int size = osize + nhead + ntail;
 	long off;
 	u8 *data;
-	int i;
 
 	BUG_ON(nhead < 0);
 
@@ -2344,12 +2349,10 @@ int pskb_expand_head(struct sk_buff *skb
 	 * be since all we did is relocate the values
 	 */
 	if (skb_cloned(skb)) {
-		if (skb_orphan_frags(skb, gfp_mask))
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb))
 			goto nofrags;
 		if (skb_zcopy(skb))
 			net_zcopy_get(skb_uarg(skb));
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
@@ -3896,7 +3899,8 @@ EXPORT_SYMBOL_GPL(skb_zerocopy_headlen);
  *
  *	Return value:
  *	0: everything is OK
- *	-ENOMEM: couldn't orphan frags of @from due to lack of memory
+ *	-ENOMEM: couldn't orphan frags of @from due to lack of memory, or
+ *	couldn't take additional references to the frags of @from
  *	-EFAULT: skb_copy_bits() found some problem with skb geometry, or readable head
  *      payload would be mixed with unreadable frags.
  */
@@ -3957,7 +3961,11 @@ skb_zerocopy(struct sk_buff *to, struct
 					len);
 		skb_frag_size_set(&skb_shinfo(to)->frags[j], size);
 		len -= size;
-		skb_frag_ref(to, j);
+		if (!skb_frag_try_ref(to, j)) {
+			/* The caller frees @to, dropping the acquired refs. */
+			skb_shinfo(to)->nr_frags = j;
+			return -ENOMEM;
+		}
 		j++;
 	}
 	skb_shinfo(to)->nr_frags = j;
@@ -6960,7 +6968,6 @@ static void skb_carve_reset_headers(stru
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
 {
-	int i;
 	unsigned int size = skb_end_offset(skb);
 	int new_hlen = headlen - off;
 	u8 *data;
@@ -6988,14 +6995,12 @@ static int pskb_carve_inside_header(stru
 			frags[skb_shinfo(skb)->nr_frags]));
 	if (skb_cloned(skb)) {
 		/* drop the old head gracefully */
-		if (skb_orphan_frags(skb, gfp_mask)) {
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb)) {
 			skb_kfree_head(data);
 			return -ENOMEM;
 		}
 		if (skb_zcopy(skb))
 			net_zcopy_get(skb_uarg(skb));
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
 		skb_release_data(skb, SKB_CONSUMED);
@@ -7125,7 +7130,13 @@ static int pskb_carve_inside_nonlinear(s
 				skb_frag_off_add(&shinfo->frags[0], off - pos);
 				skb_frag_size_sub(&shinfo->frags[0], off - pos);
 			}
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* We referenced frags i - k ... i - 1 so far. */
+				while (k--)
+					__skb_frag_unref(&shinfo->frags[k], false);
+				skb_kfree_head(data);
+				return -ENOMEM;
+			}
 			k++;
 		}
 		pos += fsize;


