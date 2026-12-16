Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442211;
	b=XAD/0pIbNAKkxBX0KdqDsIDlzezgjgaXO+J3/DrtmPgeRf0/TOF0aK1FwzzTsouzc/E4
	 1e1mH+7FHQsa2lCFQwH3H+BpnfyhifA4y6aLlmA/hnePz8HRMViW5bO8gW17mN/wIfgqO
	 78R0nAljWmD3Popd/PNLkvbQoFuEuSI/qmuLL5x209XQWebcI+hok4p3OdyBjXPjFse2x
	 wyPrP78f2GQiv3fy8UvB3rXl2QU0tD9vXispVHePdTLbsVJlIDpvjIP9ge/tVcC4zsIqF
	 BiOK7Di7VhtzSGKa1dkKfmMUx+reGARmoEYHCXhJ8FD0sHoSaslEd8HPDGzkZF0WkSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2RjrKxjZXAB4xrpPr206lEjYCOhOzyQMOP9sGi1wHu8=;
	b=k9glj1LTls7aFNPMR4C3FZTTgGL7NMo3XMmEnioVB5tEKVhHwUKSXr3XvbGtJNQjDI1q
	 QEvBKih3mXGJkTg4/he+P3+E73rsYVMG+ejLGN0mPygxVTrXdD7BWY6PMX4l9CQg2PZuQ
	 7SJHyvbP0inHig3nTcWDpKMr/vooCpV4hOQOfYHtDbP2YqGnWOFTkpvMT1HeD7zDsaHCs
	 /3teX+cb+ePiuV4ePEbSc4GRLyzfo+M03kY7djo5E0ew44lBV6Dx1EfsOa1YgjR+pODR6
	 och5DSgHrlF+lgl7oZ6LsGooebJTN47T9gfuD3Z55laUQKF26myWOAsO4CqSJwhbvpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwNgWIo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C89606A320;
	Wed, 16 Dec 2026 17:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwNgWIo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570311F00936;
	Wed, 16 Dec 2026 17:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442210;
	bh=2RjrKxjZXAB4xrpPr206lEjYCOhOzyQMOP9sGi1wHu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VwNgWIo+/2XPs7uKDHuEIZkHsrQXZfHiMF7GSwA250PmRsJtb3YVOcA2szoKA+UAJ
	 qgs7QzmymefWUNQjfBVlQm3nZ1B+DsOBNWKJSCtOYGs+4L2jqqVtHEBpyGjyNXDGIf
	 KtrZ4lZ+Zk0TNNpuKJKgXdgbQCF6HAQK5HaAs5c4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 673/747] mmc: mmci: stm32: release the delay block before enabling it
Date: Wed, 16 Dec 2026 15:52:23 +0100
Message-ID: <20261216145323.521998527@linuxfoundation.org>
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

From: Christophe Kerello <christophe.kerello@foss.st.com>

commit ccb009260323af2b18b7b51cfcbd09938d7d7b97 upstream.

The delay block must be locked on the last frequency set. To avoid it
staying locked on a frequency used before, disable it first and wait for
the lock to drop before enabling it again.

Fixes: b5c3eb385797 ("mmc: mmci: stm32: add delay block support for STM32MP25")
Cc: stable@vger.kernel.org
Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
[Mateusz: reworded the commit message, added Fixes and Cc stable]
Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
Reviewed-by: Christophe Kerello <christophe.kerello@foss.st.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -537,10 +537,20 @@ static int sdmmc_dlyb_mp15_prepare(struc
 static int sdmmc_dlyb_mp25_enable(struct sdmmc_dlyb *dlyb)
 {
 	u32 cr, sr;
+	int ret;
 
 	cr = readl_relaxed(dlyb->base + SYSCFG_DLYBSD_CR);
-	cr |= DLYBSD_CR_EN;
 
+	cr &= ~DLYBSD_CR_EN;
+	writel_relaxed(cr, dlyb->base + SYSCFG_DLYBSD_CR);
+
+	ret = readl_relaxed_poll_timeout(dlyb->base + SYSCFG_DLYBSD_SR,
+					 sr, !(sr & DLYBSD_SR_LOCK), 1,
+					 DLYBSD_TIMEOUT_1S_IN_US);
+	if (ret)
+		return ret;
+
+	cr |= DLYBSD_CR_EN;
 	writel_relaxed(cr, dlyb->base + SYSCFG_DLYBSD_CR);
 
 	return readl_relaxed_poll_timeout(dlyb->base + SYSCFG_DLYBSD_SR,


