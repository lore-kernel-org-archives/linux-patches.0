Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075120;
	b=Yr4Lh+gmJvpx1dkwCgQssUIuJli3tx9TygHJrKwrmzyvlz4B80zODcanoSBuvV5kB7ko
	 uLIgMel9KWYij4Qm8NN+u+IytuxSuY2LJaik0ldCBYy6qiHxJHPzfxWHcb8QGg6zLiLhI
	 12eop4RBhWG1TkEV17oRQo8H559U0vvMJ6SqWl1BvJZZ5yVuZuqKM1Dhy7mC9r65xl59Z
	 f+fDnKAKiYhpFWj96CldoWiLeGNoi8G96a6LVJB58Em1NDvLGsYY0qeu01xPvGVFb2Ow0
	 LVwLAwJsrLvK9xCyVNKW1w34406aTUO44QlsDriPelX8Gu/3+aD2aaJ+oygPnbEkEmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075120;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4QZQbe44beLs8T9I51fCTfP4bzRRFwJpe34cVILgqE8=;
	b=ogjJfLjZwJQwCC/pAUwj7tWDol/UAyoidYY5DkynMjSRoCzoPnlJs5IowK/Nny0JlZYW
	 vcdnRNJBrEPCLTrikcC8vDWkDPvlz8QPUlqF1kTaNLjfxONam799O7LuE6H1RXCh5wd6P
	 eCFBud/CW8ef+S1T5bkjtqymr2iNPlpZTfdZ5NDYKc/G1JX5llw2MLZgVmoo2WQVRZCfz
	 0HlQ1SR0CDYbIeScmPp+6Jm8xHsR43wPNCQ52nc9mut+iOqkQpCM3sSEBdMGrSxEwK5Sc
	 SBAJlOzA8L41G+sRwWywdBE/5qGj7Y3RRt4Xa+YxsARX1wlpLG95DNmmiEEjilivBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aGSzUW4v;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5957606A320;
	Mon, 30 Nov 2026 21:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5957606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aGSzUW4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=4QZQbe44beLs8T9I51fCTfP4bzRRFwJpe34cVILgqE8=; b=aGSzUW4vLxAlNBhKvUFjmE3FxK
	wDA84l19clnawNmwnyzDZutdqS9debiuAtbPnXFoIBfUp66I56g6ekw9Xq1qZI8A/2nhg5MIhYt5h
	DjBE3AomDqBFRgit6krsfXZQBQqdcuyWhLnvNNf2FyhP0G+A1cfvcximMJhDmVODhW1ddqmkedwB8
	ybsO/Xeplbr028kWtk4QtEcCH4M8UyGgn3zNA8sJemAxdDfuPHyonKDmDFYQOqBp3qg3IqLF73nSL
	lRD/3lEUAeapmSb3fH61mCj62+6cS8Mm1uFHIN2bbFR3mMu6Ys4CKZFlkNU+8wkrXccZucq1S1ASs
	8r5kPruw==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9BX-00000005uLS-0IcA;
	Mon, 30 Nov 2026 21:45:19 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: linux-fsdevel@vger.kernel.org,
	patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	linux-block@vger.kernel.org,
	netfs@lists.linux.dev,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH] iov_iter: fix bvecq documentation warnings
Date: Mon, 30 Nov 2026 13:45:18 -0800
Message-ID: <20261130214518.505775-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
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

Use "@flags" to refer to the flags parameters. Avoid "*flags" since that
causes warnings.

Clarify the Return: results for success or failure.

Fixes these warnings:
Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:65: WARNING: Inline emphasis start-string without end-string. [docutils]
Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:138: WARNING: Inline emphasis start-string without end-string. [docutils]
Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:143: WARNING: Inline emphasis start-string without end-string. [docutils]
Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:195: WARNING: Inline emphasis start-string without end-string. [docutils]

Fixes: ca90a27f2d94 ("iov_iter: Add an API document for the bvecq structure")
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: linux-block@vger.kernel.org
Cc: netfs@lists.linux.dev
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-doc@vger.kernel.org

 fs/netfs/bvecq.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- linux-next-20261130.orig/fs/netfs/bvecq.c
+++ linux-next-20261130/fs/netfs/bvecq.c
@@ -62,8 +62,8 @@ EXPORT_SYMBOL(bvecq_dump);
  * objects in the pool than processes trying to allocate from it - guaranteeing
  * that at least some progress can be made.
  *
- * Return: The node pointer or NULL on allocation failure.  BVECQ_HIT_OOM is
- * set in *flags if an allocation failure occurs.
+ * Return: The node pointer on success or NULL on allocation failure.
+ * BVECQ_HIT_OOM is set in @flags if an allocation failure occurs.
  */
 struct bvecq *bvecq_alloc_one(size_t nr_slots, gfp_t gfp, unsigned int *flags)
 {
@@ -138,10 +138,10 @@ EXPORT_SYMBOL(bvecq_alloc_one);
  *
  * Allocate a chain of bvecq nodes providing at least the requested cumulative
  * number of slots.  Each node is a maximum of 4KiB in size.  If
- * %BVECQ_SHORT_OKAY is set in *%flags, then the chain may be shortened on OOM.
+ * %BVECQ_SHORT_OKAY is set in @flags, then the chain may be shortened on OOM.
  *
- * Return: The first node pointer or NULL on allocation failure.  BVECQ_HIT_OOM
- * is set in *flags if an allocation failure occurs.
+ * Return: The first node pointer on success or NULL on allocation failure.
+ * BVECQ_HIT_OOM is set in @flags if an allocation failure occurs.
  */
 struct bvecq *bvecq_alloc_chain(size_t nr_slots, gfp_t gfp, unsigned int *flags)
 {
@@ -192,10 +192,10 @@ EXPORT_SYMBOL(bvecq_alloc_chain);
  * larger than PAGE_SIZE and thus occupy fewer slots.  The pages have their
  * refcounts set to 1 and can be passed to MSG_SPLICE_PAGES.
  *
- * Return: The first node pointer or NULL on allocation failure.  BVECQ_HIT_OOM
- * is set in *flags if a bvecq chain allocation failure occurs (though if
- * %BVECQ_SHORT_OKAY is set, the func may return early but will have at least
- * one bvecq in the allocation).
+ * Return: The first node pointer on success or NULL on allocation failure.
+ * BVECQ_HIT_OOM is set in @flags if a bvecq chain allocation failure occurs
+ * (though if %BVECQ_SHORT_OKAY is set, the function may return early but
+ * will have at least one bvecq in the allocation).
  */
 struct bvecq *bvecq_alloc_buffer2(size_t size, unsigned int pre_slots, gfp_t gfp,
 				  unsigned int *flags)
