Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436638;
	b=jNcx+0+POh09hNIl4Ykqgq7tA3Z3oFODzj1ddqrm0d8AE4LEv/1NmtHBDz5CeF219GLb
	 4YQoOf13Ji2k8pdQa/shTa+4X/s8zvZ0vSaPf2vVg8E554yroBtWdye3Fan5Hd0vgC1p8
	 RILaC7j8HmdGdBaA5SZbiXR1S/UylqiddMDSm6VIInsMIKJ2n6b/LzUQZkkcLHVg65cDy
	 tSaLE6jY75tpt4npjyIgR+rBMqGwY0Qjtxe+ZOVlc19QvRMhhDgu09dy1wniloNqo2KCJ
	 AyKXztKnGZoCf1ZaKpKmpzTLd70uG452iqNUSmOitPmHlcmRgz6g3LmUO7XMd7SGkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SL8QteZVgVYMTkVQyxh2dBvv5Wt6KjnfT4PaEbnwTM=;
	b=iXvPnAaPEh/ic0g39lVB9/lOQHBUK9ZdGC/OlmIPo8FoaUX8hMV4WZ5hWhrd71l79SQq
	 nrzLeMi9h4fNaDvbJ3ftZi5Iq4ogtx9dn9U3YPwU15qHOi7nKFGFy2AP5LSwoL/vNl9eK
	 nWbEZKyGwHaF4S+ETcKtnJN+ehW0DBC7lke59/NByDCWPg04tqoq0hAf7wPMTjeLTD8aL
	 +rEOwR+CCPyC6v5wxujXcB6gN2PjB8dYMcCjK/0HQWY6kYqPZiqWZWMYEk5ClmADTH9Tn
	 4RLDbLwpY2U/j/gwZ1GIrQnyBQRM+XYTGqjZn5G+CMFd2mBHzSbGYxvLjcSMmStIZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=psnPMAZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A9F606A31D;
	Wed, 16 Dec 2026 15:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=psnPMAZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416AF1F01565;
	Wed, 16 Dec 2026 15:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436637;
	bh=0SL8QteZVgVYMTkVQyxh2dBvv5Wt6KjnfT4PaEbnwTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=psnPMAZodWilVvBImI+3ESeD359GO4qvQF54FL4FFdSWy6vr2LAEk+xhX+nliI60/
	 M/BI2ytp/nZv8p/RXDG6mB3mi0HhrLUmhBRgqr5teApK3msZk2CpofpZivdMmGuR+8
	 q541w8cQ92/3mdvD+ECXnxNWMY407CaVFn4+3iRA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YanXin Li <fadouse@pm.me>,
	Gao Xiang <xiang.gao@docker.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1108/1124] erofs: validate fsoffset alignment and fix metadata reads
Date: Wed, 16 Dec 2026 15:54:09 +0100
Message-ID: <20261216145410.615532531@linuxfoundation.org>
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

From: YanXin Li <fadouse@pm.me>

[ Upstream commit c9f1f6a547f699016bbe3425ea34828b042139c7 ]

For block-backed mounts, fsoffset is validated too late, allowing
out-of-bounds reads of the superblock, its checksum and compression
configurations.  Metadata copies also ignore the backing offset.

On a 4 KiB-page kernel with Generic KASAN, reproduce by placing a
1 KiB-block image after a 3072-byte prefix in a loop backing file.
With /dev/loopN exposing the whole file, run:

  mount -t erofs -o fsoffset=3072 /dev/loopN /mnt

The superblock falls in the next page, past the mapped page:

  BUG: KASAN: use-after-free in erofs_fc_fill_super+0x2b04/0x36c0
  Read of size 4 at addr ffff88800f8c1000 by task test_erofs_fsof/102
  ...
  erofs_fc_fill_super
  get_tree_bdev_flags
  erofs_fc_get_tree
  vfs_get_tree
  fc_mount
  path_mount
  __x64_sys_mount

Fix this by validating sector alignment upfront, mapping the superblock
at its actual offset, checking block alignment before checksumming and
including the backing offset when bounding metadata copies.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: YanXin Li <fadouse@pm.me>
[ Gao Xiang: adjust the logic a bit and refine the commit message. ]
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/erofs/super.c |   31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -38,9 +38,9 @@ void _erofs_printk(struct super_block *s
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -109,8 +109,8 @@ void *erofs_read_metadata(struct super_b
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -268,16 +268,14 @@ static int erofs_read_superblock(struct
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock: %pe", data);
-		return PTR_ERR(data);
+	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
+	if (IS_ERR(dsb)) {
+		erofs_err(sb, "cannot read erofs superblock: %pe", dsb);
+		return PTR_ERR(dsb);
 	}
 
-	dsb = (struct erofs_super_block *)(data + EROFS_SUPER_OFFSET);
 	ret = -EINVAL;
 	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
 		erofs_err(sb, "cannot find valid erofs superblock");
@@ -289,6 +287,11 @@ static int erofs_read_superblock(struct
 		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
 		goto out;
 	}
+	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
+		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
+			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
+		goto out;
+	}
 	if (dsb->dirblkbits) {
 		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
 		goto out;
@@ -296,7 +299,7 @@ static int erofs_read_superblock(struct
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -569,6 +572,9 @@ static int erofs_fc_parse_param(struct f
 			clear_opt(&sbi->opt, DIRECT_IO);
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	case Opt_inode_share:
@@ -758,9 +764,6 @@ static int erofs_fc_fill_super(struct su
 			return -EINVAL;
 		}
 	}
-	if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-		return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-			       sbi->dif0.fsoff, sb->s_blocksize);
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");


