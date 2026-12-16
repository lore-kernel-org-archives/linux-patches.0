Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440254;
	b=r0cOn8IGD62YLoNLxRlz+Vv3S1iXAWlA5+2CEOZR2o9TUcOO4zpPoKdQNg9XF6cdA2UO
	 qEZTmoHOduD8y+YkUHjcAjRsoN6xJm1fa0uj1w9I9f0kIGarhU841wyhbULGS29LQGc8l
	 akRHB2Bfjaimj9+5iHO1r24J5JO71fxxIcDOpBu1BjKmipHOpd2IgPUycwDNs5RhHDwLi
	 Ct8Dc5ZcWH0bquq2+gNzDUgHi319jLJVGHIuC5EvE7/btMxb5DCCchojBtvMHZEzzeh5W
	 nUhbLnUce9RzEb2XSypKfXAe2FP6qd/9auccxUdBN7jUU1p2ZcQK4a+SpyHgbhqwQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YvrgtnIFFwg8C+AuoIR9kNBMCak7xopVUEvmSupwKs=;
	b=2lPST0iiww6SynCB6qEqOVaqx6xVCU0Byq/4oRZxp7d8Ns2JWn4hDQMSIHp3YT3z2ODQ
	 Luj+FcULaDtD00690n46jExFfuleWRSOfIn3sgUg6Y3NNiZp5eYmu0zV3tacQNbLcYkm1
	 25uDm/vigYu0I16ee3QgQuo5I+cm9gczh2mQFlgDdgC0hZOo3in5wAjVWXO6FEngCEZq+
	 CDg1FxxrZfm3QJ4kyFON68r8IkOE/QvHOjhAolfCVJECvEVCBHDeQP6hLx5dV6zk5rDDa
	 vYxLudmdofSVgR3Gl9kw50HXdKd9yW+H2ogbVkNsUvTz08T2TmT3IqJ4Xgiyc9I1eQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BX7Mx8+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A843606A336;
	Wed, 16 Dec 2026 16:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BX7Mx8+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E056D1F00936;
	Wed, 16 Dec 2026 16:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440254;
	bh=8YvrgtnIFFwg8C+AuoIR9kNBMCak7xopVUEvmSupwKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BX7Mx8+go6PqMqXi2tF6xiMjJfI+WTd9fSgXoYcZa49zaBHN6zJBjiYPSHsTzYy0s
	 QnUIbktbJQUxwj2ejI7jdif9w9ehHzVlc5rDyECLDpnu4YmuwBgM2M5rXRgMGBlrLh
	 M1AbFQWNNbL5dJ0mRLjYy81SUKkyXePdj8Sjs1V8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YanXin Li <fadouse@pm.me>,
	Gao Xiang <xiang.gao@docker.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 962/986] erofs: validate fsoffset alignment and fix metadata reads
Date: Wed, 16 Dec 2026 15:53:41 +0100
Message-ID: <20261216145352.047785099@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
[ sashal: Preserved the existing rejection of nonzero filesystem offsets in FS-Cache mode. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/erofs/super.c |   37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -37,9 +37,9 @@ void _erofs_printk(struct super_block *s
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -108,8 +108,8 @@ void *erofs_read_metadata(struct super_b
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -282,16 +282,14 @@ static int erofs_read_superblock(struct
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
-		erofs_err(sb, "cannot read erofs superblock");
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
@@ -303,6 +301,11 @@ static int erofs_read_superblock(struct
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
@@ -310,7 +313,7 @@ static int erofs_read_superblock(struct
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -556,6 +559,9 @@ static int erofs_fc_parse_param(struct f
 #endif
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	}
@@ -718,13 +724,8 @@ static int erofs_fc_fill_super(struct su
 		}
 	}
 
-	if (sbi->dif0.fsoff) {
-		if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-			return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-				       sbi->dif0.fsoff, sb->s_blocksize);
-		if (erofs_is_fscache_mode(sb))
-			return invalfc(fc, "cannot use fsoffset in fscache mode");
-	}
+	if (sbi->dif0.fsoff && erofs_is_fscache_mode(sb))
+		return invalfc(fc, "cannot use fsoffset in fscache mode");
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");


