Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914697;
	b=amNCavcgyjeIp0/m7iBDAOSdxYMIQ16WAjQu+42tLb/g7Kn9KOJb+e/SAT9faFJ3MO1m
	 kwfiZxq/uJBfkvZ4qFF8PFly8bIGrpChcfI8pn3mPpYMwE8DQah3NoZrP2CVZWQC0FFWr
	 CxjyReHW3Xa3MycprZdTl+BUhG6k4Pv2DIuZ87/xvxsAWLiWzu/vwzL3hXCb1nHh0Tw6P
	 N9pelkbk1cBJ8xIXFwl607/WaqKwNoTgjqvbxV+Vbh2JQR8jRHwK2q0PuJ1DRiE174MTM
	 l9r1/z2knmNDF31bn5hL9UhiuBLXrx7i4YF73GdVcEYWn5JxFj7g71VfAqbf8EETkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HMidkQ7EC4cPRRSY4Ud4lpuMUOv1HVD7cgknnQD/pd4=;
	b=KqsJD9WMQmJzrMq+B75mVDfn7i3251FwJJ5aB792wn6VTlvn2wud8Flbr4TmvqhuTNSC
	 pqTHixSrBliRgAu5cr6G4bLVQtX/3sgNt7oKeSnLRWXWigWD5Ok48q6q+7m9WUADW9zdc
	 D23gBp071I3jnDAn/swuIMTj5UPl+3fcyjdA2MU1XM16baWTXseGVp7eytk8k6klxTuMx
	 ZHrucbWP5a/HHTTm56TClAm3YBWQvy03V1yzaUfOUHGhKEEF351GCgrlWKaqw8ktF9E3T
	 oJVk4gIouqWop0RI2nb/wl0lf6KWUDfusNatYEi9PjtOPIOBBvvvM5j6g36+snJBh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2t4kgYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3754D606A6B9;
	Thu, 10 Dec 2026 14:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2t4kgYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BF21F00A12;
	Thu, 10 Dec 2026 14:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914696;
	bh=HMidkQ7EC4cPRRSY4Ud4lpuMUOv1HVD7cgknnQD/pd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q2t4kgYTBe3TQ1w4OCvwgCoukz76td/B4eA6YbeJ6yTdMUggCHSbFt5GGegDWSKf1
	 gzm+WrtEu1dxO4fjATA4YyMnSJumgmxv3+rt1Xb0PD8a+l2pL9o2cqgh7cJkNb6zlQ
	 FJl5c8kS8D7FczY3d0iapKLvlHMz+GWyEcy2wcC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xingyuan Mo <hdthky0@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 361/592] netfilter: nft_set_rbtree: check catchall_sync return before queue_done
Date: Thu, 10 Dec 2026 14:37:12 +0100
Message-ID: <20261210134041.516645827@linuxfoundation.org>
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

From: Xingyuan Mo <hdthky0@gmail.com>

[ Upstream commit 1cec19d70bc282a8e7f7c42697d44046f60dc506 ]

nft_rbtree_gc_queue() passes the result of nft_trans_gc_catchall_sync()
straight to nft_trans_gc_queue_sync_done(). When the catchall path flushes
a full GC batch and nft_trans_gc_alloc() fails, catchall_sync returns
NULL and queue_sync_done dereferences trans->net (NULL+0x10). Guard the
call like the pipapo GC path already does.

Fixes: 7d259f021aaa ("netfilter: nft_set_rbtree: prefer sync gc to async worker")
Assisted-by: opencode:deepseek-v4
Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: Placed the guard in nft_rbtree_gc() instead of nft_rbtree_gc_queue() because nft_rbtree_gc() handles batch finalization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nft_set_rbtree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index 48ad51a448e7b..fc7b4d78cbd0c 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -708,7 +708,8 @@ static void nft_rbtree_gc(struct nft_set *set)
 
 	if (gc) {
 		gc = nft_trans_gc_catchall_sync(gc);
-		nft_trans_gc_queue_sync_done(gc);
+		if (gc)
+			nft_trans_gc_queue_sync_done(gc);
 		priv->last_gc = jiffies;
 	}
 }
-- 
2.53.0



