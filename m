Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915743;
	b=kD7oP0Bggsf4ojfD3Iba7n88qXJCG8EZuGDVrTL7eH1aBQtLygS+ZcC5Awy0BzS3hMy2
	 CalDWst0tPdOXYj1lRr/I/PpRb9q8t0UlEXizjnFlK7J1xI041XmAEHEk2VmrqQ40GPih
	 v2IPgROVPZl1XJMs/ezaMkDLAxJ38SbEU73Ri8kOXxmQSobwHzK7BOvP6MhRliaLPUg/i
	 9HyqAhCGmcc9O7jCql6tFOfYdXdV5aSNgjKxTAdLP3ynFZ7Zbl3Y6RIZcMSZEzT1YDk+C
	 /nxPiZbZ3jSGcnt9Y1JIoRc/ODWoZGpD02fzfnvELVgRUxHQc7OVJm6eEmb5u1XMYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evJYVhR5DZViEa1kz0/SEaI/DjeUKhwEA+75JdiiTjg=;
	b=f+bkSpDQ+ssKt36XBF8n43m/ooX7rfrVw4yf9R8fvthifCaNMWC6yZTHD4A6fSW2CKuf
	 7HIuox6e7/RCIeyReM4ZHUdpEd/uBdppAh+7Nr6lfg3/rQEn1SXrzLlUKIybsXdj96bel
	 WvBBp8okeOxaHBsSy+I0Y728CtLZmWb7HYUH3na9QL0i9YzRRmcGkSb8aiKD/iuYWJVLq
	 j0FlbNv/Aq0Qp8BXoxXzV+LT51Lhn7S5u30BFCA4kRGpIJFKkOzsoDIsY2gZD1Ens5ojq
	 OO3M6lX0kyUKhf0IhpMtQ8XMAD2UXeK/yiYPKL4QhenI6KLjSs1ZOnHBwSwn5fgavjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIK7qKDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A349A606A31A;
	Thu, 10 Dec 2026 15:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIK7qKDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01FF71F00A06;
	Thu, 10 Dec 2026 15:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915743;
	bh=evJYVhR5DZViEa1kz0/SEaI/DjeUKhwEA+75JdiiTjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIK7qKDwMcySfIhPaqFs5/CUj+O7cG4TfY5ZUScou6nKjNrlO3baHueWkpBKflx2Q
	 60Mj6TVLthqLQPMZNiYLxJSigZYSadxvGhrLtPeD07G7nOlJaz1NNhzfIbqjbDDafo
	 hBkFGZaPsZhmTxygoomFLgsfN7WuPjGM8GcRR9ro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 138/502] net: skbuff: limit folio refcount when splicing pages into skbs
Date: Thu, 10 Dec 2026 14:34:46 +0100
Message-ID: <20261210134026.866190343@linuxfoundation.org>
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
@@ -4308,8 +4308,13 @@ int skb_append_pagefrags(struct sk_buff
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
@@ -6982,8 +6987,9 @@ static void skb_splice_csum_page(struct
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


