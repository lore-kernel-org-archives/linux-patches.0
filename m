Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911689;
	b=y+yHMsKM2Q11fQp10hxX69v3E7OKUHzPvLrXd6lc42S3dr8/zkkQvg6dDXZkFXyOmUhT
	 pcUu5MfL/yloy6nwybX9qcIUl8Kcqv97Yz0BEd5gZgy6mAjSTl41qvRQUE6Jjj5L8opFE
	 myWUwaIU5lh4JYoTz0cp+7FmRN+lD8KF9uPNPcNNfLHNLCADLOQB0liP1LH5SmJLd0xiQ
	 oEZVJIC6UAmISBaMVUPa9u6kDEfo+TlnVIzaPPLeLzVArvpy3gYeTXFPAniYNg4zo/vEQ
	 jrvgXO75VvkUvWaCS+MHjtLfJTPONFUNUZXu11drIpm8TWhna4lNIb4up6Gm5OfS+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kBbRxn7t63jdQ0qTjTRBGjoE/S9PqknwpYx7sbWyLtw=;
	b=JygB7vyzU1UP+zsDDr+OJwu+WGQRncXuOuChUKA0YwCwwWy0khx6K11NV3FD4vUNX7ap
	 XYWZ4wIpIQfrT1ORARkB3fTHmoMVqS5/gXAqn1nZzd2aW2QPlB5dU+Sz/4lnpthetge7E
	 9S3VjqZHEXW8zNfdMUA3LGB333uaNKwD8jHdsl5CACkXd3R1wlHisqUEGlosZZaqvbiwa
	 LzDtefwXChvCyBG4bPDS6EpxBUMUfocMZ1fJR+uWxyXYXZovfytdSnknsLfQ52jgpDEVY
	 9yMNKwV7A73makTg48/5+YyqahpCANWLJ5zzut5WI86n6qyccZ9n0uOJuKtcqFtOK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IVNRXOMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E11606A31A;
	Thu, 10 Dec 2026 14:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IVNRXOMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E5C1F0092B;
	Thu, 10 Dec 2026 14:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911688;
	bh=kBbRxn7t63jdQ0qTjTRBGjoE/S9PqknwpYx7sbWyLtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IVNRXOMOPA3NAlFjtZDupsv0NbjDUXVQMoJQ45sbZfuD9ML2PKpNELt6X7Goro2T0
	 b/61pti6xooa3w0Gw0NoaCfqJEf/vXBH/dGZVc2y6p06U1oSQq1y/n/7hRVnops3tr
	 784RuLYDodYNpRIm+ath5A+bjjzRfjqNfeUOA+zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavel Begunkov <asml.silence@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 047/588] io_uring/zcrx: cache fallback availability in zcrx ctx
Date: Thu, 10 Dec 2026 14:31:59 +0100
Message-ID: <20261210134033.240164094@linuxfoundation.org>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 5c727ce042988df45232cfdb6599bb46116fd69c upstream.

Store a flag in struct io_zcrx_ifq telling if the backing memory is
normal page or dmabuf based. It was looking it up from the area, however
it logically allocates from the zcrx ctx and not a particular area, and
once we add more than one area it'll become a mess.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/65e75408a7758fe7e60fae89b7a8d5ae4857f515.1774261953.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no ZCRX_REG_NODEV or zcrx_register_netdev(), set
kern_readable before the netdev lookup in io_register_zcrx_ifq(), and
its io_zcrx_append_area() has no WARN_ON_ONCE() on ifq->area]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/zcrx.c | 9 ++++++++-
 io_uring/zcrx.h | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index b725dab917323..385e6d793d177 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -409,8 +409,13 @@ static void io_zcrx_free_area(struct io_zcrx_area *area)
 static int io_zcrx_append_area(struct io_zcrx_ifq *ifq,
 				struct io_zcrx_area *area)
 {
+	bool kern_readable = !area->mem.is_dmabuf;
+
 	if (ifq->area)
 		return -EINVAL;
+	if (WARN_ON_ONCE(ifq->kern_readable != kern_readable))
+		return -EINVAL;
+
 	ifq->area = area;
 	return 0;
 }
@@ -608,6 +613,8 @@ int io_register_zcrx_ifq(struct io_ring_ctx *ctx,
 	if (ret)
 		goto err;
 
+	ifq->kern_readable = !(area.flags & IORING_ZCRX_AREA_DMABUF);
+
 	ifq->netdev = netdev_get_by_index_lock(current->nsproxy->net_ns, reg.if_idx);
 	if (!ifq->netdev) {
 		ret = -ENODEV;
@@ -974,7 +981,7 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 	struct io_zcrx_area *area = ifq->area;
 	struct net_iov *niov = NULL;
 
-	if (area->mem.is_dmabuf)
+	if (!ifq->kern_readable)
 		return NULL;
 
 	scoped_guard(spinlock_bh, &area->freelist_lock) {
diff --git a/io_uring/zcrx.h b/io_uring/zcrx.h
index a48871b5adad2..e1174fa957a2a 100644
--- a/io_uring/zcrx.h
+++ b/io_uring/zcrx.h
@@ -42,6 +42,7 @@ struct io_zcrx_ifq {
 	struct io_ring_ctx		*ctx;
 	struct io_zcrx_area		*area;
 	unsigned			niov_shift;
+	bool				kern_readable;
 
 	spinlock_t			rq_lock ____cacheline_aligned_in_smp;
 	struct io_uring			*rq_ring;
-- 
2.53.0



