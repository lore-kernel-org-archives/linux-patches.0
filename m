Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440364;
	b=XRwrA4/wHLylHT26E/83jjqOXVIoSrXZ3j/xCC61vlX2f/V83MWQPYzSQrbWQlEjpA+N
	 gYSKAoWJ/95f7V7ZOdUelE/UKYXkt5xQp/T30zK2xthnGSBaH0lxWDDp8gXDPsln7osGk
	 WqnPhM5m/6Bh54ygpy2iHeZWzn9/e+/+QIOUS4HDZZ5d/G241d9Ns0REP0X5lfTN7Arbv
	 ppnN2kyFLppjuvc6K1UEHDK3OjzVL9r2HzxVlADnI9Opt2ijcCLAMuXjN4DgmOCTqh+Bq
	 VLmrVofVmLxzP6XqRCG/Gj4GTOTLE8sc4Nf/1XakcxeIlFH7LcshbxdyOVlDuSXDbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NzyuxTsuSB00Dr5307Qr1MoHaKrQcCLi9z7P0i3pdLk=;
	b=4mPCBvg+XRtx8+BTuL9QOGtLWTzsptZxE/m928ioNC9FQQ/yRMOUtW1UmuTsa7aWHClv
	 ehZsLSFGBrAfMFdcvfQ14rqRE7t9hCmCb5RoOvVOeBIISF3v9puYKox1BcvDHOjCsYaxh
	 d5MqhP2heRBA0r62wSJqk5AQXtCZjSKBBFBvvscAj8HQx2QmqK54ejlOYzctU5JYHirG3
	 fMrBsAdPES13ISOG7De8vGyH717m9dFVeH3+YqskeoTDytK3YQ3rrPLbTvBl10/COnO8a
	 K7csbQ+S/7K2J7MIjvR58jI17xr2qlQVUx4qxSvtKK7LJ1jwzfeqqqPSye5EyOZ5RyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxM+q+fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C02606A31D;
	Wed, 16 Dec 2026 16:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxM+q+fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381A81F00936;
	Wed, 16 Dec 2026 16:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440363;
	bh=NzyuxTsuSB00Dr5307Qr1MoHaKrQcCLi9z7P0i3pdLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxM+q+fbAzTVaFOqdRgiNc9cOSa827M0rDECeqylx3qQvd0gOuXQhVengG/8huF4c
	 l2NeGVjVdcGCJIZINiYtL0mMLVYZkXln0i+qcB+5Mh5yb/qxFgs9aZ4VH0KFmIqtyj
	 cRyAQ9d+kWGDVS/TTInw+xGWg++tcns2dX28WPlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 015/747] net: Make skb_ext_put_sp() idempotent
Date: Wed, 16 Dec 2026 15:41:25 +0100
Message-ID: <20261216145305.946808322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Jakub Sitnicki <jakub@cloudflare.com>

[ Upstream commit d7470cba6dfaac917710ef77192a94d57cb69f00 ]

The sec_path extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Make
skb_ext_put_sp() safe to call from both paths by returning when
sec_path->len is zero and clearing it after dropping the XFRM state
references.

This will let __skb_ext_put() release the sec_path without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-1-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 78ad67fffca05..13f62c6881940 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7212,8 +7212,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
 {
 	unsigned int i;
 
+	if (!sp->len)
+		return;
+
 	for (i = 0; i < sp->len; i++)
 		xfrm_state_put(sp->xvec[i]);
+	sp->len = 0;
 }
 #endif
 
@@ -7236,10 +7240,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 #ifdef CONFIG_XFRM
 	} else if (id == SKB_EXT_SEC_PATH &&
 		   refcount_read(&ext->refcnt) == 1) {
-		struct sec_path *sp = skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH);
 
-		skb_ext_put_sp(sp);
-		sp->len = 0;
+		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
 	}
 }
-- 
2.53.0



