Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432958;
	b=EJJLJt09UJzRG10/M/MG9dOQuIayZol2NJDSP0vitBSNWQtFSCjR73eyCtq9quwHHrOR
	 l2HRz7Dt6hOKcY0/xzLKlnFTgYAq088pdWuxdyFe+VrLFkzkJ1es5hMCs1M82iRiA4lF/
	 DbueB6kBvPwryivgR3fnmsPyf5IhkctCB1DGiTaOATAFnt9x8azxTRd2fKfcWLvYFIzTz
	 N257kx6HktfkDtjgzU3SzdybcL/kK8u5jKMmXr4P3F85VTdt+HaCEcciY4CqaCMic3WgG
	 tkg0u11HocyzH25BvHLoHTHY0tClcMlGF6vLkibvsk2NLBMOLD4NQgS+4PLWSigcX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q4AMvkYGNqSUFzQP/oUzPHRI78m8CO2FTGn+BH8rvls=;
	b=W3s9v2KxraZ4TL4RVIFOespNdZcOKvtCJxkew6xsMYDKO+WqIxq4ojkRFDWGMil18Mff
	 BS5wEEUebGQnN1Nn2gwe0IroT788xP+lIX/ynum55tlZV1ct8nbbOMg6DzEEi4HhmbkyA
	 pc5BxH0wC+375E5G6T8o2VkoEwjeZqPmn/x8tk3dBTvbyAJz/B4psDHwQAv06GWa+dbbx
	 VMcsgmepYbmE85A1Cdr7vDpEmOcVoXMdGcmaz7H/H6foAKgesErI1XIr4ejfrN/M1NAxE
	 L65vbNbZxFgnVd2nTKVflJXZJGuadMMWB8nrhSy9sp6/3T1S4CQtIs7/lIDcMer5H9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3bOw6Z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BFF606A320;
	Wed, 16 Dec 2026 14:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3bOw6Z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95D671F00936;
	Wed, 16 Dec 2026 14:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432958;
	bh=Q4AMvkYGNqSUFzQP/oUzPHRI78m8CO2FTGn+BH8rvls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3bOw6Z+wB1zF3EK71wLqu4B1a3Z2FmIwUR2bfpnvOOviyGYimXNBHGgZZuozfn+P
	 YkY2uGCkMQjkEYzUhk9QYUmAfGuFDKDziIaUoOXr5j3bFNC7a6X+J71oNYAmWxza6e
	 iAgyuZi/ZGglqs3pnCVSHZZ3wiXpWOQAnxjuuuKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jens Axboe <axboe@kernel.dk>,
	Tuan Phong <phongforwork06@gmail.com>
Subject: [PATCH 7.3 0009/1124] io_uring/bpf-ops: only let the registering link unregister
Date: Wed, 16 Dec 2026 15:35:50 +0100
Message-ID: <20261216145342.950501307@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jens Axboe <axboe@kernel.dk>

Commit bdaa32b0ed9d832ef27486d3ddd6599503003c0e upstream.

A struct_ops link stays attached to its map after the ring it was
registered with has gone away, as ring teardown only clears ops->priv.
The BPF core doesn't stop a second link from being created for the same
map, and bpf_io_reg() looks up ops->ring_fd again each time. If the fd
number has been reused for a new ring by then, the map gets registered
with that ring through the new link.

Store the registering link in the ops, and let bpf_io_unreg() only undo
a registration that was made by the link it's called for. Registrations
that aren't link based pass in a NULL link for both, and ring teardown
still ejects unconditionally.

Cc: stable@vger.kernel.org
Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Reported-and-Tested-by: Tuan Phong <phongforwork06@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/bpf-ops.c |    9 +++++++--
 io_uring/bpf-ops.h |    4 ++++
 2 files changed, 11 insertions(+), 2 deletions(-)

--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -180,7 +180,8 @@ static int bpf_io_init_member(const stru
 	return 0;
 }
 
-static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
+			  struct bpf_link *link)
 {
 	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
 		return -EOPNOTSUPP;
@@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring
 		return -EINVAL;
 
 	ops->priv = ctx;
+	ops->link = link;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
 	return 0;
@@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struc
 
 	scoped_guard(mutex, &io_bpf_ctrl_mutex) {
 		guard(mutex)(&ctx->uring_lock);
-		ret = io_install_bpf(ctx, ops);
+		ret = io_install_bpf(ctx, ops, link);
 	}
 
 	fput(file);
@@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_
 		return;
 
 	ops->priv = NULL;
+	ops->link = NULL;
 	ctx->bpf_ops = NULL;
 	ctx->loop_step = NULL;
 }
@@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, st
 	struct io_ring_ctx *ctx;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
+	if (ops->link != link)
+		return;
 	ctx = ops->priv;
 	if (ctx) {
 		guard(mutex)(&ctx->uring_lock);
--- a/io_uring/bpf-ops.h
+++ b/io_uring/bpf-ops.h
@@ -10,11 +10,15 @@ enum {
 	IOU_REGION_SQ,
 };
 
+struct bpf_link;
+
 struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
 	void *priv;
+	/* link that made the registration in ->priv, NULL if not link based */
+	struct bpf_link *link;
 };
 
 #ifdef CONFIG_IO_URING_BPF_OPS


