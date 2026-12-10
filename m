Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915912;
	b=4jskJJlz6ZmWCaHwaJV3u9TFTStbvyn6aNTokmgmMQNRAytzVxNS+JsKFk/cxPW7drwj
	 bQZkUlmrv4ygQhdw6+J+a4VrrgVCGS43kJ5HugBKFjgfabxvczSaHShstBeD0C+Fh3Bo1
	 VE1x0JffdcbYFpiJdpTHEDvfPO7m52pKS+G8ib/uvL3QvYzcNrkF1HooBmFPvpP7ufHs/
	 YbcmfMowEKcipLHi8fqrrBTWRASh/+EXMcQIHhOCbnVe4U/9o5clPbyr0YJKy/0YWCb0m
	 7oAG/BUZyULVRofn3ZZOXoReu7ixfDHYN6CYlKT4QgsWivQyZlJacrVpQ9pqoLVPs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N3/2VKkSqTTmHMLNN7ecrCvx3tOT8hfyuJeeqmrW1zQ=;
	b=aLqZAsq5I8W2oZPMijMQb6ygMmboCz5H2BS2RVvkjatqvbSAoDNNcEM9PpE8ZOi7K+CO
	 4aYYZRZ/7TFp63lvosT9NzhXKebD9f2n6S7DDEsktRkEJKlwHVeIFhmsHlsvjt1aT1YK7
	 6mt2kjHeb6jiv0ecQM3BDO8cvIYd9KFkLkbx+wia0S0EiAEkoKk6EmsAqnvkDXAH/FhHu
	 ey28UdbIt9+m1nAUzLHfrPyXJfNJqV6fFlSAioLKtcdK2CZ+MWbMa/VzXvl3494QlAcqw
	 05h/cQxhaTPF5Jo+ybPYqgosLYZ9RZRU7KxgwTYaC/3rhRAM3cIY4KAcXrTGx5EQlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFrfKy70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDE1606A325;
	Thu, 10 Dec 2026 15:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFrfKy70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC0D1F0092B;
	Thu, 10 Dec 2026 15:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915912;
	bh=N3/2VKkSqTTmHMLNN7ecrCvx3tOT8hfyuJeeqmrW1zQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LFrfKy70tofCzYhxZdbF+O8JrzfTZY4LRG+PTMSFT0rbvGU5azDS3v+RMH4zpZdjR
	 K2d7nLAJQd+eOYx8fdc/GOQeenMPwFSv4THZ6ql9b2HVDoQqwoszXHWJLtr0Ri/f9K
	 bEPY7uerfLmZzX6LBx1lHOJvrME3Ef2Bw7qiB+d8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 198/502] nvmet-fc: put queue ref after FCP IOD cleanup
Date: Thu, 10 Dec 2026 14:35:46 +0100
Message-ID: <20261210134028.463413588@linuxfoundation.org>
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



