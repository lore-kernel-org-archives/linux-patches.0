Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916251;
	b=ndW9OZgi2k+p1sw4YBep6Ho1dfJs3V7PCa+HYE6HwGla/Ar/ybBbOO0zA5Ag5M0ga+8T
	 SGyi6pVXL6qipN72h5ftB9/8yYXO1zAgJHZxgGIFH82TNcmVXPOfuEfv1rtS19qXlWikF
	 sZk6ylJeVhEACYVcGEWGCOC2NudTURlp7gFO25MgoADGPZkT6eyRs8kCcUzos58E37ZET
	 tu+qFy0QZ7S2HKSgXCUNUXcNSfzJnbzetxwvKslFsnQkzdSMvEuWDDv8nQnsRWGMTRG2f
	 e3LUxztFXbSpHg8LUwhdBN5fcEX4Uky2KNv3zQb8sO9QnRKZ167Ajr0g/DdAEfiPk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tVVJSX1hVBGpotVh5pqhVjyhlABwqIY6k+LIv21xh3s=;
	b=woDzNV8POXGyXx+XUvDytuvVPLfUEWhG3gDlXDoUY8qKV9fKDOER1sZd7KY7SKr55/m5
	 nGfpDeJ9H8SF6Iqc7p8SRLeBZQEQt7z7Yju4K13xyZODM2V+RbwAZ/FRX9xJb8u+JJvDc
	 ibwApn8VGI5PL5AS5EQCV4pL18wNYsiOdJyqa4LjErZC4QJR1OWgaT1qgIHKG8f30ZTIo
	 sDdX25T3f091EYo7U/DvrOf6gO8YP0I3pvdAQ8bogLbP6821gNoUu9JheXQ94tcRnqBBJ
	 4rI6pspGHABI2jmCQeHX/yo4GbA+PERlMYPhQo92G3ofCWXgApPP9rV8eq0yX6kO0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XNQfab4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2D7606A31D;
	Thu, 10 Dec 2026 15:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XNQfab4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332821F0092B;
	Thu, 10 Dec 2026 15:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916251;
	bh=tVVJSX1hVBGpotVh5pqhVjyhlABwqIY6k+LIv21xh3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XNQfab4IDyVrr6+GoZV1ZjBLDK8nhmC8eC9t8WBkY5tgXqYspLLV5KY5JK9PzMNLE
	 Vv6ZHzaqGuV35ixy1xq3BzZqcU1KJHFFHGXSa7ZnEAz8krLY7mxC5At+OVanCkXCIK
	 gX0aDesz28FU0GnwM6+FW1A2y2hSrR32y1uaQqZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 273/502] nvme-loop: delete the controller if a reset fails
Date: Thu, 10 Dec 2026 14:37:01 +0100
Message-ID: <20261210134030.427792044@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit bc2170d365861d29dce20f982093873baad09804 ]

If the reconnect of a reset fails, nvme_loop_reset_ctrl_work() tears the
controller down by hand with nvme_uninit_ctrl(). Since that was split
from nvme_stop_ctrl() it no longer removes the namespaces, which hold
references to the controller. A reset while the target no longer accepts
the host (allow_any_host 0) is enough to get there: a sysfs reset hangs
in kernfs_drain(), an ioctl reset leaves a controller stuck in
CONNECTING with its block devices, the cntlid can't be reused, and
module unload deletes the controller a second time and hits a
use-after-free.

Do what the other fabrics drivers do and call nvme_delete_ctrl(). The
delete path quiesces the admin queue and only unquiesces it if the queue
is live, which it isn't after a failed reset, so unquiesce it
unconditionally before destroying it so a stuck request can't block the
freeze.

Fixes: d09f2b45f346 ("nvme: split nvme_uninit_ctrl into stop and uninit")
Cc: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Chaitanya Kulkarni <kch@nvidia.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Added an NVME_LOOP_Q_LIVE check to skip admin queue shutdown when reset cleanup has already freed the tag set. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/loop.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index fafe277236fe1..286cde25a3bfc 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -411,6 +411,9 @@ static void nvme_loop_shutdown_ctrl(struct nvme_loop_ctrl *ctrl)
 		nvme_loop_destroy_io_queues(ctrl);
 	}
 
+	/* A failed reset may already have destroyed the admin tag set. */
+	if (!test_bit(NVME_LOOP_Q_LIVE, &ctrl->queues[0].flags))
+		return;
 	nvme_quiesce_admin_queue(&ctrl->ctrl);
 	if (ctrl->ctrl.state == NVME_CTRL_LIVE)
 		nvme_disable_ctrl(&ctrl->ctrl, true);
@@ -481,7 +484,7 @@ static void nvme_loop_reset_ctrl_work(struct work_struct *work)
 	nvme_loop_destroy_admin_queue(ctrl);
 out_disable:
 	dev_warn(ctrl->ctrl.device, "Removing after reset failure\n");
-	nvme_uninit_ctrl(&ctrl->ctrl);
+	nvme_delete_ctrl(&ctrl->ctrl);
 }
 
 static const struct nvme_ctrl_ops nvme_loop_ctrl_ops = {
-- 
2.53.0



