Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917738;
	b=NH48H57sKXPgmUUxYufCCMcdJ5PgJFHow4x5JRYb/Rxm7mAa3Vn2C71qgN6iSvUE6PN4
	 6uB3/lAJUEZdtH7+BUdF8DoLVVk490w752OCJii+VZAvw07rWF+/78mkhqPAedQSzJBwl
	 T7scxu348HpRzDY63lPibjY7klNve/JVe5VbDBEymYLXWCrUAorBIuKF/rH6ZBDJHCSnx
	 +MVZlErx1AOEVT9kCEOk93kCHaL6cuxVBzZZkE3DRLkI4dCAi1eYzeg+GrlPQOLHBxZyK
	 5roQhlfvIFvN2V6sig8cDXDTQC35mQ4a1+OrpN4PM9NR0PMpTEzI3lhIUcy9A9Bd+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+KNzdG+MV50fU3/tRdjBq8U+sZ44LkMZpMHs99BpVTM=;
	b=0MrFQfpckwrQK8S98jhF/wzZ/09uMPpvBYIBYfyfmQ2PQfhUL5ff8jHLVloAPgXVWHtr
	 5txFMlRUpp1Nhzd9LSrts8dRAAagfHDXADbSagVoUTPt0PBYkui5hB1/mFuOdoqvCNBop
	 QLovbS65SlzAHerkX2dFcgHNsaUjDRqrOkuyBW/Gjzw5NpeDAF+RWpHi0KTK/fdgDfOxD
	 4Xq+Idu6NpW1ln1ge+g2AnNcDamDFPUUwlOo1spnZsbVdl1TLXnENrGm3mC4/oqFN8jjZ
	 43KzMOJoITKwXyC0BWgF6DCMr0nFiPNTAXvwyzTPicWHgAuNtg5QgcQDgwBfPuSiqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0NmNuRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E728606A31D;
	Thu, 10 Dec 2026 15:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0NmNuRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79ECD1F0092B;
	Thu, 10 Dec 2026 15:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917738;
	bh=+KNzdG+MV50fU3/tRdjBq8U+sZ44LkMZpMHs99BpVTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0NmNuRc9X1WqPJoAzyhnr5U7lvJ/Z1c2h5TwuHPZhUH7Z985vVEG+Sqa6SRsFbnB
	 hmn/x/oBTXb63j/CqAK5P4HNWLPnIuv/+lfTkdSa9b0FY/tHLSF6pxKeM501/pg9EU
	 R9eBYizZN6gW9CQik5QZhrflx0SdH7Wb3p7hLqnU=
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
Subject: [PATCH 6.1 336/443] nvme-loop: delete the controller if a reset fails
Date: Thu, 10 Dec 2026 14:38:59 +0100
Message-ID: <20261210134029.038582785@linuxfoundation.org>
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
[ sashal: Added a live-flag check to admin queue shutdown because reset teardown can already have freed the tag set. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/loop.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index 45686bf04ef7f..e6fa22728eb5c 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -264,6 +264,7 @@ static void nvme_loop_destroy_admin_queue(struct nvme_loop_ctrl *ctrl)
 {
 	if (!test_and_clear_bit(NVME_LOOP_Q_LIVE, &ctrl->queues[0].flags))
 		return;
+	nvme_start_admin_queue(&ctrl->ctrl);
 	nvmet_sq_destroy(&ctrl->queues[0].nvme_sq);
 	nvme_remove_admin_tag_set(&ctrl->ctrl);
 }
@@ -398,6 +399,8 @@ static void nvme_loop_shutdown_ctrl(struct nvme_loop_ctrl *ctrl)
 		nvme_loop_destroy_io_queues(ctrl);
 	}
 
+	if (!test_bit(NVME_LOOP_Q_LIVE, &ctrl->queues[0].flags))
+		return;
 	nvme_stop_admin_queue(&ctrl->ctrl);
 	if (ctrl->ctrl.state == NVME_CTRL_LIVE)
 		nvme_shutdown_ctrl(&ctrl->ctrl);
@@ -468,7 +471,8 @@ static void nvme_loop_reset_ctrl_work(struct work_struct *work)
 	nvme_loop_destroy_admin_queue(ctrl);
 out_disable:
 	dev_warn(ctrl->ctrl.device, "Removing after reset failure\n");
-	nvme_uninit_ctrl(&ctrl->ctrl);
+	nvme_delete_ctrl(&ctrl->ctrl);
+	nvme_start_queues(&ctrl->ctrl);
 }
 
 static const struct nvme_ctrl_ops nvme_loop_ctrl_ops = {
-- 
2.53.0



