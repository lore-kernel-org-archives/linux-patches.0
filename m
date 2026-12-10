Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911869;
	b=Btt+YW0O1DP1EjsKNJcbGELTiSCZAHN+zL5+pspS0E1PLK9CEtUFt/5+BFFcunYbUcoz
	 nO+cuMoMdGD2nJMAtQEPRHKsrtQvEWJb+/YGBILARPiS9ULya0W9/ZVdNtMtDmioZifEX
	 glkVUtA0kW+GLgJBiJ+Q0oUZGdnaIuCbxwkxMcffCEVag12CTuijc0RFZGeevmpEFPTKG
	 TuB0aAsvZlwinxxxEBuTJSfJ7d4mIfxa3SS1TNS1sNHtXRCiH96TOe2lS0sKmlugxO2BC
	 1+/S4tbKojhhKSj0bZGh3vdjFUQvoRFvN/w/NvRQW+JsIIW4CgYjh4Evo3WNPzH7GJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nStMKRTB/kIYk6YlBOmlrYB/LRFtZEH2YpK4bTvzTKg=;
	b=Qg9uy14HKJmPRHHLNKKN2ofFAn4jR7akv7Hxnv9Bun8Yx06DRxInxT56HlVAAOEaIs4L
	 jMkEzNRz9HVljOqVGExcXA54WcJAriRZG5C0bOF6Ul19BZVNa0Or6SbeKzEDMABqKJIdt
	 4xGmn797/NYwKsQx2UGB4l8b0KT2n+seevc1cX7UaownVKO0buk6gZGUg5CJvuBFQo5Qd
	 gVAeMY5mw4TMZn+6n8xd4pcGjiZQhZG8+qE2XRVIN2BYPglodrafcztoQqADPWqg+D94/
	 0+ei+0g9SI2LvTayTvM8mtUDTuhp+546D5ZAj9r1ZwZ/Br3GGznhDRllJ+GYx3it6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwDsvcnv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65650606A325;
	Thu, 10 Dec 2026 14:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwDsvcnv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73461F00936;
	Thu, 10 Dec 2026 14:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911869;
	bh=nStMKRTB/kIYk6YlBOmlrYB/LRFtZEH2YpK4bTvzTKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kwDsvcnvN6vrhE2gGHxwTrH6chwR09Vuhn9slIIVkrIJOuFV5RCd3ahyucZSsLOKU
	 3qf16m3U7FhGCw+y4Uz9VfsWm9B/GR3+v4D3ls0XTusP95uLDkELENvD5dSVr3Q2Us
	 XakuIUhyya1OIdB8AafUuvsc9bvGdI5BwN6zK+Xw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 113/588] net: skbuff: limit folio refcount when splicing pages into skbs
Date: Thu, 10 Dec 2026 14:33:05 +0100
Message-ID: <20261210134034.968905744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -4614,8 +4614,13 @@ int skb_append_pagefrags(struct sk_buff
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
@@ -7419,8 +7424,9 @@ static void skb_splice_csum_page(struct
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


