Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436095;
	b=f0XWs7ap5X/ZhHLhVm3N1Muq67TSGfDH5idGhvQHu9dTdaGCXT8qZsnRHA9VYB+dPcca
	 i74Ok+RLI0IS7ytAywyeEY7yjkIXNB6qe64zP7weIAo8JtaOd8N/pd0LZ4TBLrHbZSuxq
	 rgJbwp9KSQwStMr0WNGvli1FapAzFLF5GSTat6o1a0myL6yDE2toThGgcW0D0obajBuyi
	 wCZLcXoGPBrEzy5xEamqtasrZiKw7QEZeIYksV5GhWL5R4CZGUuXDYCi4j3chi3yrcMbv
	 fplvY85zIXN3LL6/yD5KO0q6SP3ed5KmIJiF4VhVjoUCbV/oW09VMPtZfkMNWFwzoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89iw2onfXdTA9iBXF32HlhkCMW+ypUZVBOpmx4gq2rI=;
	b=BjhXTiRqHv+d0YL6/9q3UfkiKBjaIkOBds1MkWQdxHYSldWmPuMjdGUqWCZcuuaSZ+sJ
	 jNHRUt5Kivs8z7MCjxjji78daTuLwiSgKI0jaO11dPyCMWpq1M1MaKg61QRSxEQKy4UWF
	 jyYqXLsLeQwCQAaXyPQCxD2slC6lGGdh/K0PlVkSppsj+h7HRQY+qWfLX0u2Lqd8XMUiy
	 neNYAHjH7jefX08qomrXZ6Y2zQsP8IWw6jdrVerAU2dQxCMwGY6KDwwMYOZyjW7PSg279
	 SFqNYs5oeAQwWzvjQUQYf0NOj9PtKeff26S0AG59gfIFUJ6cV2f11wDDJcHopy/IDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="osljn/Tv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A1B606A324;
	Wed, 16 Dec 2026 15:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=osljn/Tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6361F01566;
	Wed, 16 Dec 2026 15:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436094;
	bh=89iw2onfXdTA9iBXF32HlhkCMW+ypUZVBOpmx4gq2rI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osljn/TvO/5bCeQQ5PmJoGjMWbn/FuNneIeqYwobQ8PhR+pbAIIPGdGKo11zQ9ht4
	 CSFUQCoA1s4xBbgLv9vn+Op2AArmDN+CKFPJFIxila+UBTsie7LuKDt6jdA8gMncZS
	 07S7whhE/OjqpJz5VOxN4rXRvhOzUtR1qz1GRgIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0932/1124] nvme-fc: initialize I/O queues added during reconnect
Date: Wed, 16 Dec 2026 15:51:13 +0100
Message-ID: <20261216145406.154720923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -2934,7 +2934,7 @@ nvme_fc_recreate_io_queues(struct nvme_f
 	struct nvmf_ctrl_options *opts = ctrl->ctrl.opts;
 	u32 prior_ioq_cnt = ctrl->ctrl.queue_count - 1;
 	unsigned int nr_io_queues;
-	int ret;
+	int ret, i;
 
 	nr_io_queues = min3(opts->nr_io_queues, num_online_cpus(),
 				ctrl->lport->ops->max_hw_queues);
@@ -2961,6 +2961,8 @@ nvme_fc_recreate_io_queues(struct nvme_f
 		dev_info(ctrl->ctrl.device,
 			"reconnect: revising io queue count from %d to %d\n",
 			prior_ioq_cnt, nr_io_queues);
+		for (i = prior_ioq_cnt + 1; i <= nr_io_queues; i++)
+			nvme_fc_init_queue(ctrl, i);
 		blk_mq_update_nr_hw_queues(&ctrl->tag_set, nr_io_queues);
 	}
 


