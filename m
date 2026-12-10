Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912468;
	b=0vJ6WF8GtEYOknpiOxq0VLmX5DAyGQx1UvoTsgH3wMhjnlELepVHleU7zzKuaA1eCntC
	 QQHE/j2F1oqym4ZxtWV2LRHKzBOnO3Jp6CPbOt6BvqGTC2fn/Ur7iKYkvLWuUESyTPBaK
	 mvWB067PW23jQ0Rf5hg5SGlX7eu/jjOUeuoBu+9gqOnPvEiIAZE2sFzopndwjgsudPI4x
	 hPkpyYQOModyRLzGzXjbk7g2HTHryR3dXYHWgCLzgNBVSy7tV3JdGC5D/iPKje3QpyzfE
	 vmLhvLwJdGURjt3KbcxhEazYNnIFgKIIco2yM8YgBzfJ3VrARsCB4xIP6yyzOXrTv3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3TvZFFjc6Ym7JeGDzOKZgeu4BwpaYVcLMr5AizzQJ14=;
	b=WNpax3ft9XgrjyEpyWAnNP+HpQsmJLJd2uToVf2F1CM4555f+X4QdNQPRbM6Fl7wae3W
	 UoTeX95yucbM1cFBh7UAGU0HOhPrkrMqb/Vi/wE9aXvsgs2Y1h6WntpBi/zlZbIRbbnBS
	 tfcq1bVuxhhoZIwT+0N88Eao8Iufx2N/jdXSQwH/crcIT33JfIFbFpmBhF+2ynCfHliwX
	 butU9dH2hxR2rEz45g6Lj9iJOa5btfT1GgA7Fd2UarvpvKRFHlvlNJ5zpM5CIwwXnr5eb
	 7s7260cuSPUvIeM0Jtj4GsNmgsyDm2Wdb+aGQ7EH9ox4XHqnb511rdQhjEv+v0U4J6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7cY7ZDe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C3B606A31A;
	Thu, 10 Dec 2026 14:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7cY7ZDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90CF1F00A04;
	Thu, 10 Dec 2026 14:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912468;
	bh=3TvZFFjc6Ym7JeGDzOKZgeu4BwpaYVcLMr5AizzQJ14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C7cY7ZDeY6/H9QUHVMqDKdfAIIENKwoRmdHkQgxwJaaRZrKs8syKMHj3nlmqQZ5Zg
	 5cqBoDdiSfVQbK3eG8jib0bsfySIjpwBoys6u6t6ty5X8S/8l5kSBS9sqWhMVB/P8E
	 ftg0fiC6A3Q1T6NJp/KWvAS7CM4X18j7f2Nb2O78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 326/588] erofs: apply the stacked fs check to extra file-backed devices
Date: Thu, 10 Dec 2026 14:36:38 +0100
Message-ID: <20261210134040.391643383@linuxfoundation.org>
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

From: Daejun Park <daejun7.park@samsung.com>

[ Upstream commit e9aeaa63fd94b0d2bb9b303be5774b33ca9c01cf ]

erofs_fc_fill_super() rejects a file-backed mount whose image is on a
file-backed EROFS or on a filesystem with s_stack_depth set. This
bounds the nesting of reads. Extra devices given by device= are not
checked. File-backed mounts can still nest through them without limit.

Apply the same check to extra devices.

Fixes: fb176750266a ("erofs: add file-backed mount support")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
[ sashal: Kept the existing fileio-mode guard around the stacked-fs check and placed the new helper after the z_erofs_parse_cfgs() stub, due to context differences. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e6725e9847bed..b48aadd8ccb54 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -133,6 +133,14 @@ static int z_erofs_parse_cfgs(struct super_block *sb,
 }
 #endif
 
+/* see the comment in erofs_fc_fill_super() */
+static bool erofs_is_stacked_file(struct file *file)
+{
+	struct super_block *sb = file_inode(file)->i_sb;
+
+	return (sb->s_op == &erofs_sops && !sb->s_bdev) || sb->s_stack_depth;
+}
+
 static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			     struct erofs_device_info *dif, erofs_off_t *pos)
 {
@@ -178,6 +186,11 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
 			fput(file);
 			return -EINVAL;
+		} else if (erofs_is_stacked_file(file)) {
+			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
+				  dif->path);
+			fput(file);
+			return -EINVAL;
 		}
 		if (!dif->dax_dev && test_opt(&sbi->opt, DAX_ALWAYS)) {
 			erofs_info(sb, "DAX unsupported by %s. Turning off DAX.",
@@ -660,10 +673,7 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 		 * may also require adjusting FILESYSTEM_MAX_STACK_DEPTH.
 		 */
 		if (erofs_is_fileio_mode(sbi)) {
-			inode = file_inode(sbi->dif0.file);
-			if ((inode->i_sb->s_op == &erofs_sops &&
-			     !inode->i_sb->s_bdev) ||
-			    inode->i_sb->s_stack_depth) {
+			if (erofs_is_stacked_file(sbi->dif0.file)) {
 				erofs_err(sb, "file-backed mounts cannot be applied to stacked fses");
 				return -ENOTBLK;
 			}
-- 
2.53.0



