Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436805;
	b=CxpYgDhCx6EqhQyg8rZtvJWDin1WcdT7xin78DxflE1VsZZnskUdcdcqFLk10dmvJtvN
	 yw71IqDqBauXi2kzDTmu35X5oFBeHrcRTpbd5L663uTxAeHKEhL0CXNZPfjW0jHEBXVTz
	 5RrQNtktnXBAzSZQPcQMKKWYURh5RhE/TVi96ckkNildLG2e8gxifilXPSu2lgvDp+bTG
	 LyG/OyDfFP8ACRbu3RNCJPx5gbmUuNGtse/Nn2XSg/euodl+tSj0wUT4tq8AuzXw76Rjh
	 gVm73Jxfaw9+dYl5+EbPANDIkBunq16bmcRb5tjXu9PsBdzUVsXHFP0VoOce+sEfDow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YjgUKh+xl7SgtNpElKqB4Ez7tPP/+x1VoSjXZ6Rm9ZQ=;
	b=xnC/bYHjLecjU1XxWd1uqCAyq3QQfECHJkaQBjRa2WE9pSTDYL6piagbLXDxaEoaETyI
	 Arpm+8V7nyMFH5K+qdy68eZCgJPcsHD8i+0K9q0bK5PbNctCp/XD4pQ1P42qLPooallxR
	 bg+eOLCKezlyI4OIQ1J/6tLXNGdGNxcfFyv56Fb4f00qt/NNsAsasuwGA3Kl3g5WELBae
	 8ObhKMR5bPtFXNxunmV7lZ52mezedi+poth8ATNqTLiRPPK+xPitWSrJe7XpoDBb59fB+
	 QMlxymcEUj17kO5oHRSAInzo00qBrMLPGDvgWklLnw1Fb/ivUtmwIK3/aoPjU5fU1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mq36m6WX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B92606A327;
	Wed, 16 Dec 2026 16:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mq36m6WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103621F00936;
	Wed, 16 Dec 2026 16:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436805;
	bh=YjgUKh+xl7SgtNpElKqB4Ez7tPP/+x1VoSjXZ6Rm9ZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mq36m6WXM07TEVyOfov3E/AleqUrR0I4RPkYHr/Vkgn+N57QdAOgt4iwHmrttvCfG
	 8XyWGgl6CiTfkpcgobB6B87NKu4Cv23rKMpP8+YSVQ50cYgOJdkw9esfVVz4BUUkUj
	 AwEprb0MvSBbcYI26XC9u0HWOCjjsMSDIyb7c4K0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jason Xing <kernelxing@tencent.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 026/986] xsk: fix xsk_addrs slab leak on multi-buffer error path
Date: Wed, 16 Dec 2026 15:38:05 +0100
Message-ID: <20261216145330.085956427@linuxfoundation.org>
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

From: Jason Xing <kernelxing@tencent.com>

[ Upstream commit e0f229025a8e774a695017a376c4a01279c0e66e ]

When xsk_build_skb() / xsk_build_skb_zerocopy() sees the first
continuation descriptor, it promotes destructor_arg from an inlined
address to a freshly allocated xsk_addrs (num_descs = 1). The counter
is bumped to >= 2 only at the very end of a successful build (by calling
xsk_inc_num_desc()).

If the build fails in between (e.g. alloc_page() returns NULL with
-EAGAIN, or the MAX_SKB_FRAGS overflow hits), we jump to free_err, skip
calling xsk_inc_num_desc() to increment num_descs and leave the half-built
skb attached to xs->skb for the app to retry. The skb now has
1) destructor_arg = a real xsk_addrs pointer,
2) num_descs = 1

If the app never retries and just close()s the socket, xsk_release()
calls xsk_drop_skb() -> xsk_consume_skb(), which decides whether to
free xsk_addrs by testing num_descs > 1:

    if (unlikely(num_descs > 1))
        kmem_cache_free(xsk_tx_generic_cache, destructor_arg);

Because num_descs is exactly 1 the branch is skipped and the
xsk_addrs object is leaked to the xsk_tx_generic_cache slab.

Fix it by directly testing if destructor_arg is still addr. Or else it
is modified and used to store the newly allocated memory from
xsk_tx_generic_cache regardless of increment of num_desc, which we
need to handle.

Closes: https://lore.kernel.org/all/20260419045824.D9E5EC2BCAF@smtp.kernel.org/
Fixes: 0ebc27a4c67d ("xsk: avoid data corruption on cq descriptor number")
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Jason Xing <kernelxing@tencent.com>
Reviewed-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Link: https://patch.msgid.link/20260502200722.53960-8-kerneljasonxing@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index a131a43f6cb68..bcb291e9f89d2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -771,7 +771,7 @@ static void xsk_cq_submit_addr_locked(struct xsk_buff_pool *pool,
 	spin_lock_irqsave(&pool->cq_prod_lock, flags);
 	idx = xskq_get_prod(pool->cq);
 
-	if (unlikely(num_descs > 1)) {
+	if (unlikely(!xsk_skb_destructor_is_addr(skb))) {
 		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
 
 		for (i = 0; i < num_descs; i++) {
@@ -838,7 +838,7 @@ static void xsk_consume_skb(struct sk_buff *skb)
 	u32 num_descs = xsk_get_num_desc(skb);
 	struct xsk_addrs *xsk_addr;
 
-	if (unlikely(num_descs > 1)) {
+	if (unlikely(!xsk_skb_destructor_is_addr(skb))) {
 		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
 		kmem_cache_free(xsk_tx_generic_cache, xsk_addr);
 	}
-- 
2.53.0



