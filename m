Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868656;
	b=KL+t1zDM+pjv8ONbqx2LC59ZKGr95Uce+TcOps5Ep4jlzV3939EuRQJE9fmauUX1ZX9e
	 md7APNp4TUkwwHbZSFs84n6qQuE8kz8JfnWOITcQFyuDQEk07pmRJh/T+Aki554VW8pP7
	 ARnCaorj8lSkliFLb/Rovv2EbY3aDRiap1W0+NqB6pzPTGRTDZjLAZlX9CX5C4KA7Q75T
	 gCSVzx9dEVTKJnqNSGNqiUX/C1ftGBYqZnMIbVZFran0d/E6z4pjUIoxE5eFJI/i02uwX
	 2op18gwNYW4iWfXrybxRAcwEptdlzuNVoQKiyPKLq05hFJ63LlOhgv23gCR/yisrQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m31XaHUwjWdL0ZHLcRON0uaxDMCqL9/3nUTSMJKfbMI=;
	b=wFKzLkHebM/ZriY6Az2n/7HApK+ZbrUlW7VJgVh81FylOj9aJKLWayj+QSFbeqmaHwsC
	 ONe03/PA4WUMizNFByfp950iCP1yWuj2SyRqpJc4UdEJCbAWSX5h4oMKJGrOomXScz0Ig
	 i1CYssH/iIsW+dsB/BdhrEYtu1WyjqLsqxNrgPSfxOfZGL3bhCtrG1mQcpayu5yte+6Vy
	 +9RcXRsolRAaKrA1VSJSOnnE+3Z34VaTMnUqrztDdaKejA2MFmLhoK8j6Sk/AkcF9pD4S
	 PoQyQPKUAQkYlGMzSTbu8wxWrr0AhT7QpQoqbbVD2nM7mlD3nrUQywvPwZZD7/QSYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1lip6ubP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C36606A333;
	Mon, 21 Dec 2026 15:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1lip6ubP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44531F000D9;
	Mon, 21 Dec 2026 15:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868656;
	bh=m31XaHUwjWdL0ZHLcRON0uaxDMCqL9/3nUTSMJKfbMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1lip6ubPzfxCR0CUXLYo3fvuw4elxmDxOd8cTHjnh7uOzXOZX5etzuNII1/B9a/XP
	 fR08oqbn39cZ8LQAjKPW+/+HvYSluSrbdMpdl7ywmP4xH9jbDaXVAjuoEpIN7xrbTY
	 Y+bESe4qcmF7Gh1VOeVX+ulOW+Ryf9wNVVg95QX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 085/359] io_uring/rsrc: fix accounting for cloned buffers with huge pages
Date: Mon, 21 Dec 2026 16:49:45 +0100
Message-ID: <20261221155108.020582080@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hui Peng <benquike@gmail.com>

Commit efde156d91ba123f5db61b2b47ca94a5dd29c945 upstream.

Compound pages in registered buffers are accounted per ring, tracked in
ctx->hpage_acct and charged when a ring takes its first reference to a
given page. Cloning a buffer takes that reference in the destination ring
without charging for it, and io_buffer_unmap() only uncharges when it
drops the last reference to the buffer itself. Those two don't line up
once a ring drops its last reference to a compound page without also
being the last user of the buffer, and the charge for it never gets
dropped.

Charge compound pages on clone when they're new to the destination ring,
and uncharge them on unmap whenever the ring's reference count for the
page drops to zero, regardless of whether it's the last user of the
buffer. Regular pages are only charged by the registering ring, so those
still get uncharged by whoever releases the buffer last.

Fixes: df0a52537c0f ("io_uring/rsrc: add huge page accounting for registered buffers")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919221725.3706704-1-benquike@gmail.com
[axboe: split from original patch, and correct commit message, there is
 no double un-accounting here, just a leak of the accounting]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/rsrc.c | 42 ++++++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 082482df5acef..d7307a6120d13 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -175,8 +175,8 @@ static void io_free_imu(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 		kvfree(imu);
 }
 
-static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
-					       struct io_mapped_ubuf *imu)
+static unsigned long io_imu_unaccount_hpages(struct io_ring_ctx *ctx,
+					     struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
 	unsigned long acct = 0;
@@ -189,17 +189,14 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 		struct page *page = imu->bvec[i].bv_page;
 		struct page *hpage;
 
-		if (!PageCompound(page)) {
-			acct++;
+		if (!PageCompound(page))
 			continue;
-		}
 
 		hpage = compound_head(page);
 		if (hpage == seen)
 			continue;
 		seen = hpage;
 
-		/* Unaccount on last reference */
 		if (hpage_acct_unref(ctx, hpage))
 			acct += page_size(hpage) >> PAGE_SHIFT;
 		cond_resched();
@@ -208,18 +205,38 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 	return acct;
 }
 
+static unsigned long io_imu_unaccount_reg_pages(struct io_ring_ctx *ctx,
+						struct io_mapped_ubuf *imu)
+{
+	unsigned long acct = 0;
+	int i;
+
+	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
+		return 0;
+
+	for (i = 0; i < imu->nr_bvecs; i++) {
+		if (!PageCompound(imu->bvec[i].bv_page))
+			acct++;
+	}
+	return acct;
+}
+
 static void io_buffer_unmap(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 {
-	unsigned long acct_pages = 0;
+	unsigned long acct_pages;
 
-	/* Always decrement, so it works for cloned buffers too */
-	acct_pages = io_buffer_unaccount_pages(ctx, imu);
+	/* Compound hpages are accounted per-ring in ctx->hpage_acct */
+	acct_pages = io_imu_unaccount_hpages(ctx, imu);
 
 	if (unlikely(refcount_read(&imu->refs) > 1)) {
-		if (!refcount_dec_and_test(&imu->refs))
+		if (!refcount_dec_and_test(&imu->refs)) {
+			if (acct_pages)
+				io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 			return;
+		}
 	}
 
+	acct_pages += io_imu_unaccount_reg_pages(ctx, imu);
 	if (acct_pages)
 		io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 	imu->release(imu->priv);
@@ -1300,6 +1317,7 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 					struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
+	unsigned long acct = 0;
 	int i, ret = 0;
 
 	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
@@ -1322,10 +1340,14 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 		ret = hpage_acct_ref(ctx, hpage, &acct_new);
 		if (ret)
 			break;
+		if (acct_new)
+			acct += page_size(hpage) >> PAGE_SHIFT;
 
 		cond_resched();
 	}
 
+	if (!ret && acct)
+		ret = io_account_mem(ctx->user, ctx->mm_account, acct);
 	if (!ret)
 		return 0;
 
-- 
2.53.0



