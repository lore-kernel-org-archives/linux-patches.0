Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917232;
	b=Rz+yX39l/IbfRnXzIsDzrYKNIT2FN98V6hhULnD/cQCJ2Px5YIuV22TlPgc13/HVtGnX
	 GjOdi/D544aui8JqJaPpEucWrx18RZYe/CV83834uW5bHfLnqz71wSyixpkIz4d6zkeer
	 n0NlAFdbIWr7Bzg+8Fwuskhqg8AZwK+H90ZwQvcnTI9/us3TTbhtjwPdWkoonKeovYUat
	 Frx0J/RYluzhw4hRW7kycyxsiuIvAepbrQZ3yZ/vnV22Qx4SzsOl/5f65TBWw/lRaWZeG
	 s4D8zP6MeQP1iKvecT3Gbz86saS5jY0TxIcPabev5AFcmohjFaivuZBO+HQwX/05w3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3JWRMF6vmhBeya7QSl+sRuVHHPK6sO112cGx4oZk5LE=;
	b=kaBtc6vRaWOUX6WDTfFvu1hO8qTLTuyc7VQ2svy+hBwkEksbb+x1EA4ZsycvqF5u2/dR
	 ed915aCn59KGQGmAykgkTHeRuvT8tjN2CnQc3/8NKlb9q36HcZLwNWOdKlXKNdtd4Qq9H
	 dkTK50fYEspU01xqxSYEU8luwz3rXZFZLDvpT8M2YcadkBV2MPr1XbSqlb/5ZoC1r8lTJ
	 RgS0ZCW0sTeuZtAMpWAxkOYLIlEy4d5l74511ekhvlCl0WdcgX8iHeX/6UHiRsRIeBBlQ
	 YsDnXubyAVfFQ8eaObfRIwgUvt6B32a+z3CN9RA0c0LV67vjY0DSMyQStN9uDJICxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9dh7Ldu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28543606A31D;
	Thu, 10 Dec 2026 15:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9dh7Ldu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE9C1F0092B;
	Thu, 10 Dec 2026 15:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917232;
	bh=3JWRMF6vmhBeya7QSl+sRuVHHPK6sO112cGx4oZk5LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9dh7Ldux6T8Z2TO/Qh0oEpJcKOm1J0suDSKm3UZjKd4peI7fHqTrE/OCnjqAH0/S
	 nT5tdgAvkIOXOd39RZk6QWINNIod77WhJkPtujnujwzm6bibR0gnNr8jZnCSyS0UrW
	 A7FgTalFuXre6aQBrZi2dG5J+G6XbDtFNah8q2O4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 158/443] nvmet-fc: put queue ref after FCP IOD cleanup
Date: Thu, 10 Dec 2026 14:36:01 +0100
Message-ID: <20261210134024.265125122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 347cad5f8da2d..13b8f14fdc491 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -741,16 +741,13 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
 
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
@@ -777,11 +774,14 @@ nvmet_fc_free_fcp_iod(struct nvmet_fc_tgt_queue *queue,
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



