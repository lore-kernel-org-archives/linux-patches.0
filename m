Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914619;
	b=QCF1mDnRXihVnLuLTuA5olTZE3PDM+8zx6j+xLZsBHgSLThE6Ojptr08hosMvQI2ghBd
	 AD/YoT+rF9TRhFrz+4wzZY/wjsiS7I7tG2dg83eYGWg87zSAHmibeFaOhbbffFm0zDbCJ
	 GiVatYbpZ412/AXSQtTJrWmCbzktcNSoo6fzUJsCTxynCN6Syex5W0TU33WvDeFkR1ndW
	 X/NpSOQeIsT0J+cACmKhJXXD0EqhSt7jRh9PWuTSxoeoHyLDenD6SZethfGtiTEj1Rr8e
	 Fx5ZuUR2ifERWYO2+J7JVG3avJrejLXMaw25UmkVqjbfFp+pHU2SzCqQ8TjSuvNLsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1ki5Ql4cA461fWsSg9rqLHoaqdiRz9loejL86H2wHgQ=;
	b=TV6Vm+59owoGyVapW3I7t1w7A2sz3N5IlkB9p848HNvtGBR94YU7SpomjJ1TpLy83/Gc
	 sPKNo7KnbMCGwWwZVM/KYCJ43QXnt14SRmXCHG05x0jNDk3ra6+Df+XjSZODBdR5PUNDy
	 rtnCAwO0zVZjM4aGQNz15b1mVwZmJmjh0iUZw8tfaLVB9w8E08NfC9YRoSqVSuHYtAHyH
	 T0h0Tf5dY5m/QqsnhbUBjRKF8V0eUwSOhKXP4vEwg7fNrQqbPhZF8KM5Pf8g36JnFWOSX
	 eKGvcBRXL1jPNJSrzq3VipJvM0oI01rqjIAFfb5x1jrXudqYDxAEq0BTF5OcRi1HyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MfPpPbH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6197606A31D;
	Thu, 10 Dec 2026 14:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MfPpPbH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC831F00936;
	Thu, 10 Dec 2026 14:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914618;
	bh=1ki5Ql4cA461fWsSg9rqLHoaqdiRz9loejL86H2wHgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MfPpPbH5EfvA1r5eDiGqD/Y3HXW9GV5EdM0zODKzuijh858WZM4YyvSo/7RgVxRSE
	 mbiE7YclD4FgcNWyawUybk5a7ueNWWOEGwr6fcHQXOhCofiNHRERZN2G2XwQX9TRn9
	 N+4PyWMP0MKxtvCXnaIm8SF45C9aTV6WJkwM07Bg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daejun Park <daejun7.park@samsung.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 332/592] erofs: apply the stacked fs check to extra file-backed devices
Date: Thu, 10 Dec 2026 14:36:43 +0100
Message-ID: <20261210134040.826810140@linuxfoundation.org>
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
[ sashal: Kept the erofs_is_fileio_mode(sbi) guard and placed the helper after the CONFIG_EROFS_FS_ZIP stub, replacing only the inner stacked-fs condition with the helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/super.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 1640ebc26ac9c..e34bdaa48666d 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -156,6 +156,14 @@ static int z_erofs_parse_cfgs(struct super_block *sb,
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
@@ -200,6 +208,11 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
 			fput(file);
 			return -EINVAL;
+		} else if (erofs_is_stacked_file(file)) {
+			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
+				  dif->path);
+			fput(file);
+			return -EINVAL;
 		}
 		dif->file = file;
 	}
@@ -650,10 +663,7 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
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



