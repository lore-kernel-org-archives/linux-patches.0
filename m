Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436043;
	b=lHTIEDi521UZgGmnWEA3LmjYwnmx3lHCj5Uk2nh02iK93WYtYfYazHD5ZnVqwaq5s3hI
	 /9QXM4vqZXWp6a8lABysKckw6zlXzXKM/Fo5jARDelxiXs5kbrJ8oR4s+V9DuygxrBu4B
	 K+tqH4BZsrUsvNsbC+I2jW7AYZ/0FcyzRB9qFrySF1yBI5iV3h0c9SaEHSkj3uhDAPIOR
	 7wZP/MZJIRrBnk+N6mt8MqsyVWn2/0YmE7f39YHWiu0ESrXkfQLhGo+zCfRhH7O8kd3t3
	 Og+gC/ykep5oldWJy+/mgFjq1jsmvJ0BhiQDNqmIvWDetj6Epp1X1BX6BVAXN0mZhnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DImv0J0KWng/lYZbkVJV+qdRzqXcWNFMYbvrEF+Vz9A=;
	b=xsfEo2/O9x536TF0KagewC9MbJIGJQDjCg5wuc7gcuzTUBhvma1SjpLJRxG1juNM2Nq8
	 RKPKI4m/EVxWT3lttTivGlkBs9T/yoLzJVbzOxhIM/twfCzL+T7Jvzv8iYqZvdWWXQWNZ
	 gXoKY7EkfEAewEMLLXD0BrI/a/uZjPFjuwt8RQJWXewMmMxWw2R/PmqIvAhko5/o0whYD
	 oKIr2DTOJiVKAVm27FAbJB6GMzWathTC/GRPBkrw/L9hOrbSI/xT6B8BNQe42bh00t357
	 utd8mHweOq71imxwnYIHJTzQOfWLjTBPma3HfW7CkvigL+8b3k1VsrMvPbj3DY4ZJMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MPCB/mEr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DED606A31D;
	Wed, 16 Dec 2026 15:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPCB/mEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6500B1F00936;
	Wed, 16 Dec 2026 15:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436042;
	bh=DImv0J0KWng/lYZbkVJV+qdRzqXcWNFMYbvrEF+Vz9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPCB/mEr0VzefF2mPG4jOVTFJWw3FNKlsVOXJ8LnemDVQ5KULTadwlMiRKfoe889n
	 d/oUZjB+aFl5mKz8B+d7Gq5bnlhCO4lFhVXzvsA1pfPhRNImei/TJ8ZPW5eMFtKxuc
	 634IrH2MRkjwJT3JF/0PsvvQNk0nxXp9hhH9pAFY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0916/1124] mmc: mmci: do not count a data CRC error as a complete transfer
Date: Wed, 16 Dec 2026 15:50:57 +0100
Message-ID: <20261216145405.743682257@linuxfoundation.org>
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


