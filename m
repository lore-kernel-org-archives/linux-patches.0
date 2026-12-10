Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913646;
	b=nYk8A9wJjM5XV4JioACN0/g6WyNj7PMbXH7T4KjsO5eJLtvxmDfUI/Dis4RovsP971Az
	 Y6w6+QgCt5vurwOf6oHMh+6GDs0mwox+cNOKSDA3Pmbj6dSvHy/Fudg5Xu4vtWrrK1fkt
	 SjQMyMfolKNKJ0IDqt4tfqBT3+InRaShIsbL04GHKmd6iWIxP/vFnviV9dlFALBOHexxW
	 LOpqdyQSQ5huCpcriEbqRHtsM7eyzU0z58ZbIHBK6AN/wUANJCYErX0Yg7d8fxXjYzHpZ
	 X+/rZAE1g/dfRzh3so5zzFwsdiVj9WBaz8kDSj+M5cjPZWLN/ytsBQfBNBQrcSOZ+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T7dakuVhAINu01SHKIcOayf3aOMlTt5xT+izWbVBawU=;
	b=GXT3R321utlNrptwlWrT69YSiGIg799lTq62SITX5G/qUVFkBCcKm2XCs3doL7b13rhP
	 7NcVVQT/Mg09N9p5xbp1HnPvYvYfJVrS2HWB9BZH7dY2sLPTbx3MNR2q0oXRDdaYMkvXx
	 c47KKVMlPaU+wNzGn1v6XUhRoLcphUTAYjSeyxMjvuH+CqhpINC7vgut47GEW9Ib0HjwJ
	 Zp5PgDuORc8KXM4k9IgxxUREf+THX5O9iknOUUorLFijeSnN8f32jDeTqFB5mwaxr3ice
	 +rA+nPMyOiMjegxts2Bi8VMRlnFASdBd/XpU3kCzToM5tlPnWYwkDrD1IHAPQLbIlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQbzqG57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C018C606A31A;
	Thu, 10 Dec 2026 14:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BQbzqG57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2326D1F00936;
	Thu, 10 Dec 2026 14:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913646;
	bh=T7dakuVhAINu01SHKIcOayf3aOMlTt5xT+izWbVBawU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BQbzqG579fw8RQEaBsB0XXn0LUt9Os8UfX1MjOQZjyapB1Nv3npSqoigcIA8Y+Ouf
	 srjYmXqP/hgx+AwcbvAm04ekGVGxu+XE+wVlnhtr2Kjy3qE2prqgajUNIkW4Y+zRNi
	 Uh9+PgVsZ6+PZSVt/YBqJEvTd3oZ533JV5uEcUGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 572/588] usb-storage: reject too small values in max_sectors_store()
Date: Thu, 10 Dec 2026 14:40:44 +0100
Message-ID: <20261210134046.377285832@linuxfoundation.org>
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
@@ -593,6 +593,10 @@ static ssize_t max_sectors_store(struct
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdev->request_queue);
+	if (ms < PAGE_SECTORS || ms < lim.logical_block_size >> SECTOR_SHIFT) {
+		queue_limits_cancel_update(sdev->request_queue);
+		return -EINVAL;
+	}
 	lim.max_hw_sectors = ms;
 	ret = queue_limits_commit_update_frozen(sdev->request_queue, &lim);
 	if (ret)


