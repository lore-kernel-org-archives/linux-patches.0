Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442180;
	b=WvsS8LIR0MKfeMS20c4YDZkwD5C8CERo6nhPhIyvsVNmTYtIPLurwVkwkHzt1MS4Ae+z
	 hxwFUwWm0tCaj8+v4W9kj7OzE+THXPZ9KzjC0CD/KMZYM4F18dkEuMRkZelbmpAH4qsSm
	 Am2AUdiJkpzhcvyacmasRLs41zxSkULamAKSJFqDRHw/Fds9oGxX2cHjUAwHleFT2cKmD
	 EFqutUWrMWjNCJbnaJWg99It+BgPxU+7jDlepBbsAejmTSacVAjk5mXgUpzJy3GGAg4ST
	 IsXfh2aSCG5PCHYCYHH03+aVcnxudetBBook5M+qty2ISh+hNKqERyzcHuDxDot8OXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9zZg9OrHpGD2lp2m+Ww13GT9/a1x9kJ1jCZIFwUPIa0=;
	b=3gGX2qTS+cLvFIFP90oGi6/uQQSz3wov+/ytrS1dUbMZFqSiROTPoSdXNqrUz5QwX64A
	 D6Rwwhs2VDpGCuIcWOz71SsXe2/JJ1u8lwQKa6B9TBhYC5sS7YESbVtA5K8SXnqSdQQOc
	 hs8GJ3+1I578Eiqbn989xztEbIuZq5T7knWehzlQRNPPnabJVTEEVZaFfYT4pqNlSW4nR
	 w32BBfIq0QULLMossQVKaRvF5e4mqBH6VS8d8kFVXxzk2EPO4fTGPNxJb0ChyqZ6x05Jx
	 TxD2SwX1BZaqabUlE8mx2r9eVccIKJCWO5JBPnoXoG0iReC8207T58TIHqnL/t2BSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O8KkwuMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2621D606A321;
	Wed, 16 Dec 2026 17:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O8KkwuMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791071F01566;
	Wed, 16 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442180;
	bh=9zZg9OrHpGD2lp2m+Ww13GT9/a1x9kJ1jCZIFwUPIa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O8KkwuMSx0mAfha1YaSnPiMxWjcjH+NTw3hP01b7r+HwJgb5dczsfBVb+tVcJkmrm
	 vDSghKYQM5Fm8x8s4knUIIie27wUwbdFiG3yUR+A7KMC7dH7+vaaZ4q/yI9RqUptWi
	 9q5c/Ay26z4gC2Zkk9HAT1rnyGF6CFV4M/n8aVWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 672/747] mmc: mmci: do not count a data CRC error as a complete transfer
Date: Wed, 16 Dec 2026 15:52:22 +0100
Message-ID: <20261216145323.498475702@linuxfoundation.org>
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

From: Mateusz Nowicki <mateusz.nowicki@posteo.net>

commit f904000c6cd503a7c81c6424dd6bbcccc4043bee upstream.

With datacnt_useless (STM32 variants) success is 0 on a data error and
a CRC error subtracts one from it. bytes_xfered becomes 0xfffffe00 and
mmc_blk completes the whole request as successful, although the
controller stopped at the failing block. Reads return stale data and
writes are lost without any error.

Tested on the STM32MP257F-DK eMMC in HS200 with a forced bad tuning:
without this change 5 of 14 reads returned zeros, with it all 10 reads
were correct.

Fixes: b79220b3e0af ("mmc: mmci: add variant property to not read datacnt")
Cc: stable@vger.kernel.org
Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -1422,8 +1422,9 @@ mmci_data_irq(struct mmci_host *host, st
 		dev_dbg(mmc_dev(host->mmc), "MCI ERROR IRQ, status 0x%08x at 0x%08x\n",
 			status_err, success);
 		if (status_err & MCI_DATACRCFAIL) {
-			/* Last block was not successful */
-			success -= 1;
+			/* Last block was not successful, nothing counted when DATACNT is useless */
+			if (success)
+				success -= 1;
 			data->error = -EILSEQ;
 		} else if (status_err & MCI_DATATIMEOUT) {
 			data->error = -ETIMEDOUT;


