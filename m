Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910494;
	b=NZi3qkTP8n/pQZVHycs2pOrDrW3d62/ZtmzgiL1ScKvv3CWeKrUqNjwn+tPp4Lao8ogE
	 IiH4fUfZXzd0U/ELxCJF1PcLQduhp6S1EOdOZXkf6BFLuMOlq9WL6a9rQt4v4tQJdp695
	 ROAo6rxWdyXhoNahbtyCzYb1mIjBtfNI69KwFi40qMJRD12QMdFaApxiPeOOCCFRpcqYM
	 8/uYXz7J3i1032vwGlocRESwxfbPKobokpPv4Rxl7pwPVD+yhpZBxgXare+sj2Dbk+rJO
	 ZV7MGdzeBAPsHz/H+WIpuIKvkyc8qCJFrzNkHd5Mr0+WClpR17cIxdZ/PgVPmFEJH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kt5gGko9GImilMRlvMTFBI/vFP2xd1wj1MpJniljFo8=;
	b=GPYXJ8PGwgIgGqseKOearp/T6nGEWM6FikkrPdR5gRlNhmRLphrbb4IRBjZ0ENk9nhHd
	 JPs4m60tZeCcx6x3yfHC4OJu3pMhgGDdBHZi7ZlPZhP1SxFWmIYBosWIBXVS9MeVcaboR
	 Px8LVEqmsiGAmhRpsv6O2Z3IqGfAsGYu6J+vY4Mu8CCUVe0aOOU1zAXyjpFVbdMO22u1X
	 eQXXu6i0nAN6nzvZ/WGy/G14/4BOVQCUXHKBmS4iqb+/n0idGfZQsSmFxNUL288uweHhw
	 eN1F2LG5oYWfVftllykDsCf235GnAWq+0fbahN3cAU0HgS31sYyjXqFY6agqe9ZVFcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ox4aKkmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9FC606A334;
	Thu, 10 Dec 2026 13:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ox4aKkmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC7A1F00A10;
	Thu, 10 Dec 2026 13:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910494;
	bh=Kt5gGko9GImilMRlvMTFBI/vFP2xd1wj1MpJniljFo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ox4aKkmPbkTSRWPy0tXbksI3hlCE7C/LvYK7VdAjvgov4KdH59RlaR+AlDyCylPPb
	 v3fEGIIGjoM8FQjZvrNNII7rtyZs2cDCcM8wcppbXrntywvfrY6/c68uDyL1bJHZn6
	 A/yAOpucb+aQB6OKo4e5cAOldPldXfHyw2j5tD1s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 116/509] net: skbuff: limit folio refcount when splicing pages into skbs
Date: Thu, 10 Dec 2026 14:34:23 +0100
Message-ID: <20261210134026.447130231@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit 7cdb6670b716c39b1fdb7e033d2f0f2b5d602ba2 upstream.

Various networking features use MSG_SPLICE_PAGES to add pages to skbs,
whereby skb_append_pagefrags() takes a page reference for each fragment it
adds. Pages spliced from pipes were already checked when entering the
pipe, but in-kernel users like sunrpc pass pagecache pages directly. This
allows for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use try_get_page() in skb_append_pagefrags() and fail with -EFAULT.
Don't use -EMSGSIZE, as TCP would just retry with a new skb. The only
caller, skb_splice_from_iter(), handles that.

For nfsd, such a failure while sending a reply tears down the
connection. That can only happen if someone pushed the refcount of an
exported folio close to the limit, so it's not relevant in practice;
nfsd could handle that more gracefully in the future.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-3-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/skbuff.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4676,8 +4676,13 @@ int skb_append_pagefrags(struct sk_buff
 	if (skb_can_coalesce(skb, i, page, offset)) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], size);
 	} else if (i < max_frags) {
+		/*
+		 * Don't use -EMSGSIZE, as callers would just retry with a new
+		 * skb.
+		 */
+		if (!try_get_page(page))
+			return -EFAULT;
 		skb_zcopy_downgrade_managed(skb);
-		get_page(page);
 		skb_fill_page_desc_noacc(skb, i, page, offset, size);
 	} else {
 		return -EMSGSIZE;
@@ -7531,8 +7536,9 @@ static void skb_splice_csum_page(struct
  * possible, copying them to fragments if not possible (such as if they're slab
  * pages).
  *
- * Returns the amount of data spliced/copied or -EMSGSIZE if there's
- * insufficient space in the buffer to transfer anything.
+ * Returns the amount of data spliced/copied, -EMSGSIZE if there's
+ * insufficient space in the buffer to transfer anything, or -EFAULT if we
+ * could not take a page reference.
  */
 ssize_t skb_splice_from_iter(struct sk_buff *skb, struct iov_iter *iter,
 			     ssize_t maxsize)


