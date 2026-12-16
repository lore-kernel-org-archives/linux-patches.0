Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445566;
	b=W2yOZ9H81csjL+qb3Y/sViFqlDGB7Yt8Ls8LA2kOkw4QD0iHrdPfyofp85R8VlNUdJbl
	 GfQ+RyZQjntM5Myv5FlaBTjIOVZe0x5iG3keCshk+Lf5NDsjECmXf3zc2GwZDEPur7MJy
	 3AxlbnVVVwIAQ3gwImaAoImaVvbSw+fe36paUIb87SAiMXv6lR3QHRdL4SPKDakZ/7N9d
	 s/AyH5Gkc9iBZwdKNS2ydzSQmCGiqv13HG+8Nnab4S/w5nWjwzqKkT7fFnJrYPpm1ol0s
	 ModemX/v3xNv/lOuxyqlxgpeDr0qZE08ql4fEEVbPp0ppdfx7J33qWZlFcNrt5j0vWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BltjhpiZNPH7WxPNP1g/ANLIAUOHpmqj7f/s1U45KdQ=;
	b=MBJ2rko4yOariTx/txavXKLx0OkIwgtl3yiHMetajuWgjB7CodtU4fGmFqaVVfan9pTA
	 hRykYKaHFMhXczc0yp3OJi6mq6QHzUQ+O0RBUrsZAcrnlU5cAkqAm1F5pHJ/V9rsnpufN
	 Q2WINQtbnK1KVFjzhby9q4+xSy/FD9cvm8MqU3FVMAJpU697NyFuV7/Sydmb6WggAYFVE
	 1g0/v2lGWUGVfeczHVM+UbAO0kE7n6lAhKsIz2L0esntrPcZJtctzZcm3+KTPuiTaci8y
	 GRVvAPGos1MSmgzRiyYiz1Xu6uQkeUozd++C0sdkqh0RzrgA7lZG8EvePmB3bKRmOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZoC+sMHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9D4606A31D;
	Wed, 16 Dec 2026 18:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZoC+sMHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2A91F01562;
	Wed, 16 Dec 2026 18:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445565;
	bh=BltjhpiZNPH7WxPNP1g/ANLIAUOHpmqj7f/s1U45KdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZoC+sMHE2+K/7Q43qgsOIGNj7g3FpuYs/c3jxzSSqPA7WtvhIeUn0cg2q0jcMe4rr
	 PfSyTd4+MdO2dflGJvsw5VNCNYaFupkqmMzVQB2KxcM3s9XzQFdHNiXmvqIxtcjulu
	 z+hwkKckubh/DDQj0VgYFCCyBsayUffMf10mafFk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 507/540] nvme-fc: initialize I/O queues added during reconnect
Date: Wed, 16 Dec 2026 15:52:44 +0100
Message-ID: <20261216145300.221119766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit aa8eb1b3cd6fa85e0c3558f9588070f807c6d14d upstream.

nvme_fc_alloc_ctrl() initializes only the admin queue and leaves the
other nvme_fc_queue entries zeroed.  The initial connect path calls
nvme_fc_init_io_queues() before creating the tag set, but reconnects go
through nvme_fc_recreate_io_queues(), which does not initialize the
queues it adds when the controller grants more I/O queues than the
previous connection.

blk_mq_update_nr_hw_queues() then publishes the new hardware contexts
while the corresponding queue entries still have qnum == 0 and
ctrl == NULL.  nvme_fc_connect_io_queues() builds Create Connection
commands from qnum, so the new queues are connected with queue ID 0
(the admin queue), and __nvme_fc_init_request() also classifies their
requests as admin commands.  Worse, nvme_fc_queue_rq() dereferences
queue->ctrl, so any request dispatched to a new hardware context before
the queue is initialized crashes.  This includes the connect requests
themselves, since connect_q belongs to the same tag set.

Initialize the newly added queues before growing the tag set, matching
what the initial connect path does.  Existing queues are left alone so
their connection state is preserved, as required by
nvme_fc_recreate_io_queues().

Fixes: 3e493c00cedb ("nvme-fc: fix nulling of queue data on reconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/fc.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -2947,7 +2947,7 @@ nvme_fc_recreate_io_queues(struct nvme_f
 	struct nvmf_ctrl_options *opts = ctrl->ctrl.opts;
 	u32 prior_ioq_cnt = ctrl->ctrl.queue_count - 1;
 	unsigned int nr_io_queues;
-	int ret;
+	int ret, i;
 
 	nr_io_queues = min(min(opts->nr_io_queues, num_online_cpus()),
 				ctrl->lport->ops->max_hw_queues);
@@ -2974,6 +2974,8 @@ nvme_fc_recreate_io_queues(struct nvme_f
 		dev_info(ctrl->ctrl.device,
 			"reconnect: revising io queue count from %d to %d\n",
 			prior_ioq_cnt, nr_io_queues);
+		for (i = prior_ioq_cnt + 1; i <= nr_io_queues; i++)
+			nvme_fc_init_queue(ctrl, i);
 		blk_mq_update_nr_hw_queues(&ctrl->tag_set, nr_io_queues);
 	}
 


