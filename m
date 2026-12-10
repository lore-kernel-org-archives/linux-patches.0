Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912572;
	b=XCpkYyRA1APT17EH/2sO2oMAtRyrpVl9xhGHim0gdj9ZAs+NgW5GRZogyEpbmbL//kMR
	 g6WZawLhjXkW1VrsbGXnDt7dlt4jYezabZKlkZSdaWyCcQ4792HXwDriiFkBavhmdDobi
	 c/uXeJd8UUXvsmjtULPlz+hsLEkOc5m2e7oH3OUmaMiCNgWHY/JsXqkvJpXFBSEMRPwlQ
	 LJtQPzcOH6Pe6vbt56SXhvbZvuM0az5b1BlOOYhiHlTUG14PfqbT+KDbuW2LUBqBpswLr
	 gNUCXTzF0StsKqIMtwz014qBMafrEsL4RkjxK/cRmFcxZL3RLbL6Y+IAbDIipbtoM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=idxOKyGaRJHVoX9Ox7pdJHbX7PVKMwGjUqAiT7NLNuU=;
	b=l+UrLWXgi4G4cT4MIyJ6525/xfGpqEgjFXpoxTmSUKVvhhikq/tZDCwanjeyI8DCH5ct
	 pRQR6ymLLdg2fBM4FqS77mdZkAwrcXtWllTEyuiqz0VpsaafRGVJDZX1YBFoj5xzTfhhq
	 c2GRIhNdAZ3gpbTsGcc2D/gadk45MCStG+Id7XB5QjN7uINGlb4/6I6LQsYEGXBRLXfnf
	 eeiFLmmqv5IXGXSojYyvd23jfniqA2QUoacz7Nl/ZD6Fm9TiIRvdoGmTQMfBgqypREV72
	 sLk/dHyTAstaBSapKyInIUkS6P59q1B4sgKByIJmEc1vZqgAU1MIW60rJCLkYboNCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CT2UOghV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50C5606A327;
	Thu, 10 Dec 2026 14:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CT2UOghV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068F71F0092B;
	Thu, 10 Dec 2026 14:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912572;
	bh=idxOKyGaRJHVoX9Ox7pdJHbX7PVKMwGjUqAiT7NLNuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CT2UOghVUEF5JCJNo4+1ubLlNBcyrxatF9wovPfkTfUfzLiZFRChV28yjsXSgz82w
	 Qb9e3FlZ4gt6OYEkK/zMRc6jg6UERkCqJ2aCVgLq42EATNCRl17EV/Asi64T1RndxN
	 GquBqH6N12iudIrh7gyIdUXsi+w15WWUYffD0KDw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Gao Xiang <xiang@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 363/588] erofs: reset buf->off in erofs_init_metabuf()
Date: Thu, 10 Dec 2026 14:37:15 +0100
Message-ID: <20261210134041.273440814@linuxfoundation.org>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

[ Upstream commit 8b4ddd28ec5bdec14cefc57f8bf792cb4764d724 ]

erofs_init_metabuf() sets buf->off only for the block device and keeps
the old value when it switches to the metabox or the managed cache.
erofs_bread() adds buf->off to every offset, so the result depends on
how the buffer was last initialized.

getxattr and listxattr init the same buffer twice, for the inline and
the shared xattrs, with in_metabox taken from different places.  On a
block device mount with fsoffset=, if the inode is outside the metabox
and COMPAT_SHARED_EA_IN_METABOX is set, the shared xattrs are read at
their metabox offset plus fsoffset.  The same image mounted file-backed
returns the right values.

Reset buf->off on every init.

Fixes: 414091322c63 ("erofs: implement metadata compression")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Reviewed-by: Gao Xiang <xiang@kernel.org>
Signed-off-by: Gao Xiang (Docker) <xiang@kernel.org>
[ sashal: Added buf->off = 0; after buf->file = NULL; in erofs_init_metabuf(), since this tree's function has no buf->mc = false; line to anchor the context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/erofs/data.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index 244437a39232d..8c220e91a51c9 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -58,6 +58,7 @@ int erofs_init_metabuf(struct erofs_buf *buf, struct super_block *sb,
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 
 	buf->file = NULL;
+	buf->off = 0;
 	if (in_metabox) {
 		if (unlikely(!sbi->metabox_inode))
 			return -EFSCORRUPTED;
-- 
2.53.0



