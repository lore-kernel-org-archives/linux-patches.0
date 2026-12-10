Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917453;
	b=flwI/W/U0bUe684AjHKJ5EdqCpsswi82Sr+236ib02hFKDghunCZerzXW+QDy534v9lM
	 aM7sOGbgItS1lEyg5YHlp2f3mknrVekM8oPUkzjTHvMo5N3RnmjxaJWgW5GPY1PL/SNrU
	 yyvHvCEejYwY4LeKeKpnvUaR394TXN3aBx89wrR9H4BADvfqaoM+XkeMH0vpPWT6olC6W
	 ND3+ggrxYvyrFndp2K7GTgVQTuN0WU56Qnz37F/XATFMTW93sS1H47AUDovZ1FLZpaPmI
	 CU8Q0178wwbY1gQhVsEKd1nuVnX9fIJWk31kgybDhywVImw8++j3ODbQfgjo0Pgg0Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tyJSx4stgB2XFAXSKlL/nKyRy7CHL79TmHFdAAZ4C6U=;
	b=yyoiuTfej8gRXVRsvxFflOZrXH+vxYZGO8pRzwetc/olFDSemIDnLWZG71DICpgko64n
	 Jdw02+MKAp640tvYZ+PlKhgaQr30MCzTGRODSG7InNQpA2CmJjuMGeTKEj0LDMon1x1jC
	 oTC0Oc+KAza3T7k+bPO7JtC2Xd+gWumz/+Ppgsx/odiiBG5rlSKt7hKHhYN8ywcF7P/qg
	 5wPfgAdnq1+exhzmETDqf80B+hHBYOC4/i7Z6b+jGl0aeb2Tyw8fIcWC49Mrj6uV7ie02
	 5seIPP5TvxB+js5pnza5xOhdN9sy5KLEB0F05nVETLAix8RJi1iN2JH5JddgEAnjrEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYNzmpYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AA6606A31A;
	Thu, 10 Dec 2026 15:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYNzmpYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8536D1F0092B;
	Thu, 10 Dec 2026 15:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917453;
	bh=tyJSx4stgB2XFAXSKlL/nKyRy7CHL79TmHFdAAZ4C6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYNzmpYW90CIFAb6QN+sEMGFM7ZBexp79T+agCcckNRUY+Stb2BdBrVJRPOyDnMha
	 ZAzZee7MXWXhw9uxmODpo3rgiAWGGYerwAnLNco22IdJvK5NtrOpW7CKxYys2lv0/J
	 9UyRZEKGP86ICW2Lh4Nlh/eMlD9oz/c+ruDpLwWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yunye Zhao <yunye.zhao@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 228/443] virtio_blk: freeze the virtqueue layout at probe time
Date: Thu, 10 Dec 2026 14:37:11 +0100
Message-ID: <20261210134026.201174178@linuxfoundation.org>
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

From: Yunye Zhao <yunye.zhao@linux.alibaba.com>

[ Upstream commit d53c1a12ff1cfdb12770ddcfdf5603915d0ba0d8 ]

init_vq() reads the writable num_request_queues and poll_queues module
parameters both at probe and when recreating virtqueues after suspend
or reset. However, virtio-blk does not update the blk-mq hardware queue
count or queue maps on restore.

Increasing poll_queues can therefore remove the completion callback
from a virtqueue still used for interrupt-driven I/O, leaving requests
uncompleted. Reducing the effective request queue count through
num_request_queues can instead leave existing hardware contexts
indexing beyond the reallocated vblk->vqs array.

Determine the virtqueue count and the split between interrupt-driven
and polling queues once at probe, and reuse this layout when
recreating the virtqueues. Changes to these module parameters then
affect only subsequently probed devices.

Fixes: 0989c41bed96 ("virtio-blk: add num_request_queues module parameter")
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
Link: https://patch.msgid.link/20261102133740.88919-1-yunye.zhao@linux.alibaba.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Split the layout code out of init_vq() into a new virtblk_init_queue_layout() called from probe; the older callbacks/names and kmalloc_array() code in init_vq() stays as is. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/virtio_blk.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 7a543b675936f..f7dc70bba4d70 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -602,17 +602,13 @@ static void virtblk_config_changed(struct virtio_device *vdev)
 	queue_work(virtblk_wq, &vblk->config_work);
 }
 
-static int init_vq(struct virtio_blk *vblk)
+/* Keep the queue layout unchanged for the lifetime of the tag set. */
+static int virtblk_init_queue_layout(struct virtio_blk *vblk)
 {
-	int err;
-	unsigned short i;
-	vq_callback_t **callbacks;
-	const char **names;
-	struct virtqueue **vqs;
+	struct virtio_device *vdev = vblk->vdev;
 	unsigned short num_vqs;
 	unsigned short num_poll_vqs;
-	struct virtio_device *vdev = vblk->vdev;
-	struct irq_affinity desc = { 0, };
+	int err;
 
 	err = virtio_cread_feature(vdev, VIRTIO_BLK_F_MQ,
 				   struct virtio_blk_config, num_queues,
@@ -631,6 +627,7 @@ static int init_vq(struct virtio_blk *vblk)
 
 	num_poll_vqs = min_t(unsigned int, poll_queues, num_vqs - 1);
 
+	vblk->num_vqs = num_vqs;
 	vblk->io_queues[HCTX_TYPE_DEFAULT] = num_vqs - num_poll_vqs;
 	vblk->io_queues[HCTX_TYPE_READ] = 0;
 	vblk->io_queues[HCTX_TYPE_POLL] = num_poll_vqs;
@@ -640,6 +637,21 @@ static int init_vq(struct virtio_blk *vblk)
 				vblk->io_queues[HCTX_TYPE_READ],
 				vblk->io_queues[HCTX_TYPE_POLL]);
 
+	return 0;
+}
+
+static int init_vq(struct virtio_blk *vblk)
+{
+	int err;
+	unsigned short i;
+	vq_callback_t **callbacks;
+	const char **names;
+	struct virtqueue **vqs;
+	unsigned short num_vqs = vblk->num_vqs;
+	unsigned short num_poll_vqs = vblk->io_queues[HCTX_TYPE_POLL];
+	struct virtio_device *vdev = vblk->vdev;
+	struct irq_affinity desc = { 0, };
+
 	vblk->vqs = kmalloc_array(num_vqs, sizeof(*vblk->vqs), GFP_KERNEL);
 	if (!vblk->vqs)
 		return -ENOMEM;
@@ -697,7 +709,6 @@ static int init_vq(struct virtio_blk *vblk)
 		spin_lock_init(&vblk->vqs[i].lock);
 		vblk->vqs[i].vq = vqs[i];
 	}
-	vblk->num_vqs = num_vqs;
 
 out:
 	kfree(vqs);
@@ -961,6 +972,10 @@ static int virtblk_probe(struct virtio_device *vdev)
 
 	INIT_WORK(&vblk->config_work, virtblk_config_changed_work);
 
+	err = virtblk_init_queue_layout(vblk);
+	if (err)
+		goto out_free_vblk;
+
 	err = init_vq(vblk);
 	if (err)
 		goto out_free_vblk;
-- 
2.53.0



