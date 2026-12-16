Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442154;
	b=u/ne2zTcCOWgxJZkAoDPwngmyKyrFIyJ+cE0uwDYTvMSOvbx8eL1ZY893RbRVhB2jJff
	 p8ysAifiVeuKcLvACCGe+9WWB/5rL19DOCFZu1UwGlwJ+oTx0DbQDz5MrIVNJKS3eN9Gj
	 Mdw/AWM9yA587HtHRrR/YJrDpYKJk/WRhmz14gZCxmSBQh7XYAFt+MPD21EYQbBMCNLOO
	 Yz5cOxwfq5DtzU404HlWGSrhxKBivdWEcrsMR6ivIoJCc7iRIwQ3USL5y95U2ON/Fx/io
	 9Yv5tKcwSPF2wQr3zSIQNxbeAOEF8/DOmdYujeozTMF24PDCbLte/9ou499jsfVvgVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1n1iBkH/sD58+SLdRI7+L4gJO4m9W9gXsCo7jHdATVo=;
	b=m7NPwsfr7wp5SJd5Z0ZyxZ4IFladp2sYRAaBvG4JPSW7uIpat17Yo4b2DXyac3krNgnq
	 XlLKmhEKmBTJ5SnUDgbW77PwaXfk+Xp/av9TxL2Ji5y6Lwg82fPLOnXZoeq88YbUiry7r
	 zb2vzaAFLuletGQYttn3Ti21rGxLDpzX92HZ5EJIlzfQgjw5x/5VFZpGrBylQXR4PU68r
	 99ZdfRPId7LhSNzx41b/TIPBo4Q07KBpXJDNE3gO+NZ8JhAvSxGOnlosMLGsBRqMx/WSP
	 RjY9lH74KlfuNSR7zzpBS9wCnon62ltRxHuDsz0jTxjWNdOtY1Txuacy8yvT7IU6H8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EDnk2/2Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94489606A320;
	Wed, 16 Dec 2026 17:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EDnk2/2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DA51F00936;
	Wed, 16 Dec 2026 17:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442154;
	bh=1n1iBkH/sD58+SLdRI7+L4gJO4m9W9gXsCo7jHdATVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EDnk2/2QjWVxUJ23qKZKv/tKnaHGzrons2/4H27iQK+nrUIF6n31gHCE3nmdUO0RW
	 0bUS3IQrl6auOi1n8EMXhOuvpgBTybu0Zr5SEm/6KIiOEMytOjakhLlPQPW0Ps+p4K
	 Rv6GHdhw1e1zzfJCcU6p3kBnnjHjjgN5878RrwHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 681/747] nvme-fc: initialize I/O queues added during reconnect
Date: Wed, 16 Dec 2026 15:52:31 +0100
Message-ID: <20261216145323.704309619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -2926,7 +2926,7 @@ nvme_fc_recreate_io_queues(struct nvme_f
 	struct nvmf_ctrl_options *opts = ctrl->ctrl.opts;
 	u32 prior_ioq_cnt = ctrl->ctrl.queue_count - 1;
 	unsigned int nr_io_queues;
-	int ret;
+	int ret, i;
 
 	nr_io_queues = min(min(opts->nr_io_queues, num_online_cpus()),
 				ctrl->lport->ops->max_hw_queues);
@@ -2953,6 +2953,8 @@ nvme_fc_recreate_io_queues(struct nvme_f
 		dev_info(ctrl->ctrl.device,
 			"reconnect: revising io queue count from %d to %d\n",
 			prior_ioq_cnt, nr_io_queues);
+		for (i = prior_ioq_cnt + 1; i <= nr_io_queues; i++)
+			nvme_fc_init_queue(ctrl, i);
 		blk_mq_update_nr_hw_queues(&ctrl->tag_set, nr_io_queues);
 	}
 


