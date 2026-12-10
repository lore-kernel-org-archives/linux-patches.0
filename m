Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915308;
	b=I9sC9V/pXXYi8C9Rus3dkcaPguNG/da+nrGE41+zip4UOvo9HjA5WrzJ4ojkuxHqY6Il
	 hWE3HYZTC7vN3AC+8bnmrCVZ57Zb2XhWN0SFNRbNlBgmuvfG8vV/ZTG7k9f28A59SW2Fz
	 D5KYnT5IZm3CkJZKV/JIHbsybALMdCx7sMHVXh+vZyabEYNfUYWoxtUhNMknsculALVlV
	 Jhs//ZYEi5tVLBmP67vo0m23s5ecW0DGy2rqzcYRfNVZ/eauys5MvrqFIBHN7+3yawtio
	 aNgs+47a1taurJTOraJ85C/B7D7BS06Bc+Daac2GwJ6zT+IPb52DbwZ4qSpXJxZg+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4GUl49oW3ly9+whNI849J49zHGgP8R55B80qFmKBwa4=;
	b=TvMbelsHM9gDYPnX69sfsNqT9tEJwwLh/RZRpk3CRwvqO+DHSgGk13CFffmbCq3JASvd
	 uD5l3ozUaiirMOUOJ2UUpyrLZiDGKQVGpsPviANPqWucmwA+63HXT3qsiW3zTxSGgXods
	 h1ntk5FyQcuDzfjHi1SsrzuR4676OnLMS/Zwg3upKeABcCQjIKXOp+/TvrCJyA3YTQ1Dt
	 J3jKcOnxaUNRcwZCkSA6q9QUGPnqGR/v3sc2GwrG37J1me20PZRXa60eT5HqCkQNL4CXv
	 mVJ6Zbt116CWVNWB9DbX1FuvsjIyclHPrYiGOZHOeWUdozO67sak0TbLqwQJrL3UXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ghWxbFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C8F606A31A;
	Thu, 10 Dec 2026 15:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ghWxbFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF141F0092B;
	Thu, 10 Dec 2026 15:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915308;
	bh=4GUl49oW3ly9+whNI849J49zHGgP8R55B80qFmKBwa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2ghWxbFW50D9EgtvgEhm79OxJXIjrhgVcxs3vUIdVt9fn6VuDf/XhojW5KkCwGxxl
	 M51fA0k16F4M0Se+unaeiW0FDJSjSOGJiqSnHSs6VRAXVhg18eGU0ECY/lTqM3y5KQ
	 z/+V/FTa3ys3xS2PTz/N+jW4IHiYpnDANKTN3yZo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 577/592] usb-storage: reject too small values in max_sectors_store()
Date: Thu, 10 Dec 2026 14:40:48 +0100
Message-ID: <20261210134046.757678655@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit e0d798033b357be40bb9dd20d3e9548751b86826 upstream.

Writing a value that is smaller than a page worth of sectors, or
smaller than one logical block, to
/sys/class/scsi_device/.../device/max_sectors passes an invalid
max_hw_sectors to queue_limits_commit_update_frozen().  The block layer
requires max_hw_sectors to cover at least one page and at least one
logical block, and treats a smaller value as a driver bug:

 WARNING: block/blk-settings.c:389 at blk_validate_limits+0xeb9/0x14b0
 Call Trace:
  queue_limits_commit_update
  queue_limits_commit_update_frozen
  max_sectors_store
  dev_attr_store
  sysfs_kf_write

Before commit 70a7949335e5 ("scsi: usb-storage: Switch to using
->device_configure") the store called blk_queue_max_hw_sectors(), which
silently raised values below PAGE_SECTORS to that minimum.  The
conversion to the queue_limits API lost the clamping, so a single sysfs
write from user space can now trigger the warning.

Reject such values with -EINVAL on the limits snapshot returned by
queue_limits_start_update(), cancelling the update.  This keeps the
return value for values below a page unchanged, as the block layer
already returned -EINVAL for them, and also rejects zero, which
blk_validate_limits() would otherwise replace with BLK_SAFE_MAX_SECTORS
without the user asking for it.  Checking the logical block size as
well covers devices that report a block size larger than a page, where
a value above PAGE_SECTORS can still be smaller than one logical block.

Fixes: 70a7949335e5 ("scsi: usb-storage: Switch to using ->device_configure")
Cc: stable <stable@kernel.org>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261116163946.2502-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/scsiglue.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/storage/scsiglue.c
+++ b/drivers/usb/storage/scsiglue.c
@@ -594,6 +594,10 @@ static ssize_t max_sectors_store(struct
 
 	blk_mq_freeze_queue(sdev->request_queue);
 	lim = queue_limits_start_update(sdev->request_queue);
+	if (ms < PAGE_SECTORS || ms < lim.logical_block_size >> SECTOR_SHIFT) {
+		queue_limits_cancel_update(sdev->request_queue);
+		return -EINVAL;
+	}
 	lim.max_hw_sectors = ms;
 	ret = queue_limits_commit_update(sdev->request_queue, &lim);
 	blk_mq_unfreeze_queue(sdev->request_queue);


