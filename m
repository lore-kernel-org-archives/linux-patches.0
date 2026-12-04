Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381586;
	b=4rdPyqh6GeLyQ4hWZ7a/ecqKhGsfXE+Ta8raIk2K4/DL/57tfLc22kQgRGXYPkzcLzH0
	 ol2VFgsOrdB4/F6bVqV2YULvpaorEtv3R2cvbwptJXZP07OXVK4Xlyzr9JkmUlxs7X7RU
	 541Z5A3JWiqvEHvO4l6EtKD2r+e0QDkpD6V3DxgrzGJZHkQmCLCWu2zZZAkqdcbPtYKxq
	 VSEgK2h05JWnATTkrBYNmwkTD4oXOBq8k8v+igtjAUDpPy6Kq822Yenm1R1K4O9RTlWEh
	 l2ERsGsJdU0ILAIfrwt/M2H6t7flVpKzZhR4AcO+/L8wklrgrY8BsUkYVgkS3TY3QNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PpMoMS3uON2DgMwaYxaOjTo560ge/8FwnQabgpht74=;
	b=smO6Zehd42l1KnDI8hw2YKqY8Yx6Snhaae57bmMdy37a8N5Zfhgl0/JYc7UMui5TzTCJ
	 AMXLGbhtlP9bKmgBnCzokA0XpUma9GsC+6fKoGsxUI30n5YW0Hwx3/e3E8NP1vAFYx4o0
	 BKPCzHvPOBolUUeTLI6jV2g20wBslc6JYtoDVHWxlVoX3SYUQseUaW71BivmnBb34MG4y
	 6oBpalN3UwPUVMxg4bEBTqeKrYhgoBnx4oN1X2/OtCpEo1pLorEYp/NG+yC1HdWIMImuZ
	 u0tWSm6FsRiEQ819GxJYSlCr5PCOAyCd3mmfIrglupkrgya+FPgFqsdPvMIZdtXCeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XyeoXl04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D726606A322;
	Fri,  4 Dec 2026 10:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XyeoXl04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B44D1F000C2;
	Fri,  4 Dec 2026 10:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381586;
	bh=2PpMoMS3uON2DgMwaYxaOjTo560ge/8FwnQabgpht74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XyeoXl045kE8gJQswCxTgFQHA4doLgWBVjDoEjFwj5FKmcKfXHb5JrLDt0yCQcwBo
	 UFemqG6VeczPCcxvCWzClpX9dxfr1mGxaBwnBvF7Z+V3z1LlNe5DcZk1Dg6ZCuLnkj
	 6uHWSC3DIbdIgNLRQNgfFQ7ps5u9PbUlLj8bA+K0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 088/703] ovl: do not check the deferred lowerdata redirect on index lookup
Date: Fri,  4 Dec 2026 18:59:47 +0900
Message-ID: <20261204100630.081389510@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 011f67b2b5c366679af023261ee02e284d534a96 ]

When a lower metacopy has an absolute redirect into a data-only layer,
ovl_lookup_layers() defers the data lookup and skips
ovl_check_follow_redirect(), but leaves the redirect in d->redirect.
If there is no upper dentry and a sibling hardlink was already copied
up to the index dir, the index branch calls ovl_check_follow_redirect()
again and, with redirect_dir=nofollow (e.g. forced by userxattr), fails
the lookup with -EPERM because of the lower data redirect.

Take the lowerdata redirect out of d->redirect at the point where the
data lookup is deferred, so that the index check only validates the
redirect and metacopy state of the index entry.

Fixes: 5ef7bcdeecc9 ("ovl: relax redirect/metacopy requirements for lower -> data redirect")
Closes: https://sashiko.dev/#/bug/linux-29bea9ea-5376-4e54-88f6-04dabce4db70
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/namei.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index 2903f17cfdf91..313ffc2d51da1 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -26,6 +26,7 @@ struct ovl_lookup_data {
 	bool last;
 	char *redirect;
 	char *upperredirect;
+	char *lowerdata_redirect;
 	int metacopy;
 	/* Referring to last redirect xattr */
 	bool absolute_redirect;
@@ -1259,6 +1260,8 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 	if (d->metacopy && ctx->ctr && ofs->numdatalayer && d->absolute_redirect) {
 		d->metacopy = 0;
 		ctx->ctr++;
+		d->lowerdata_redirect = d->redirect;
+		d->redirect = NULL;
 	} else if (!ovl_check_follow_redirect(d)) {
 		err = -EPERM;
 		return err;
@@ -1375,15 +1378,14 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 		};
 
 		/* Store lowerdata redirect for lazy lookup */
-		if (ctx->ctr > 1 && !d->is_dir && !ctx->stack[ctx->ctr - 1].dentry)
-			oip.lowerdata_redirect = d->redirect;
+		if (d->lowerdata_redirect)
+			oip.lowerdata_redirect = d->lowerdata_redirect;
 
 		inode = ovl_get_inode(dentry->d_sb, &oip);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 
-		if (oip.lowerdata_redirect)
-			d->redirect = NULL;
+		d->lowerdata_redirect = NULL;
 
 		ctx->inode = inode;
 		if (ctx->upperdentry && !uppermetacopy)
@@ -1439,6 +1441,7 @@ struct dentry *ovl_lookup(struct inode *dir, struct dentry *dentry,
 	dput(ctx.index);
 	ovl_stack_free(ctx.stack, ctx.ctr);
 	kfree(d.redirect);
+	kfree(d.lowerdata_redirect);
 
 	if (err) {
 		ovl_free_entry(ctx.oe);
-- 
2.53.0



