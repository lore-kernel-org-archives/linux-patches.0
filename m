Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869580;
	b=dC0/DeEfZDQxB5pJtHvkbs04apqpNh88U5sRaF2aUUfl2Dez7RUSKt3QMwaJhA7yeXWL
	 KuQCu/UK02m1kQSjfv4JtcMw7QnIhy5qC54JvhbF4kvM45n+HYgviqXuGFJA7RRhYcqEV
	 WDqJTi6GSDDXaqTeLag3rwBq1UFpHBnWlKBoaIwaDP1v+DeULtabmJHTKTUWUsZzQkAZb
	 70n3YfOhogHDyN+URJAGMAN9MYT44OO1CrID1qF0waC6DR+J6VGmkifyRrbGdsZGklvNl
	 DPp6l5tOMeyk20f0EzqbvpPe8KFK2WFm9BdyuUHNxWHgIUv4iIsIbY0/CX3l5Rn5AGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDgRWGqIZJ/NhgLclHk8iSgYVQevjLKdAr3xAsRMUa0=;
	b=sg7x9ZBgDRjvUK1LXit9Bq44yXjPgDwx4y5sxUF9Rc1Q1zuXfjDjzcdlKMDzCLoRBdXT
	 nHXTAt4f0aTxKhNYrg+xUN0gjUBejDDrbtPYgRdi5A+kVqZFT1o2ZBeO64b3zWNtGEYmE
	 7VVswQKJD5q/K59voEUAN7Q8JTQPy7J+qyXWD6EYWOKir7Eh5rw/LeaM+B5HoR0i2XbuS
	 XJ7DY1xXk3llQlaubeD+8RQdjOinH3is8Ybl7UW00DgwAyiZSGBosUi95be6q0YAi5TEe
	 JKpwktE82tMhI/ldixY7Q/iyqTPZ6GLhIn6v7N0oXekWIUNxftw+uJay5f+nSuoqfIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKT1pL49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FB1606A31A;
	Mon, 21 Dec 2026 16:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKT1pL49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41BCF1F000D9;
	Mon, 21 Dec 2026 16:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869580;
	bh=fDgRWGqIZJ/NhgLclHk8iSgYVQevjLKdAr3xAsRMUa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKT1pL49fUqqor0OpHauOYBU2akO5koDU/HuFsQDfmTsjlBuI6ogBU2x2xMIsxGtg
	 AEN6R8WDpCy0JpqL2N7q1VQ+8Xw2/P6K9ZAtifzf4pYO+48XSry+jlmqcMT+jSibW2
	 dSifDWWYWbqOmIH8ev7rR4PBZVbd+PQh4MZuI+u0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 094/336] io_uring: check for room before posting the dummy skip CQE
Date: Mon, 21 Dec 2026 16:50:35 +0100
Message-ID: <20261221155105.517884390@linuxfoundation.org>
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
index 56b376cf75d5d..b7877d43d027f 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -873,6 +873,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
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



