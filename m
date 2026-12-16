Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445549;
	b=WHTi0O3loV/OgitwuRAlFCKFmJBWa5NKlSzNC2fggAoIW4kFwE4JbmPq4IopbAOGKDRi
	 P2vXvNUi4kHBuzN/nOLF1I9sdBLxaiCDSoYzVqYNKb0tdsnckd8gV0GhHUs/q9tcjnGsP
	 7fZ8CxKEEg8aBGVfwKbGD1nEE1EupPaaSa+0SeZSlL/taJTH3N2oeWoQrDkeSGsGSWIYK
	 3o+qwrs76SyKx+n6miq9ltTdPo6C0s4WCB/IWZ9LAC3igYVtCkrDlQUD4xOsYX8hDSrwa
	 itGgEs/ydlVJ0BLUH/Nf2G8xGQO0vCy5609s2lsTp7WidwYxghOFm7jYUSFWUAvSeIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ua4iBQYZKrO/i7rmf3F1qMsSRijKG5prM2QkbQb85QE=;
	b=ksYgLV46quezygjZ1TOaFpCfrChpwE1P4kjC3bXC6kQ+nUXNBNFjaiEDy+SUPsMvwj2+
	 0N/qxSuhuAEvDQvtd67SavEvrHnstPYqc/LtkVMISEw2GbaPvHw0Lr9NrI+EOHa0T353D
	 TV3HWp43+GGd5GrDAe2Oc+T1/NpjZKlVw2mM9qihGRNhitnRFE1nlldSqf10nojiJ6Tr7
	 nakCHpO1CDtskmQjCEDGTVvcTDX8woPhr7ekhQ+2/72wL135U9sqcuPi3/zP1dKFrZnCY
	 V3TOfPtKmsO9Amz/loAX3QlDE1qfGgp9ARCpXgfVJJWCSBcR4uf7YbxE/7fdVHhLwRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPNvf4pC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF2D606A320;
	Wed, 16 Dec 2026 18:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPNvf4pC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC751F00936;
	Wed, 16 Dec 2026 18:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445549;
	bh=ua4iBQYZKrO/i7rmf3F1qMsSRijKG5prM2QkbQb85QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yPNvf4pC1eaCUKcQ/19rdaBLYEj1Lh2uLo/ccTN95VSVpsAj6pntlbikxDxUA3voX
	 gxVf6IRO6U5A75hDE1aAft1yBUl2vBVNwAr1fv83yons2TKyc5Dz1e5o97tJmSWjav
	 GX82x9qveuiRUi1W7/PNAhygDuPpryx6LsNKX5Hk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 501/540] mmc: mmci: do not count a data CRC error as a complete transfer
Date: Wed, 16 Dec 2026 15:52:38 +0100
Message-ID: <20261216145300.051603320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1310,8 +1310,9 @@ mmci_data_irq(struct mmci_host *host, st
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


