Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911780;
	b=mlZdis6kQkqBi38KudVWc6FeyWPfzq5uzV7debC6++sMAQl1FrN5ZcSMX1e1NsiPy+me
	 LVIh3BJlw2scPJIdBLygM3csPP2VXAUuIwDmUr98BCHyegj1PEXhl19t7ysdGNeH2D/64
	 M/N2lB5uZ5sE0ybjSejHOsYS/MdH4Una51kngoyzUI8/L3hbDjIBuN899YrMZLU6V6r2y
	 BnIpWyk6vcSAs/Dn9m+dGLLN7e1VGOEQ8n2FP7MrTRSQ0pNACCsl3JE4YfQZIRUi5XGWe
	 oEIpYOMULJlADh/wDrAucRCnS62MDKHatrz//t0F1w2nI5jdY2Km4rD778vbKCxXg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MHmDhnfoNckux3AYKMo7EZqqenPHvMw7OB2lbDRxNtc=;
	b=jmKbh0FocIkg5LEtSC2ZT+2OXuLLFy0xdIWLVDUv3c8F6XrsSgaTvQHkMLPxBKP7XCh1
	 GgfoN1rzb9Pd0MUJduXAx8Z7hBKLrJDEtDtKwwjgQz4k05gBJDsRDuHTGjdJayblevV99
	 tgJGv24rjTCkqlgtiTfAqS3vdP19g9CEGarYv3X2vF8bRh9fiZI7gVuPsl7eODlJc6N+A
	 kTZqEE+x/q5AJAUxtT2ymuufsGV2d4iZH7OVrVcntXBCbuV7iU2vEa3HZCxUNYiZxGdgn
	 8D9ApdFe7lNyHtqMwHHjRMh4+qkxoofDYKMlOVsQ1spWOJlxG56w2H3WVI57f49wFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p9gqkAv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F2606A31D;
	Thu, 10 Dec 2026 14:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p9gqkAv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9521F0092B;
	Thu, 10 Dec 2026 14:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911780;
	bh=MHmDhnfoNckux3AYKMo7EZqqenPHvMw7OB2lbDRxNtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p9gqkAv4aL8FonPev3i3HLzz6xnY0v6VxwC9EpirpjtWCs8ObeawoKFKvuW+fgVKS
	 WNaDS0UCKaOwZzvqkzCsLIiI3uh4tyA8RcWnUGwkRJDZsIAiF8MJSNWaTwtmRhun2N
	 LRK8rPln7/BMueebNeKB+wZZvZmfFYxYnSelcRAU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+018500376d4b835e@bugs.sh,
	Weiming Shi <bestswngs@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 080/588] nvmet-tcp: reserve connect header digest and align PDUs
Date: Thu, 10 Dec 2026 14:32:32 +0100
Message-ID: <20261210134034.138135135@linuxfoundation.org>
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

From: Weiming Shi <bestswngs@gmail.com>

commit 04dcdfc5a636ae63f5674dc03703c2bf7b8b027d upstream.

With CONFIG_NVME_TARGET and CONFIG_NVME_TARGET_TCP enabled and a listening
TCP target port configured by an administrator via configfs,
nvmet_tcp_alloc_queue() calls nvmet_tcp_alloc_cmd(queue, &queue->connect)
on accept before any socket read. At that point queue->hdr_digest is
false and nvmet_tcp_hdgst_len() returns 0, so the response, data, and
R2T PDU buffers on queue->connect are allocated at 24 bytes each.

When a remote peer enables NVME_TCP_HDR_DIGEST_ENABLE in ICReq,
nvmet_tcp_handle_icreq() sets queue->hdr_digest to true without resizing
queue->connect. Subsequent commands handled on queue->connect, including
Connect itself, then write 4 digest bytes past the 24-byte allocation in
nvmet_setup_response_pdu() or nvmet_setup_r2t_pdu(), and
nvmet_try_send_response() or nvmet_try_send_r2t() sends 28 bytes.
Because nvmet_tcp_alloc_cmd() carves PDUs from queue->pf_cache using
page_frag_alloc(), those 4 bytes overwrite the next fragment without
triggering KASAN. Replacing those allocations with kmalloc() exposes the
overflow:

  BUG: KASAN: slab-out-of-bounds in nvmet_setup_response_pdu (./include/linux/unaligned.h:38 drivers/nvme/target/tcp.c:341 drivers/nvme/target/tcp.c:604)
  Write of size 4 at addr ffff8880230f2818 by task kworker/1:0H/26
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   kasan_report (mm/kasan/report.c:595)
   nvmet_setup_response_pdu (./include/linux/unaligned.h:38 drivers/nvme/target/tcp.c:341 drivers/nvme/target/tcp.c:604)
   nvmet_tcp_io_work (drivers/nvme/target/tcp.c:641 drivers/nvme/target/tcp.c:866 drivers/nvme/target/tcp.c:914 drivers/nvme/target/tcp.c:1519)
   process_one_work (kernel/workqueue.c:3495)
   worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
  Allocated by task 51:
   __kmalloc_noprof (./include/linux/kasan.h:267 mm/slub.c:5531 mm/slub.c:5556)
   nvmet_tcp_alloc_cmd (./include/linux/slab.h:995 drivers/nvme/target/tcp.c:1549)
   nvmet_tcp_accept_work (drivers/nvme/target/tcp.c:2023 drivers/nvme/target/tcp.c:2105)
  The buggy address is located 0 bytes to the right of
   allocated 24-byte region [ffff8880230f2800, ffff8880230f2818)

Reserve NVME_TCP_DIGEST_LENGTH for queue->connect and keep using
nvmet_tcp_hdgst_len(queue) for queue->cmds, which are allocated after
ICReq. Drop the unused digest space from c->cmd_pdu, which only receives
copied commands via memcpy() and never holds a header digest. Round
every page_frag_alloc() size up with ALIGN(..., 8) so 28-byte PDUs do
not misalign following rsp_pdu->cqe or cmd_pdu->cmd allocations that
contain 64-bit fields. Using page_frag_alloc() with aligned sizes avoids
page_frag_alloc_align(), whose fourth argument changed from align_mask
to align in v6.9 and which did not exist before v5.12.

Fixes: 872d26a391da ("nvmet-tcp: add NVMe over TCP target driver")
Reported-by: co+018500376d4b835e@bugs.sh
Assisted-by: LLM
Cc: stable@vger.kernel.org
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/tcp.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -1555,30 +1555,35 @@ static void nvmet_tcp_io_work(struct wor
 static int nvmet_tcp_alloc_cmd(struct nvmet_tcp_queue *queue,
 		struct nvmet_tcp_cmd *c)
 {
-	u8 hdgst = nvmet_tcp_hdgst_len(queue);
+	u8 hdgst = (c == &queue->connect) ?
+		NVME_TCP_DIGEST_LENGTH : nvmet_tcp_hdgst_len(queue);
 
 	c->queue = queue;
 	c->req.port = queue->nport;
 
 	c->cmd_pdu = page_frag_alloc(&queue->pf_cache,
-			sizeof(*c->cmd_pdu) + hdgst, GFP_KERNEL | __GFP_ZERO);
+			ALIGN(sizeof(*c->cmd_pdu), 8),
+			GFP_KERNEL | __GFP_ZERO);
 	if (!c->cmd_pdu)
 		return -ENOMEM;
 	c->req.cmd = &c->cmd_pdu->cmd;
 
 	c->rsp_pdu = page_frag_alloc(&queue->pf_cache,
-			sizeof(*c->rsp_pdu) + hdgst, GFP_KERNEL | __GFP_ZERO);
+			ALIGN(sizeof(*c->rsp_pdu) + hdgst, 8),
+			GFP_KERNEL | __GFP_ZERO);
 	if (!c->rsp_pdu)
 		goto out_free_cmd;
 	c->req.cqe = &c->rsp_pdu->cqe;
 
 	c->data_pdu = page_frag_alloc(&queue->pf_cache,
-			sizeof(*c->data_pdu) + hdgst, GFP_KERNEL | __GFP_ZERO);
+			ALIGN(sizeof(*c->data_pdu) + hdgst, 8),
+			GFP_KERNEL | __GFP_ZERO);
 	if (!c->data_pdu)
 		goto out_free_rsp;
 
 	c->r2t_pdu = page_frag_alloc(&queue->pf_cache,
-			sizeof(*c->r2t_pdu) + hdgst, GFP_KERNEL | __GFP_ZERO);
+			ALIGN(sizeof(*c->r2t_pdu) + hdgst, 8),
+			GFP_KERNEL | __GFP_ZERO);
 	if (!c->r2t_pdu)
 		goto out_free_data;
 


