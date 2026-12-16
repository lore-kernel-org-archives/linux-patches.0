Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443974;
	b=1+PMMeC1vbVKMyo+Dtq+pE3x0xpSZKbcgQ8EZLSJu+8X1pdebo38wFDJ6Kji8er18V2y
	 a5hMeO2zBlcELiqKsqc8qNRVwyqM++0xKJC8VT9eRaY9tfy6WpWHYz9ot0t/g9j2TslNF
	 nA2mLb6h5lbjUUxZnmL6Cgk0GIqYOWCvApgi8/zwEdYCEkaoEMza9A2KKJcd5UrDgKdXM
	 H5B+ITvU6R2JERpTwBFKt/bvhGu7/J/x4OzjUnNmjIbZQzXX6JRYYZ2Id5uvAD35kcyk+
	 xcUDGGw+txwA0LxGTJWODUgfSkU86lJeSmY72d3SOmoz8EBtYN3X5urRTCYHM5I58kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2xX3mKprPZ+2WDjAgSwY/lPOmaAslno+wjtxvO70nac=;
	b=BMd1PN2sqOolj37UFZthKGgjAFZyaFRu+dSbzuMzr6ZwH/uz/D1HJnXudm1NweFbEyO4
	 k+o+Ir/Xe+5ePIjRuhZ/6wXuf61Mzqg2FhLU2pfRaKx4Z5k8voz0v9Af+IF68UOouBGyu
	 s/F03LqDI/HS0F/EtuGuBGOrCggXWQu2+r20HYCoqCPHL3OoysjoJks8N5QHjbW6lHq7v
	 ukaRgHD2xDlIyJr6KRyesE3QHXAcQIIoeXYnrhXRGU9MCb4b3hN0Xfdrb/w3lrSWvPdGX
	 zGnPBU4zH3oJmq8zMItT6usC5BMQMu7YjoVWMGg7wyw6r425oZq/KIXN4+U+qCtk8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ItkLs2IL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85B7606A326;
	Wed, 16 Dec 2026 17:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ItkLs2IL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2379B1F00936;
	Wed, 16 Dec 2026 17:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443974;
	bh=2xX3mKprPZ+2WDjAgSwY/lPOmaAslno+wjtxvO70nac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ItkLs2ILKcY01MvbbhVMeEBGe7rQ1VNvuiL40hKE84UZg/6h0b+VmPwEkasStYpJu
	 yGV72t8AyPcyuK5zm/dUONtqRXAn/thN3HUdQ+ec2sNcN1rRHhT788QpUsZwWjGaQB
	 l0Kk2pC+sf7F3t099TwGpjEZQ+YEu+d86FebRFSg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 578/631] nvme-fc: initialize I/O queues added during reconnect
Date: Wed, 16 Dec 2026 15:52:34 +0100
Message-ID: <20261216145309.581186576@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2918,7 +2918,7 @@ nvme_fc_recreate_io_queues(struct nvme_f
 	struct nvmf_ctrl_options *opts = ctrl->ctrl.opts;
 	u32 prior_ioq_cnt = ctrl->ctrl.queue_count - 1;
 	unsigned int nr_io_queues;
-	int ret;
+	int ret, i;
 
 	nr_io_queues = min(min(opts->nr_io_queues, num_online_cpus()),
 				ctrl->lport->ops->max_hw_queues);
@@ -2945,6 +2945,8 @@ nvme_fc_recreate_io_queues(struct nvme_f
 		dev_info(ctrl->ctrl.device,
 			"reconnect: revising io queue count from %d to %d\n",
 			prior_ioq_cnt, nr_io_queues);
+		for (i = prior_ioq_cnt + 1; i <= nr_io_queues; i++)
+			nvme_fc_init_queue(ctrl, i);
 		blk_mq_update_nr_hw_queues(&ctrl->tag_set, nr_io_queues);
 	}
 


