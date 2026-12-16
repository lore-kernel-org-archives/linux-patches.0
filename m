Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444031;
	b=Ij9rOmk/P+6XcI/wZe/aLqswPmFH9ux4LVIMJIZ5K208ClwJg6E61HfWaluw0d7iGnEd
	 hVAizQlGD/3b4oaUGYOLyBjJjKjMRm0xkvyGDipHsLilwNgbeIuG5wLWVpDwy7bZFlgtv
	 6hr4IA0mu0kwycOioAIxSrBcxXbafiSsWhEc54Blj4EBn+0WZ9G//tOJqIEt66wuOEWcw
	 REvNtpTBDEbV7siMRk0mF1GAIf5zArXZYQ8X0zRX43C0YQjHDAe0Zod1d2Fo1RueUNfpw
	 7bjG4IXM7dtglZwTJZdj6qD6BhVG7CJ6UATsPUIwHfn20KhjopBUdIQ8mQbY5nZb6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uL6igkxqaSOTZxcU3MsEDyIc5GymeoJdvB6d+4Lj0Tg=;
	b=Ls1D2Jln7eoQDtb2EbLMa/WmtKrq0L9QHn+GEuk2/J5/DaeIZh8p7sQlwrMDIf3h5SlA
	 MJSiZOvQ6GzR78OBv0cbsy3QB0UgPtXa282iusQrCictthYBv+KWESWAgpknYm0l3MQ0m
	 sTSgJD2keHtS+2EQJH9F4NxkTsUFvagl4/9eK121X5GIHKPbEfMml+Hu/Gk/T9Utlt2Yi
	 kAYNC1vWTkjABcRrR9Xijzta4iurT2ZPAdjB1EqgWgzsu0pEedmRwrUxh7iDHY4+vxScl
	 FOabH/5g8Jt7IJKHuLlKRuaalRNYrCb6nwZ18IWFl3Sfj893RxQX7EByQi7rDm0axMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpaDpNoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976FC606A338;
	Wed, 16 Dec 2026 18:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cpaDpNoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A3D1F00936;
	Wed, 16 Dec 2026 18:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444031;
	bh=uL6igkxqaSOTZxcU3MsEDyIc5GymeoJdvB6d+4Lj0Tg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpaDpNoFhL+iJgA/hcl18MGwA5QxxDPycn5fCrY6bNpllNqMV7EhWNZf4/5rhK2Br
	 ZpJJ1h+ee4v+zK2LhX4yR6Is8fvlNI6ADETUHboqADzuZItGVcv3efE8qlFVmNKWtE
	 v2b1YKrgvqD4H1uQ+xwtIJznL/FVqtUMXJ7slEmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 570/631] mmc: mmci: do not count a data CRC error as a complete transfer
Date: Wed, 16 Dec 2026 15:52:26 +0100
Message-ID: <20261216145309.362607979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1417,8 +1417,9 @@ mmci_data_irq(struct mmci_host *host, st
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


