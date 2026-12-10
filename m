Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914144;
	b=yut10Sl5yY47sn4emWQQJ11S9LeKYqIW9NUMxMehbzbUDZYwJ9bvxPXBMBu/CBw11MhV
	 U4LoLfd/tgfNT27x9/jjR2rqYQIVHhFeeqOXhYDwp2TPUprLNmETLwfrnSVG+yh7pZULq
	 +O4oE+RPmG0aPqigdDFDotzIWSruVy/upEI2rIzR7NuPmWONyp73EBJRyEtRlKjNsi8Kt
	 0P75hvdRp2NeIXsl07eBUCOAlfXGUKbYL9XgT1mkyg9V5x+ZfAkW2Us6s6gu0y4KHmHh6
	 p1mHj24oOioiPjJyYSpcJsgLsKMjzS+NlGNDdsJScU3q46zqaOdGpLJHSei//p/inxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0EToyKomUZNwfea2VLWuRpAJ1RWTOJ4tlqqm6m/Rg0=;
	b=MxM0RPzINqdvnraAjDFdT9FYw6Sb75HYAK11rmnR5nJWJZN8JC/M08xGh+NND6UVq8TV
	 0NGqe33+NWe1tf3/k6r3UDEQj11FyWKtZXNOcGHl8qHT1e6ZZpcwUAEgRc2ni8cXXQRkt
	 OfJjIQ5n0/LSd8lwiGuCTT1vIfMHkFj9FCjiajegeSccXCPvcrpwTrkkGK7Mg3YrS1UrD
	 F6xUmrvr+00eY5VyzNJUtGl2auCZI/BhHSm+DH+GMJsUVdgCBO7AgSjFGCwoyQm7kBC0e
	 /9E/8QkFMs38LLoKPrvI8ww4AbnNvMX9IVot2sYDXvGVodNkMLGYfzvHxA3KTx0y9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FImjWRKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF992606A31A;
	Thu, 10 Dec 2026 14:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FImjWRKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BD71F0092B;
	Thu, 10 Dec 2026 14:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914143;
	bh=U0EToyKomUZNwfea2VLWuRpAJ1RWTOJ4tlqqm6m/Rg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FImjWRKQVkBwgveZ0MsD1XEvJTA8E8qnyRdeXN2jBAE2SQMWDHzTEXpicGqToib/q
	 aa6u+KA7TSxZs0+rMP5ZbVtg+k92RPeBAqtlmdKWRCuufd2Oj6WftU1CyBQZHNo30f
	 A5Uh3nVJL0gznRszLMDYs2QbX4w9mGJLXe2Jv7QA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 163/592] net: skbuff: limit folio refcount when splicing pages into skbs
Date: Thu, 10 Dec 2026 14:33:54 +0100
Message-ID: <20261210134036.611139083@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -4594,8 +4594,13 @@ int skb_append_pagefrags(struct sk_buff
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
@@ -7336,8 +7341,9 @@ static void skb_splice_csum_page(struct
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
 			     ssize_t maxsize, gfp_t gfp)


