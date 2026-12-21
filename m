Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869573;
	b=zy+SwlT8ULI8QmOapVxiXVSz3Ul2U4cjJbptLPTWE6vOXwpj/6lyy3Yyn3GIUaCcC4NX
	 SFUdMdDwugqe0DQX6a+mxIg6k8xRJoPBYpEFJpoqMNcrxt/XV5LkLHcqnTYAGs7x42/5w
	 6/prEWbU0eWqJ0WVQR6R5Dk4FvmTin90kYbRPxnfoHJHJmEiqwjDXSHjKlujdXy7KCuJk
	 3+HUbaCf2fOTLyDsxGij8LOKj7qDI3/l0EiNeNn2gKJLSsXA+j5+Y26XYnD0CBIOnrGeN
	 kLmX4hkIAet3mmc+QcrCB5E6TssldgnyrF93+Ijhu9UUi8L9as+yZFqrRZmOQtbBOFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/XcJXDnqCyR87xczxFrgoB0Jzp8K1SzF/tzO1C9O1E8=;
	b=zyP5rDFvbaEWC+2f68TkHWRWRRifqAOgNyJOSnzqNIPtiQSa+uwb9LA9lyCZGR6hu5se
	 IG7g7ZbY/i59JrGictCv6s/nExsvWWUJ4W1URbeolJfPk3x4w++2gG78COXnBr1kESGVt
	 3dgvYbr9WUfxB7A/eHyeU7RJXDJfcGIJmhiv0T5rjkAgdFIbLZYbz6d6/y6i7W9fx0dpF
	 4sejGgYOANOGv+YfOX7M8SoDKWQv1cZZyfpuOaPECEmBZz6uxLaAR9+mz7e2UNKnfcanF
	 Gtin+PsvHn9/kEu67DJAj9MQVzNYIoh3Dp/sAu/+2MTG7kaFNQ6MockaGEqqizFqZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JtW4wTOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6324C606A31A;
	Mon, 21 Dec 2026 16:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JtW4wTOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53631F000DA;
	Mon, 21 Dec 2026 16:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869573;
	bh=/XcJXDnqCyR87xczxFrgoB0Jzp8K1SzF/tzO1C9O1E8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JtW4wTOaZMfaEdyfbFnJ94qmJkbMHJjhgS5y+79VBHFalBkzSvpHwLM4eqRftxPX/
	 xA/c0RPEP8Wy/TS1u8XKRVHUPYLJ0Vm6Tu413yfruu9ZzA0U7JLhF2Mf8k3buRYZfK
	 IqdNPEkKvBZ/gglO6T8tT62KwHW3G7evDBBv+xAs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 091/336] io_uring: only post the dummy skip CQE on CQE_MIXED rings
Date: Mon, 21 Dec 2026 16:50:32 +0100
Message-ID: <20261221155105.448646585@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Hui Peng <benquike@gmail.com>

Commit 2107751744287996a9bbcf40b5055a5b7fe30b5c upstream.

io_cqe_cache_refill() posts a dummy skip CQE when a 32b CQE would
straddle the end of the ring, so the real one can start at offset 0. That
only makes sense on CQE_MIXED rings, where slots are 16b and a 32b CQE
needs two of them back to back. On a CQE32 ring every slot is already
32b, but io_fill_cqe_aux32() still passes cqe32 == true, and the dummy
then gets written at cqes[off] rather than cqes[off << 1], inside another
CQE.

Limit the dummy to CQE_MIXED rings.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index da1e0a241052b..93eaa2e5df159 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -871,7 +871,8 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 * Post dummy CQE if a 32b CQE is needed and there's only room for a
 	 * 16b CQE before the ring wraps.
 	 */
-	if (cqe32 && off + 1 == ctx->cq_entries) {
+	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
+	    off + 1 == ctx->cq_entries) {
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.53.0



