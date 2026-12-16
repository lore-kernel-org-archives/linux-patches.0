Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440644;
	b=kRFTJ58e1L/8uvCvDE0QP0fzTXGyQKo3wJiIXIoSzPtiz0VggGCPifXxWgBSkNwFNm6G
	 swn8sIGwLCennYsrWa/2YqaVlrC+rypsVFINp6eIRtYUFgwOvhO/WvPUvEVxCNNkZgi6k
	 avYXEV8ru46xKYBuFISZebxgoG4FedQZbCWbAsJ50n+gKu2yr31W8lCoQQT2r1q2f0NCO
	 t8cWQrl/rSVqz5v+ETdROaARVrc1Im7I6xCdHVVyDT4tS/SQGQaJRhmvbVG+CBk99Pc9M
	 zGLtR2k6oMkZ2+nbbQXqBoBi1FiqfLS38+WLNrZkWdNhzrlbH2lGfLHHk6qSD4cyvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubpu+jjYCOGWHsy8DjIhxRQclnyIom9Knev8sZYd6YU=;
	b=KGGapDcDvIXEy27y3XCHBi8JHPomI5+ossuX1X/1FPjvyzzP996BVAj5GNw2Go8Xzh+R
	 +8O8atTN5imLrDCfBtX5zpU/gCEi84689QYgLoeNHu1uv6aoi1bfItaOMwqs0LNfN1smK
	 xhcSYwuFE0medPaaLfUdZY4uOt5L+xB4BL9BZjjtuTSjbXLRc+BPmDuq0lPZ7IDlq09c/
	 NWoqjRUHFQ+RBtCS4UdZQbBUIvSRvaqZmbPQhwXGts2JG0+b5kjGeR6UyaeQSkOQpQsyg
	 Vg1eLZsQRy/6fJPnN0R5z+0gozbogRxJkx9MvZ8LeoHo0uWZaqpzLtqL8/eBuakP2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qclTPuE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C98606A321;
	Wed, 16 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qclTPuE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4244B1F01562;
	Wed, 16 Dec 2026 17:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440643;
	bh=ubpu+jjYCOGWHsy8DjIhxRQclnyIom9Knev8sZYd6YU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qclTPuE2G2f3EUIXo5yH7I02zX5aCfYoZWl+Z9fGoblclsqrhFaVtipx4EkL86fVW
	 ZXsEMIgBFRu+V+xo/3f53R+z4PXeZoL3ARMQ8K+FWQVdrKt6TgHMhnmRA5h3lnutiP
	 15UklubWO9fzdKe8i4Tg4UKjNsRK0Hba2fTMRJl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Zou <zoutao@linux.alibaba.com>,
	Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 102/747] scsi: target: tcmu: Fix inode use-after-free in global data block pool
Date: Wed, 16 Dec 2026 15:42:52 +0100
Message-ID: <20261216145308.422949300@linuxfoundation.org>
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

From: Tao Zou <zoutao@linux.alibaba.com>

[ Upstream commit bcb67621a580ad3850ed47d953bdd93576e67c11 ]

tcmu_open() stores the character device inode in udev->inode, but
tcmu_release() does not clear it.  If tcmu-runner exits while the LIO
configuration remains, delayed global data-block reclaim can later
dereference the stale inode in unmap_mapping_range() after the VFS has
freed it.

The open file and its VMAs already keep the inode alive while mappings
exist, so no additional inode reference is needed.  Protect the pointer
with cmdr_lock, clear it in tcmu_release(), and skip only the mapping
invalidation after the final close.  Block reclamation still runs.

Fixes: b6df4b79a551 ("tcmu: Add global data block pool support")
Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>
Link: https://patch.msgid.link/20261128132934.11219-2-zoutao@linux.alibaba.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/target/target_core_user.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 6b9adab3d11ee..7c83dec6f3e4a 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1950,7 +1950,9 @@ static int tcmu_open(struct uio_info *info, struct inode *inode)
 	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
 		return -EBUSY;
 
+	mutex_lock(&udev->cmdr_lock);
 	udev->inode = inode;
+	mutex_unlock(&udev->cmdr_lock);
 
 	pr_debug("open\n");
 
@@ -1991,6 +1993,7 @@ static int tcmu_release(struct uio_info *info, struct inode *inode)
 	if (freed && list_empty(&udev->tmr_queue))
 		run_qfull_queue(udev, false);
 
+	udev->inode = NULL;
 	mutex_unlock(&udev->cmdr_lock);
 
 	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
@@ -3249,7 +3252,9 @@ static void find_free_blocks(void)
 
 		/* Here will truncate the data area from off */
 		off = udev->data_off + (loff_t)start * udev->data_blk_size;
-		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
+		/* All VMAs are closed before the last fput calls tcmu_release(). */
+		if (udev->inode)
+			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
 
 		mutex_unlock(&udev->cmdr_lock);
 
-- 
2.53.0



