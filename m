Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868653;
	b=WdAH9CeDTS16aR12uA2BhRN2LwKdXGyKhOz3RYqxFalE7K5gg6W8V47duin29A2+g5zZ
	 WnNEHEvjYvW0h6IlXA4rQBEThvdxLsP8LNBCEMZCR6AkgE5kxYfPrniS1LHSLQZ0CPGuj
	 Wthum3PopqN7mR8AqpENl7ScKHoRFGEhcNdkOZP0PdpcnKIg8Q0eUOQRfZv21qy/4i8qP
	 4adpCxz7m3SJsZomncMJwZl8GywDsr/cwi4zRKuMpI1rLICvytzhydZ90Cp0zP9mAY8hy
	 qyK6ZSu035pO9MnQyWeyrYasstSIWOtXwsQlsKN4M3CgIIsQkXRQyU5F447iO+CFsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wRErJIQz6RW3cIs4OVi5bSD8oXgxZ9RxWWU+7MkqB9s=;
	b=giz5inDnvrGMJxdsDrWG5wGvrCF8FlOi4pKZku6tw6WTHQvsqM7G4r24HckqVxvzN/6Y
	 RIgpj4VKVbPLXxVT91iBNcRhkaDgSziOGFxtd8lwGmKCeIyAT/U0WFdh1horCkdYhfBJJ
	 2KzDCbyJ6iCjQc+U3eEbW7fcOFIQpfmAq3ygsyoFEA28jEgIGy4w92eFQd44JfQj4CNnu
	 PAZ1mhO3YtB6LFwYUIcOz01iulAChhIe4d0bYsW+g1n3RYtHc6IIVM9uu2reNgYdDiUsH
	 jvrogbTELKaXBQ1EUVUrcLY0H/s4e6GO9YmJLDQsdROI4BvROYfuO4JnFwv7hivIK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PigCHQMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB486606A31A;
	Mon, 21 Dec 2026 15:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PigCHQMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E911F000D9;
	Mon, 21 Dec 2026 15:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868653;
	bh=wRErJIQz6RW3cIs4OVi5bSD8oXgxZ9RxWWU+7MkqB9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PigCHQMQ1SwNpO5n9r42FDid6quYx8nhKm84p2it45sNxiFW5aMdIlvYCto10senf
	 cj4citofbfBw4epWDdHr8CnkvfYJNYhInwZapeB0lttDjiZYh9VKE3VmPiv1p/PDp7
	 J4bjCuIhyPDn1vA+7Lu8eyoZFR9CyE1t9rj0EbXg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 084/359] io_uring: check for room before posting the dummy skip CQE
Date: Mon, 21 Dec 2026 16:49:44 +0100
Message-ID: <20261221155107.996703389@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Hui Peng <benquike@gmail.com>

Commit 4f3c7512553344c8bc35f9e4f4d307c28ab82645 upstream.

Posting the dummy skip CQE at the end of a CQE_MIXED ring needs 3 free
slots, one for the dummy and two for the 32b CQE it makes room for. With
fewer than that, the dummy gets posted and the 32b allocation then fails
right after and goes to overflow, having wasted a slot for nothing.

Check up front that there's room for both.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 67afa59a1d40a..5c9bcacb2f2c0 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -804,6 +804,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
+		/* one for the dummy CQE, two for the 32b CQE itself */
+		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.53.0



