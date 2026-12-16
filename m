Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436032;
	b=Kx9E1J2Uwnw/Cw2ci9o6Ai4A6p9oPUr3g8q2+iwiFUNgECPSlRCFuDrlGYa+7sAiE7UE
	 vqNzjK1GvhFyijW2bz7w6YUJqpSss/yvCvxCJ5CNwB3gAUFEcOXtseVKiM9CufTKsKfaO
	 D0UdQ5vxTyD8Q2OXybDLvL5Q3SfL5Imm1bfz1yll0b0JoiAlG6RY+auH42uRZCMK1NTCm
	 R/iimYEbl5M48F++0gO++YDFbMaeE2/HhRoyw1EIrPqSSMk0zzuXIkvuDGbFw34z1juWJ
	 nJCxuJv5SAidCfxSkfQ09ZRdUaPjjJVWFfk/lj+G9pACi3AyispXypoRhsJYet0MHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWUOYeAi+jTcAaUtQRjnoPGoMzwPUuOBD/qTuzD/gF8=;
	b=lGhe7BtNKQ6OST9FnD6S4/JmIrT9vb1K/9mNY0eyS7rOmc+Hy126+qM2hbsPJaPPcYx3
	 OcStBuNFYUV8MzE7o/pmz31DQw3PY4PkIMVT95iYwNayLmmmNNC0DRGIy1lSEUaBiRZuq
	 6HxTInIjTsF5ZbBy5Mm1R+sD5nlL8anZ38YyImTm1Lcv5Qh5cLl2g6WTtk3stn4HOS4kf
	 +kpM6Wr9CNoSKqZEJq7tCQ5Y3CMGc/XaAysQwxbvDqXwyUOqXC45OqatMkF5ejfnjxIUz
	 dLEhve70StVknlE5fwGoiRSniz0YBjPXDQvTSJk4vn4dZsIMwrc3tfygqYXNVhFDSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMMxOBlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D2E606A322;
	Wed, 16 Dec 2026 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMMxOBlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C3F1F01566;
	Wed, 16 Dec 2026 15:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436031;
	bh=zWUOYeAi+jTcAaUtQRjnoPGoMzwPUuOBD/qTuzD/gF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FMMxOBlXBdluQvtulUHbvU+MG8k4IBXYwZ3UaBksasIMgk9oGh1ys3jOmOYiqKDP6
	 GKhZTYM3+HZXz4+NL3oWAKNZZzPuhjKPxisXM5eOooTSZVMkj5AI9oW2CcPBzI5xTX
	 7tKgEj4ai//9mBRNPZMU1IQcFZp/pKJC6TYq+i9I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Jonathan Schmid <kernel@picomail.one>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0912/1124] mmc: core: clear MQRQ_XFER_SINGLE_BLOCK for new requests
Date: Wed, 16 Dec 2026 15:50:53 +0100
Message-ID: <20261216145405.645701545@linuxfoundation.org>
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

From: Jonathan Schmid <kernel@picomail.one>

commit dac0fab3a9dd36dfbae2d956176dd6a77e640ec8 upstream.

mmc_blk_mq_complete_rq() and mmc_blk_cqe_complete_rq() set
MQRQ_XFER_SINGLE_BLOCK in the request PDU when a transfer fails, so the
retry is done one block at a time. Nothing ever clears the flag again.

The PDU belongs to the blk-mq tag and is reused for later requests, while
mmc_mq_queue_rq() only resets ->retries for a new request. Every tag that
has seen a single transfer error therefore keeps issuing single-block
transfers (CMD17/CMD24) for the rest of the uptime.

On an RK3576 board (HS400ES eMMC) with occasional data CRC errors, which
are recovered correctly, sequential direct reads dropped from ~200 MB/s
after boot to 3-10 MB/s within minutes and never recovered. The host
registers showed only CMD17 with a 512 byte block size. With this change
the read throughput stays at ~200 MB/s and writes at 60-90 MB/s while the
data CRC errors continue to be retried.

Reset the flags together with the retry counter when a request is
prepared for the first time. Requeued requests keep RQF_DONTPREP, so the
single-block retry of the failing request itself is unchanged.

Fixes: d34124edffdb ("mmc: block: Use MQRQ_XFER_SINGLE_BLOCK for both read and write recovery")
Cc: stable@vger.kernel.org
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Signed-off-by: Jonathan Schmid <kernel@picomail.one>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/queue.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
index 5d187e063da8..98374a0230cb 100644
--- a/drivers/mmc/core/queue.c
+++ b/drivers/mmc/core/queue.c
@@ -301,6 +301,8 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 
 	if (!(req->rq_flags & RQF_DONTPREP)) {
 		req_to_mmc_queue_req(req)->retries = 0;
+		/* the request PDU is reused: don't inherit single-block recovery */
+		req_to_mmc_queue_req(req)->flags = 0;
 		req->rq_flags |= RQF_DONTPREP;
 	}
 
-- 
2.56.1



