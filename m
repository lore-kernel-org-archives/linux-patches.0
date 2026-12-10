Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917653;
	b=VpqE4kZnP70Rs1FM6N/SIlKfo+HteKmBAUcDCkpgJ0X+kYn6oa+MjvJJon0Unz/JuN2o
	 GEeGreGGEjiye24O2f943a1vqErzQp6dW7NLlQLa0bkrgaB2gIkAW+AMDFOxOyDUlvrCc
	 hHdJMlj3cuiK/CVcDa9N/8zlDpnv3GkSY3GXyg1NCV70lZZJM7WyP/Jg+2aeNDbPXyb06
	 hT7twMwe3Lmwd7JenPxEg9sV2gQCOxdj3B4hUH6mzVkA5sGDhdWcV2+6nTfx/glVXeuhJ
	 g2mgqFDaTH8G7rhvKyjpdAoS3OAEZcPCxEM6TPNCfH5glGr1qWYs7aFlTdTRhlCH+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVHAxC+e/eTty29OuSqVenolDpoGHkQ01kG+bJXuuOY=;
	b=IgCB1zstTJdqLqK1gx4A4dK18vn3/E0kcag7XNmyLO6O2y5vzsRNWqKMsFUMfnl/DEPN
	 11lQ8ByvC1Ph2pGRuF8qPt+crZm530YYXQnR726b/C58xn8RkjO63i5zC9za31hRoOKqp
	 s6WHWjLoWWycr90hplbz1rUYQXS9Nx7FDrRyQeA62CWfKoIRFNv/1iOqycxmigpPyluhe
	 Oqxq2o8uU097d1TDXnKDcLsbuAzuzQA7NpCeFbThPiAztPePD0SvxdcpThP5Hkga45e9q
	 hKLQqupbcGID36E78WaK0ctHS27rDRYtSsjV4NhzPyP1DIx3FensasklXXkMEd1fTfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iKCjybcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8F9606A327;
	Thu, 10 Dec 2026 15:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iKCjybcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7031F00A04;
	Thu, 10 Dec 2026 15:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917653;
	bh=NVHAxC+e/eTty29OuSqVenolDpoGHkQ01kG+bJXuuOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iKCjybcNeGYAe+BG0LOeLmVorSAChhPHFizyN25VfBsD036OQGdj1T2cTBinKb7FT
	 5Uq0TMxYcKu/pZU20BFvBuUAErdv1HK3YFVTG0DStkuqo08s3G2HqV4DMPKarrpQJd
	 NkvN2KTxbbuO54NWQ4ZfzVMjZthxXrTJX0eQLERs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Cheng Yongkang <teel4res@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 305/443] btrfs: remove devid kobject when deleting a missing device
Date: Thu, 10 Dec 2026 14:38:28 +0100
Message-ID: <20261210134028.215813455@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

[ Upstream commit 9383a7fdcb27142d97e65fc76f28475018980b35 ]

btrfs_rm_device() removes the sysfs device entry only when
device->bdev_file is non-NULL.  A missing device (created by
add_missing_dev() for an absent disk) has bdev_file == NULL, but
btrfs_sysfs_add_device() still registers its devid kobject under
/sys/fs/btrfs/<uuid>/devinfo/<devid>.

When such a device is deleted, btrfs_free_device() frees the
btrfs_device while the devid kobject remains registered.  The kobject is
embedded in the freed btrfs_device and its show functions use
container_of() to reach it, so reading any devinfo attribute is a
use-after-free:

  BUG: KASAN: slab-use-after-free in sysfs_kf_seq_show+0x157/0x490
  Read of size 8 at addr ffff88801d8172a8 by task poc/9385
  ...
  Freed by task 9385:
   kfree
   btrfs_rm_device+0x11ee/0x17b0
   btrfs_ioctl_rm_dev+0x265/0x400
  Allocated by task 9390:
   btrfs_alloc_device+0x7e/0x400
   device_list_add
   btrfs_scan_one_device
   btrfs_control_ioctl

The freed object is kmalloc-1k and the faulting access is 680 bytes
inside it (offsetof(struct btrfs_device, devid_kobj) = 640 plus
offsetof(struct kobject, ktype) = 40), confirming the embedded
devid_kobj.

btrfs_sysfs_remove_device() already skips the block-device link when
device->bdev is NULL and only touches the devid kobject when it is
initialized.  Call it for missing devices too.

Fixes: 668e48af7a94 ("btrfs: sysfs, add devid/dev_state kobject and device attributes")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Assisted-by: LLM
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Replaced device->bdev_file with device->bdev in btrfs_rm_device(), since this tree predates the bdev_file conversion; the rest matches upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/volumes.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 2ce649351e769..ec03d020206af 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2382,11 +2382,11 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 
 	btrfs_assign_next_active_device(device, NULL);
 
-	if (device->bdev) {
+	if (device->bdev)
 		cur_devices->open_devices--;
-		/* remove sysfs entry */
-		btrfs_sysfs_remove_device(device);
-	}
+
+	/* Remove sysfs entry, including for a missing device. */
+	btrfs_sysfs_remove_device(device);
 
 	num_devices = btrfs_super_num_devices(fs_info->super_copy) - 1;
 	btrfs_set_super_num_devices(fs_info->super_copy, num_devices);
-- 
2.53.0



