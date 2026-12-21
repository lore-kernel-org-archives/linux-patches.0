Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869575;
	b=BYqN0vbljk/byPY8TMfSrehzCaV97peicM4Nw4kdgYKtUC3pr0fGFCEmqQ4vVn/H85YS
	 JUZP3s+8SkrKo5QptsxdC+kctSx9LhQ40IMUl7an/14qBvqxGuFa9PhZ3IG8L7ZWezeiv
	 NVz+kQZiC6YQFYBkiPgMgnQUo8Nn4bw0tEFQ1HNokfdIfvB2ClWqhn+sqHQI1Kap8crmX
	 +u/A48pDDsBaBEYlPm0BLE6fsPSxQLlK8Yj5Y5CUWS7rgN3oLkgmih7sHbjp8ZA4xm91I
	 rsh7UNsbif9r+50vEW32WDCGrV5FcdhXjzFwYE6e1qKjUxSq3l+5huRxpqk8JKDihNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8od9FiP/fxyH72VWR6w3lvk0fHKCSWaGrsI1Rr6W3q0=;
	b=aab8VBT+k5heUGGXpxXSkowzPwkglM90Kvj2h/EDHuXmXyuqHMM3Te1Rcfv/NH6Bnfzm
	 oWwtzF7s85+sYkmWjbHiVoJY2rdFj11uExWd/hGdP6wGSsHv7fR1yJ1IBF3mPywfTMTOc
	 nzACSgqTLdYiSFhIUsohtM3TgvzaLEBoOXo1RPdPdLRBjmzG/EHBbHYE1unHcxDeB5wZU
	 S8U8myUTsLh1uBbTxfGXTcDzarxDHRCeuAiRr8Q1Y7hJRos8HZ3LBhLkZiQQJ61PcQj6R
	 R+x2anHVd0s/rMUVnRaZZbPyfm2x5UAiOe6hohYDfiXD349p9xWEwKh6j4aisztoHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YCOfWlbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D64606A31A;
	Mon, 21 Dec 2026 16:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YCOfWlbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455151F000D9;
	Mon, 21 Dec 2026 16:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869575;
	bh=8od9FiP/fxyH72VWR6w3lvk0fHKCSWaGrsI1Rr6W3q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YCOfWlbCHwejfYWnCc4VSy5qyaTlLTyB4+kQ1WksxGmoGNH7UKZAChSzgQvOCDYfd
	 KBJdIL2bvliUSfPUc+W8Hee/Vp9j3akq+cvX8APVrTarqvnMh4Zrim5/PsFhJYKa0D
	 Ry+vNSLtCEWhxiGkmCjk+MKDoUy3UpKT3ou8Se64=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 092/336] io_uring: fix free entry check for 32b CQEs on CQE32 rings
Date: Mon, 21 Dec 2026 16:50:33 +0100
Message-ID: <20261221155105.471154009@linuxfoundation.org>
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

Commit ab5853c068b1d654d7c4a535417ca3eb3e67403b upstream.

On CQE32 rings, len is in units of 32b CQEs when io_cqe_cache_refill()
checks for free entries, so requiring cqe32 + 1 of them means insisting
on 2 free CQEs where 1 is enough, and a ring with a single free entry
needlessly goes to overflow.

Check for a free CQE directly in that case, and keep the cqe32 + 1 check
for CQE_MIXED where the units are 16b.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 93eaa2e5df159..433826cb048a4 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -881,12 +881,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	free = ctx->cq_entries - io_cqring_queued(ctx);
 	/* we need a contiguous range, limit based on the current array offset */
 	len = min(free, ctx->cq_entries - off);
-	if (len < (cqe32 + 1))
-		return false;
-
 	if (ctx->flags & IORING_SETUP_CQE32) {
+		if (!len)
+			return false;
 		off <<= 1;
 		len <<= 1;
+	} else if (len < (cqe32 + 1)) {
+		return false;
 	}
 
 	ctx->cqe_cached = &rings->cqes[off];
-- 
2.53.0



