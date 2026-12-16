Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432835;
	b=Ez7Bh2et2Kjz3oR+1DvPBIgvaZKBL3GsOuDLSpsbvgRMJXQsKFLTi4FZ7YC8tjpInTNc
	 ULPyXHrWCXsGwR9IDoTnPRsWp1MKJ278aBYefQFQVBKkL2dMn6uNBCTRZAP05DlMy2xAh
	 8RIGL8XxZXIp9UZobKleFKd9GSDNqVMpf86/GaWkp2ChFEr+mXn4mKeHB23UWz9otVx31
	 f3Y9T30zgtdg+eTeLdFu+FDHha9Ty7xDYZVDG5CHkaZ1ZE4tWcVQcYiAtS0UNN7HtoKvr
	 IAzRAI4OvJVpsbt8kstxtEfxhSYS5sFM6kTunPohPJ9yYNPTQNLmGBYB+AG9oAfWo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I+GbjhjrDRkaJpL8vQo2tHwhDBb1WkoGAMJhgtkI7cM=;
	b=Y3ZotZTyR0L6aQNRlGHVNsiziMWHfl4HcPK7GkvhUJepkyx7JPROB0k92cC4jtpn2bpX
	 Et5Ii7s0UZ6wCTzvU/f7BR5LcsxkHKpSOAlfyTE8MPjYVjfF3u669DWtvO4E3CVVgM9Jk
	 vNa3dsylDLSxSpX/+Ymf//yY9lQ887zbQvDWkKORDl38rPi6v/y4uKe19eElt+e7t9bJe
	 mrCBVQIGRiMoZJM6YjhpI8a7MR7ncPXK/X8I9oe+2G9ymbKXQg2mntqGv9q/2hxiUQnYX
	 p79LFY2oCSsF/GrbC8W5zNzLYBFOt47KS+hCVbaV2bKyBCnsvXgkD3X7IBZGl/Sfj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cI3VolZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2DB606A31D;
	Wed, 16 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cI3VolZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A18A1F00936;
	Wed, 16 Dec 2026 14:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432835;
	bh=I+GbjhjrDRkaJpL8vQo2tHwhDBb1WkoGAMJhgtkI7cM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cI3VolZBs4t7htM6QnSfZO0mCCekkfUuia5nTC0kUobavzDaVHlOZFedkELVkIB83
	 ZSfL2hsvnJ1lSyeroPvpf7WQIjnRw56rnW6vBRGw1TGmnB3pWxddRzKDVeafPBT2vT
	 8jTLb41UNZ7NadvnCNJeebAe9dZd5YIBrQ1MA0jQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dietrich Heise <dietrich.heise@rnd.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 001/540] btrfs: fix NULL pointer dereference in btrfs_read_merkle_tree_page()
Date: Wed, 16 Dec 2026 15:44:18 +0100
Message-ID: <20261216145246.091236952@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Dietrich Heise <dietrich.heise@rnd.de>

Commit 984b5e4fe3c0 ("btrfs: convert btrfs_read_merkle_tree_page() to
use a folio"), upstream commit 06ed09351b67, was backported to 6.1.y as
a Stable-dep-of fdf56b9d03d4 ("btrfs: refactor read_key_bytes() to
remove the dest_folio parameter").

The upstream commit expects __filemap_get_folio() to return an ERR_PTR
when no folio is found. That behaviour came in v6.4 with 66dabbb65d67
("mm: return an ERR_PTR from __filemap_get_folio"). In 6.1.y,
__filemap_get_folio() still returns NULL. As a result, the
"if (!IS_ERR(folio))" check passes with folio == NULL, and
folio_test_uptodate() dereferences a NULL pointer. This happens on every
first read of a Merkle tree page, so FS_IOC_ENABLE_VERITY on btrfs
always oopses:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:btrfs_read_merkle_tree_page+0x7f/0x370 [btrfs]
  Call Trace:
   enable_verity+0x4e4/0xa80
   fsverity_ioctl_enable+0x140/0x1a0
   btrfs_ioctl+0x177f/0x2690 [btrfs]
   __x64_sys_ioctl+0x90/0xd0
   do_syscall_64+0x5d/0xb0

containerd v2 enables fs-verity on every blob it commits to its content
store, so on btrfs every image pull hangs after the oops.

Reproducer:

  truncate -s 2G bt.img && mkfs.btrfs bt.img && mount -o loop bt.img /mnt
  dd if=/dev/urandom of=/mnt/f bs=1M count=4
  fsverity enable /mnt/f

Check for NULL instead, matching the 6.1.y semantics of
__filemap_get_folio().

This fix applies only to 6.1.y; mainline is not affected.

Fixes: 984b5e4fe3c0 ("btrfs: convert btrfs_read_merkle_tree_page() to use a folio")
Link: https://bugs.debian.org/1156911
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Dietrich Heise <dietrich.heise@rnd.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/verity.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index b2efb1693a04e..428e035ac0547 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -716,7 +716,7 @@ static struct page *btrfs_read_merkle_tree_page(struct inode *inode,
 	index += merkle_pos >> PAGE_SHIFT;
 again:
 	folio = __filemap_get_folio(inode->i_mapping, index, FGP_ACCESSED, 0);
-	if (!IS_ERR(folio)) {
+	if (folio) {
 		if (folio_test_uptodate(folio))
 			goto out;
 
-- 
2.53.0



