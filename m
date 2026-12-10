Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914655;
	b=pPfc7jT/6jbdqng3KJ3NvjkhQyRlwvwbz88AVBvWlSZEhwEGjCqmlLPoHN4p2iiXVeUC
	 3nL7LyEmfDuqMVoI/Gf9UFXMvLK32tTe9WfJTnRPoCSO6c3iSqpKlCg/XWiD1+E9rGJZi
	 +GT+0s7HoH1R2wcCxTIxdtJeAzgXUjIwU1ceQm0d47amD4nNNEruSMdqUXcXSceNx4/6d
	 rQhE2OZmU0fV8v1ri7Isx397UdT4PUTPEtmEtwP+nVcYj2W99JjuSk49WIT81Pk9ff/7P
	 KZKhj6AnuAPtfxoo2TGILymtsPFhBaJSZpjczQluuGzvsg/lAQfgS+ddoD7dBzGRBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVXHNSvLGDX2U6XRHeLIjE3kfbiCJpsM1EOlUbBiRZw=;
	b=TJjCeMuc+YbXGrXncEcDMMtQRqA6SJnzYkeefWA5znFNr0/dtj83ujs0Uqs0yFLs2TDQ
	 FWqzh6ITeoPSg7HWEb4M58Dhd6Oc2ZO/CpKNxntAsJRYykiUjh9M6GpQnHFtKr5q+BzgC
	 jwd/uZ4iCcRKOCMLufOdTD6G7+g+neMCRaNf+QBpftgzCkK1lBzA//JKchMJ3RgSwAGqe
	 SkYHwROfGJNFqMJ90kocrAskG1HRhDJhlHRlT2rvAIGSsTM8C1X1il9i5fYTan4WkcBxA
	 /oU3ptAqwAO/odPWY0nHEzX2hGPuOq1dbJe0wOAvHC2QRkQYmu4xWgL2iwvwEJhZrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AI/902NJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7186C606A31A;
	Thu, 10 Dec 2026 14:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AI/902NJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCED61F00A04;
	Thu, 10 Dec 2026 14:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914655;
	bh=yVXHNSvLGDX2U6XRHeLIjE3kfbiCJpsM1EOlUbBiRZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AI/902NJhZImNdiUPRg7/8Q86Y8KC5RHW2UZXW4Y4pEfR031fmBFH1mj12h7KP4vJ
	 6zqpPfNKs9xN+lXOt3qBmjVcJofejrvxR1D79uja9GDuKaGCHrAv2g8PZR59JeXweM
	 4P22uKF1JVqSVNaKonf9Mf8CMIVV3NlUG0EU6hyI=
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
Subject: [PATCH 6.12 344/592] nvme-loop: delete the controller if a reset fails
Date: Thu, 10 Dec 2026 14:36:55 +0100
Message-ID: <20261210134041.109993246@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Omitted two upstream hunks (admin tag-set removal and extra unquiesce/remove in delete_ctrl_host) since this tree's admin-queue teardown already handles them, keeping only the nvme_uninit_ctrl() to nvme_delete_ctrl() swap. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/loop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index 890b9f86cda1c..b4d91ee84582d 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -485,7 +485,7 @@ static void nvme_loop_reset_ctrl_work(struct work_struct *work)
 	nvme_loop_destroy_admin_queue(ctrl);
 out_disable:
 	dev_warn(ctrl->ctrl.device, "Removing after reset failure\n");
-	nvme_uninit_ctrl(&ctrl->ctrl);
+	nvme_delete_ctrl(&ctrl->ctrl);
 }
 
 static const struct nvme_ctrl_ops nvme_loop_ctrl_ops = {
-- 
2.53.0



