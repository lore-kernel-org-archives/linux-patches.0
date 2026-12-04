Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383178;
	b=iQE2dYoDZE2VQ8hvXspJXKMTrYHkGtVTDLo+if7EY0JoyqOuNhzXRYRCVOrCGf4g46Vm
	 yW03HKI9XgLYdScFqyV88HzchF1cVgeurDJsz3qBfLT28PszMhyaMc2Rf5zNvS5o/Gw23
	 q8rZSkQ8WuAuSA4zmp6tVD+g/a7gL5jdo+qczJP8W0NNowM0imeKYj+rB5DkpJdsgzMDe
	 fEAYMv+xeWNe/d4aH7g+J76vE+ks/GOOux7tmk1D6WAsHwTYQS7qT0CoE9H0NSbZBkh3R
	 2xvcpKv8x2lCM7VhRSxGqYnW3url/QHGiD/IV7VrsKN8k2khwaaww1BLHR04AS+AJXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4uJjqdamEUGsnCnfk0lklimxzaByGfwNEU9GiYUUlFM=;
	b=qHtTO/1W+okNRzeputzOloM/crMJzknDmHNpXN3cYr0bo059eFi+Ocz+NNkAuWAHN98x
	 pj81Fgx8s4zR1GIhiZf4PV5Hfz3oQwocOgszAPZNuwo9JqbqR+FIRsdYlCnDMRSsvbbKi
	 CpeqgaS6ewcj9Lhke5R90cvT0NLtOCJmT6H/NgvvJmzWimypq5AJavT8buTk4Rf/0wpHM
	 TN4VnkmJlCr/q1zlyV0V/arg9UN/I/4n2OisxQNgMhbmmNc8KV0pHxT/f7E4uE8En2Nbo
	 scMYy6Bb47SNGGvIe7WEsa2tq38N/6oN8JYKfWkHLd00UwwuAbbCSjyG7dQ5k3IbOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L11aLozj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33F8606A332;
	Fri,  4 Dec 2026 11:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L11aLozj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A7C1F000CE;
	Fri,  4 Dec 2026 11:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383178;
	bh=4uJjqdamEUGsnCnfk0lklimxzaByGfwNEU9GiYUUlFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L11aLozj5M2VuJEHCqyOG20Bhvt4pEzty4P5XV0MRQmv9sioGiMVfY+uljgaF1H6B
	 17cmJII0gLZkdMCDyOAb0EP8nAvZhz6NKBf0/GZ3PMYz4TpdP7WhD7iEqytdh1A0Ay
	 c4ArX93uaTE8J/4/PV6QQo4R8TpKCzEvkpsR8PH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 115/555] ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
Date: Fri,  4 Dec 2026 19:02:38 +0900
Message-ID: <20261204100612.311775608@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 7053a24f42d99..c2ae3aed3736b 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -1348,15 +1348,16 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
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



