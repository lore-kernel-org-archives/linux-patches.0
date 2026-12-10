Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914388;
	b=J4VwM2hcT3ZpEfPlNiK0VOvRiOaNHCLQH9geMfqXKfvk0KOzo80CKYNs7Y+Shyv7wq+g
	 b7eH5ljI4b3aph98MAcxEgm08VtrHCchku/rsCGtSYE0lCd1fD2/Eo5ApSB8L9nVrF/bm
	 TTdnPtjZq5AtCNiyCJHsWPqTfeNht6ERgFNg5rmTOi2KBioJb+T6MaN9mroHzX8NdOk+9
	 X85G/fR11HulS+g+2cTLoWSTIPIo/HQzIZX2Vm2RLTOA7F22K9uF9sYMwbaG0bXA8pp79
	 oryYoRSmvc+GcdC4H2RuUusXMqaLIvIvo1JfWsSO/ZxA97d5y+XBKprVUaFMrSlTeug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/y1TGAyVYbFQB+5rJixSVo97ETsNG7gEd4KAs0f9tqU=;
	b=zzxEhohupm9rSrc4ksB5cUiuE1DYbovirPnFmrCsEIZUPpI/CEGeLFuN739Yrg2QEbEM
	 ln8FJqtZVPx2cKI8KLkLEdMfQamCnkCpZFinTymSBV2fqrWNXPgORg1Xk7vZqI8xCFdOR
	 dOl4+MSNWRGCSsolcd78GYYMby7ckz/4cnKiptDwXhL2hd6icEpzxPrYgmewlZpmLe4hN
	 iOmb5ZkAzpbYGo8vuAHt88Tf1ofIycCOUhCPhCsfqDH+I6ySq1IO33ZRiTIIjdOVs5Mis
	 sD2JxhHzn5lm3X+4eEbcbEJb1BvRBM2v557QyR7dz3awFWYwXP7ycuPqkM2PvNpdtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bBTeuIXD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B29F606A31A;
	Thu, 10 Dec 2026 14:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bBTeuIXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED821F0092B;
	Thu, 10 Dec 2026 14:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914387;
	bh=/y1TGAyVYbFQB+5rJixSVo97ETsNG7gEd4KAs0f9tqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bBTeuIXDJpbA68mqZl3hneHX4lWoKh+aBfa1o8VGa7Ow7ew1LUuQ7lhA3ZzTT1Ihf
	 CL8B6emYW43UEMTJs+CqGGUlHI+yNKT34B1KCNtHahl97Jtqqois0yR2gdvb7/9i+d
	 Ngl4l+Xh1aToCD1J2sMwj6Opv+UzzgvcZsWtxDvU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 250/592] nvmet-fc: put queue ref after FCP IOD cleanup
Date: Thu, 10 Dec 2026 14:35:21 +0100
Message-ID: <20261210134038.839976463@linuxfoundation.org>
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

From: Bin Luo <luob87709@gmail.com>

[ Upstream commit 6d92304f976ec23a7bfcefd505f0993ab5056ef8 ]

In nvmet_fc_free_fcp_iod(), the completing IO's queue lookup reference
is dropped before locking queue->qlock, checking queue->pending_cmd_list,
returning or reusing the embedded fod, and queuing defer_work on
queue->work_q.

Because nvmet_req_complete() releases the nvme_sq percpu reference as
soon as queue_response() submits the asynchronous LLDD fcp_op() for
READDATA or RSP, association teardown in nvmet_fc_delete_target_queue()
can drop the queue owner reference before the LLDD completion reaches
nvmet_fc_free_fcp_iod(). In that case, dropping the completing IO's
reference early frees the queue (and its embedded fod array) before the
subsequent queue->qlock and list accesses, causing a use-after-free.

Move nvmet_fc_tgt_q_put(queue) to the end of nvmet_fc_free_fcp_iod() so
both the fod-return and deferred-IO reuse paths finish all queue and fod
accesses before dropping the completing IO's queue reference. On the
deferred-IO reuse path, the deferred request's own lookup reference
taken in nvmet_fc_rcv_fcp_req() remains with the recycled fod.

Fixes: 619c62dcc62b ("nvmet-fc: correct ref counting error when deferred rcv used")
Signed-off-by: Bin Luo <luob87709@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index e51cdd28ea4d0..c8ca40bf030b4 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -739,16 +739,13 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
 
 	tgtport->ops->fcp_req_release(&tgtport->fc_target_port, fcpreq);
 
-	/* release the queue lookup reference on the completed IO */
-	nvmet_fc_tgt_q_put(queue);
-
 	spin_lock_irqsave(&queue->qlock, flags);
 	deferfcp = list_first_entry_or_null(&queue->pending_cmd_list,
 				struct nvmet_fc_defer_fcp_req, req_list);
 	if (!deferfcp) {
 		list_add_tail(&fod->fcp_list, &fod->queue->fod_list);
 		spin_unlock_irqrestore(&queue->qlock, flags);
-		return;
+		goto out_put_queue;
 	}
 
 	/* Re-use the fod for the next pending cmd that was deferred */
@@ -775,11 +772,14 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
 	tgtport->ops->defer_rcv(&tgtport->fc_target_port, fcpreq);
 
 	/*
-	 * Leave the queue lookup get reference taken when
-	 * fod was originally allocated.
+	 * Leave the queue lookup reference taken when the deferred IO was
+	 * received for the recycled fod.
 	 */
-
 	queue_work(queue->work_q, &fod->defer_work);
+
+out_put_queue:
+	/* release the queue lookup reference on the completed IO */
+	nvmet_fc_tgt_q_put(queue);
 }
 
 static struct nvmet_fc_tgt_queue *
-- 
2.53.0



