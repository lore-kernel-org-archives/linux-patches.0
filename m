Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432974;
	b=EB1XgL+zPN/CUs6AHdbp0RzZGpSs6PI9xj/WzzthRH7PxeVnaNxkhcJAeCnnec/vGTeI
	 PgVPVz6jndW8NufCsgbSZzC/rz2rCiSOCQlVlTXNGNhm/9pFr1zfg3oWUq8iyvoxgUPv0
	 TGh4xtQ21mjpOvb/2bQqLtNrhZxzGDcsIua8iIm1Tij09IrrNZHoRtUolBPZlP5HEcn34
	 Z5YvadlJ1Je8A6G7KMO7V3IcwkoPnJ4IqlTNmHCYvDue4v/MhyZy1mKIoUb2DjnsQoYnD
	 AO5I0EMNXykY4aUaklSrRAh7Es68f1ce/0C5qcNU2EWx3xqM/p9AJcsAVH3V/zLG6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fpN/UtCAhEEGbhTnhtKJj4CTQoCZ5ssW4BraW/+IhuY=;
	b=B+kDxPPylskJCBM0Hna7O+5/BxWTVVxeXqtuL/H5dwG6M7U8yhaYMQNtlGcCe25ZGWfS
	 zOHrcu6ktce49B00048RwaA8UyWJPYxfFlzf1FAC+/pqCbhnLaD3U4rEdfdAvFByQgnTH
	 2ndQW6tEulPcqeVzUGMwWk11bjkfru9Kg+W0+YGCZ+ES1wPh4je5aypT6a0l27FcgwaNj
	 7RvBFwIhLeP1xYFrBKjzlp00TKaiNzYkO7RDsQ87OyJfpSxrPcXRfAsNmY5E3txREyuCa
	 9nkuyaJhg362jlFhfaNcAZmY49tuUdbFDpcLDRr9VST87amusWAQJEfyT6aIlH1kuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QJjIJxHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F42606A326;
	Wed, 16 Dec 2026 14:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QJjIJxHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211DF1F01566;
	Wed, 16 Dec 2026 14:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432974;
	bh=fpN/UtCAhEEGbhTnhtKJj4CTQoCZ5ssW4BraW/+IhuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJjIJxHbdYpFYKuTy/Wc/Qj7KfANYXiK0zfFXQ+CSrEHVHLyTSoC5lDfIio4CFd7P
	 +TmxGx3GMkjwV+GP3bkcFNS9rgGSmqNmRlEm9LBV1kPNrHzSk4vfGaY/+19FjBrT6D
	 7nXLTyTTouWvyyGGXLoKT+XwQ7YxO2FYXz5iY5II=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gou Hao <gouhao@uniontech.com>,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0041/1124] erofs: reject turning inode_share on during remount
Date: Wed, 16 Dec 2026 15:36:22 +0100
Message-ID: <20261216145343.719621905@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gou Hao <gouhao@uniontech.com>

[ Upstream commit c1639ff1e7ab79ead8bfad51b1aeb94f7b1e3092 ]

The inode_share and domain_id constraint is validated when a
superblock is initialized, but remount replaces the live mount options
with a newly parsed option set without rechecking it.

Therefore a filesystem mounted without domain_id can enable inode_share
by remount.  For an image with ishare xattrs, the next lookup of a
regular file then passes a NULL domain_id to
erofs_xattr_fill_inode_fingerprint() and crashes.

Since domain_id cannot be changed by remount, reject turning inode_share
on during remount.

Reproducer:

 mkfs.erofs --xattr-inode-digest=erofs.fingerprint.v1 img  man/
 mount img t
 mount -o remount,inode_share t
 ls t/

Full crash log:

 erofs (device loop0): mounted with root inode @ nid 37.
 BUG: kernel NULL pointer dereference, address: 0000000000000000
 ..
 CPU: 4 UID: 0 PID: 4446 Comm: ls Kdump: loaded Not tainted 7.3.0-erofs #2 PREEMPTLAZY
 Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
 RIP: 0010:strlen+0x0/0x20
 ...
 Call Trace:
  <TASK>
  erofs_xattr_fill_inode_fingerprint+0x95/0x150 [erofs]
  erofs_ishare_fill_inode+0x75/0x260 [erofs]
  erofs_fill_inode+0x12e/0x190 [erofs]
  erofs_iget+0x85/0xc0 [erofs]
  erofs_lookup+0xe6/0xf0 [erofs]
  __lookup_slow+0x5b/0x100
  lookup_slow+0x39/0x60
  path_lookupat+0x19b/0x2a0
  filename_lookup+0xf0/0x200
  ? filldir64+0x38/0x190
  vfs_statx+0x7d/0x150
  do_statx+0x66/0xb0
  __x64_sys_statx+0x64/0xd0
  do_syscall_64+0x8d/0x460
  entry_SYSCALL_64_after_hwframe+0x76/0x7e

Fixes: 5ef3208e3be5 ("erofs: introduce the page cache share feature")
Signed-off-by: Gou Hao <gouhao@uniontech.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Reviewed-by: Chao Yu <chao@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e92a7fa90ae34..c2c652522fade 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -906,6 +906,11 @@ static int erofs_fc_reconfigure(struct fs_context *fc)
 	if (test_opt(&sbi->opt, SUPERBLOCK_SHARE))
 		return -EBUSY;
 
+	/* Enabling inode sharing by remount is not supported.  */
+	if (test_opt(&new_sbi->opt, INODE_SHARE) &&
+	    !test_opt(&sbi->opt, INODE_SHARE))
+		return -EBUSY;
+
 	if (new_sbi->domain_id)
 		erofs_info(sb, "ignoring reconfiguration for domain_id.");
 
-- 
2.53.0



