Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381584;
	b=aee5OmpfMVG/lN7hmpKpCSRois9o3fZYNS3mrdRPz2WN9V5jNlEb8zkOi7CR4/++7qG1
	 H3/0c5qVwBUbu9P3Lz7WOyl5Wb7kSZT6vVNQ12v5+xktBQW0WuiVvXKDGKPyirAQLOsbx
	 ckfG1T3nwSQ/bxIbSHXz8ZhtYN8bRk703xcJuwaHswIBhYi2wfcRglPSDl/UMsY4rUoDT
	 dAmNjtRx+Tfpbz43jdFdcIzJ5zC+aU44srumNz54KZHWq5KW/mB9A+RSuHDyyp/KpDhuj
	 0dGDpIeuqsYTpRfPCOLsNTDCgmdADnuTFVckjySJmwwXhBiMK2DQGFU4FWCNvrZwAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YUqpximJYBRL2BvW5TD/v78bNiSlW4Hlg4NJ0ALJhN4=;
	b=XRJGsh07soKOA/rFv5WtqAjXW0/xpntgBM3udhTkaOK/gFF/BYl3hwzvHwUDvSixLpWf
	 yOOc7UR89B2CVX8/AwVL2CfLVPGIEyUlDyki9v+q2AvScjSvwFZO8KLHphgtIvsnUMfGm
	 uffSJ682uAkwULIQkEWjTMbPbPV0pDIDhyIGJoIBRf9sBv5PwSr/skSRwGJyETd5J9u+I
	 IqZ/nKcVpycYAcG/V+9DtST3Pi80iE4F5ZTESC3dvyAS8WhzUQDnEzeFMWB2QvM75PX0m
	 jul8rk6ZChO5vO51zEKT9ME/czoLRzbljI7q/bXfyASBFGGGKBYXnVLCGrWEHG5pjbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixNVX7qc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7371B606A322;
	Fri,  4 Dec 2026 10:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixNVX7qc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF471F00897;
	Fri,  4 Dec 2026 10:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381584;
	bh=YUqpximJYBRL2BvW5TD/v78bNiSlW4Hlg4NJ0ALJhN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ixNVX7qc6AaEtprsut0HLjyR4dHLWBALv4ldTIIYMfL0ejUrPhYmb/b8IZrvu32LQ
	 dKP7V/GYgv/OniaRccDFWMIGNrjfc7LgCoQCmUBm2adicKyHeXDVTY68SKopWkNBXb
	 Vu36QjhPn3fi6AfHrLArNuJSftCdQul2zoPClFzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 087/703] ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
Date: Fri,  4 Dec 2026 18:59:46 +0900
Message-ID: <20261204100630.051503137@linuxfoundation.org>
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

[ Upstream commit f1b7e5534854043077bb72afc8d87ad1e0b283e0 ]

ovl_lookup_layers() moves d->redirect into oip.lowerdata_redirect and
clears d->redirect before calling ovl_get_inode().  When ovl_get_inode()
fails, it does not free oip.lowerdata_redirect, and ovl_lookup() frees
the already cleared d->redirect, so the lowerdata redirect string is
leaked.

Clear d->redirect only after ovl_get_inode() has succeeded, like
d->upperredirect, so that ovl_lookup() frees it on failure.

Fixes: 2b21da920866 ("ovl: prepare to store lowerdata redirect for lazy lowerdata lookup")
Closes: https://sashiko.dev/#/bug/linux-dabbd363-9c71-4915-af72-e2b5e75fa58e
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/namei.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index 2c962a53cc59e..2903f17cfdf91 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -1375,15 +1375,16 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 		};
 
 		/* Store lowerdata redirect for lazy lookup */
-		if (ctx->ctr > 1 && !d->is_dir && !ctx->stack[ctx->ctr - 1].dentry) {
+		if (ctx->ctr > 1 && !d->is_dir && !ctx->stack[ctx->ctr - 1].dentry)
 			oip.lowerdata_redirect = d->redirect;
-			d->redirect = NULL;
-		}
 
 		inode = ovl_get_inode(dentry->d_sb, &oip);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 
+		if (oip.lowerdata_redirect)
+			d->redirect = NULL;
+
 		ctx->inode = inode;
 		if (ctx->upperdentry && !uppermetacopy)
 			ovl_set_flag(OVL_UPPERDATA, ctx->inode);
-- 
2.53.0



