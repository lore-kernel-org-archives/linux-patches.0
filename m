Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912228;
	b=vcrpeaunnK+DXN6X4oGjCBu+8/L9XeWtf2OXGWqAdQb6HKmp/U6Z9DFMEJgSW2HZQIHg
	 AA2Ln07AAP+hcCLV5t1YGObA+fxjauGORNRfNXfnAkob4PZgSaESsll11nKQNFVf863Ys
	 Td0VZiOjisfshNKnETz6beW1VBWDv3B59kxCxFDWHrcKichdon+kS5qUPF5Hwzco2OhFt
	 0eRVqY+d1Zg7j8DowWXt3Xd00fmpxqr1pAeFyjIOGH6WZMTJZ3X9zQAST3a4zUdIfbgpO
	 PZ8tUjL3g1s8HZ88YnnHNTgONedrgEZQ4wSKhQ+KlnsUl5ZzlCrLg0Fv3ljp7wB34WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QxKSxM0/3k5M4ALeM7cvAKU+JdmI5VaL4nb2UD7NSqk=;
	b=wdnuAxR7HI8Y+F0Drp2j+i6rvDssFSSJ8k5v4YbzXw1GXgPq6mOWR871zahnCY8j+yEp
	 yl5qXgLgztF8qMsoG1rQutWaAkkol4BL1ChTyUQK3CZFULIuDPjurBJNaAcakN+1FO9Ps
	 u1DOWB/M8FW78nzT9QdVL5snFteeKAEDZCWkrS2+Qmxtqm9C9N/MEmzN2OFNfybo6mQkR
	 dCxNECmpXR4YnuMi/rfCJhjIKgGMciSqcDFo498MB3lW7SsYFFsAwfO0stZKpXHyqiZb1
	 dpU7qeiy9tE8SfZs7DoU6zu18JImWxld7p50XzZbqlmU2rwyYG9oZcdqR8j/SW2jBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=htSSuXnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4E8606A31A;
	Thu, 10 Dec 2026 14:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=htSSuXnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35371F00936;
	Thu, 10 Dec 2026 14:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912228;
	bh=QxKSxM0/3k5M4ALeM7cvAKU+JdmI5VaL4nb2UD7NSqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=htSSuXnQOYFOq3AzWsxRZVpQZzykzOp9GE2BfllAdawKAEm4vdHnk+bFmT8XJAJsS
	 H96Tk0jo/aLQX0Wy6I/0J4xiEjgck2IPu1NubhGrK/R44Vlo6RNkPf4AjIGUsmQ82C
	 KEab8JOgkLILpVPe7aVbyTgkUWsjPtd4lsGBdHRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 241/588] nvmet-fc: put queue ref after FCP IOD cleanup
Date: Thu, 10 Dec 2026 14:35:13 +0100
Message-ID: <20261210134038.279743520@linuxfoundation.org>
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
index 822034fe74bb6..c46dbf0d96415 100644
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



