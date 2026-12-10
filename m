Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910871;
	b=BTc+jq8XjgqGnGdfHALFMWgWcdVarHf/kHwYK37pxtj74xycVsTC8I1IWWM4mY5QeAk0
	 Vefk/R0cnXlUOPDD2iQfz6DSR5qqY1b4w734DejH2OfuuzJp3zfwZgZbeo0Sqf/c3yPXa
	 5gA+noOC2oc0H2pTZ0XFNjurQLWeifHmYH2ArBJ+x2MKQC5WSi2aiew1sAlbxwbYxCLy1
	 FGK5JsecUaRY8BAxvScgR36tKsprDkgcCJSUyQ3vJxF5XuwW9j//ob0eTxhJ9VbB4vvEH
	 nXhHO/AFy0115iNhL8JrUfLbTGnsBqTiISkrS3W8ewpouzxrrDfo7eDqBHRiviUk46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h7ImqNNbeLCIFhwIw2tZHwcRmtojj+0agW/AWLf4xEk=;
	b=QiBiBB5jqdhrAvjF1WT6IhYmLsHT+Ru8FwV/ors+JNx4kW1QVVIg9B8IJxUhVNl7EWpq
	 YVwlDoAv+WeQR8czv0K9T6F6cF7p2brQ6unTohPa6srEqV4T6rtBFnz+A9TSZs8hrxm6D
	 s+O3ejRsuc/bqQx78YI55vS+yunvwr/Njn1LFmwSb1uVnZzeTgOimq9XXkvslbU70C0mD
	 Z3p3sOho4IDnx0FXGX1p3lrts55DW9sASbby93r90GLdefG1IHSlvNd8e5B36lma2MtTN
	 vtko9hsMS0fSVGGgMpdSSvDP98slhx6H3L8qCzFpgN9riezgjLoHFLQF5DZTan6ioMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=13idU7ss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6527606A31D;
	Thu, 10 Dec 2026 13:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=13idU7ss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487001F0092B;
	Thu, 10 Dec 2026 13:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910870;
	bh=h7ImqNNbeLCIFhwIw2tZHwcRmtojj+0agW/AWLf4xEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=13idU7ssfRcPWqgDzQBLO9XS9498fj4mYoFDQ+IybcufvqrenWC/f/oLUuiBVtkP5
	 sBUY5uVQ3tTggG4MOBp3u0J7ubbpQKeKLmRgAAYVqI1HD/IIuj2V7GDYFfvCBTC+in
	 vUqY5aZ38ibFhEw4g6yag+17MbOkyC3024CfbV90=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 266/509] nvmet-fc: put queue ref after FCP IOD cleanup
Date: Thu, 10 Dec 2026 14:36:53 +0100
Message-ID: <20261210134030.414200167@linuxfoundation.org>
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
index e14d35b975575..41ac5ce32cdb7 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -738,16 +738,13 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
 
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
@@ -774,11 +771,14 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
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



