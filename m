Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436046;
	b=QKfp6dUmBLG3T8Z9GnieDnu9jcN9nHTPEZP9wLRz1HhhmdMaRKBEdZUbPF0VUCteIBfS
	 WCdwG1gpKfM5S9DyAYVVerohciI4S+g2aKuTvR5QisRZuGmxXjjq5+h6HWTB7pd7po5wS
	 gVTsWBLMteMX2bJLRwDN7PGb13zH68OK+MdH6Qy9SrHrExCF2v0UOuka8Qq7C6EQD09xV
	 zMsaXfg21wXhGKFvkcH3tH8gxnG0oai5LpMk4t+CYSW8S5ldT8l+Zi02VOuMwa8Ei3h2n
	 JpW2rbqffp1p9Jo6fTuVfJDR0/yGa+svh+rA6No3GcUxHQKNln1bKuR3c2vgzHcDBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7MJWkUbmpxDm9syYbHqq5VcnHc2DRumYYqb/OxvCNQ=;
	b=l98LzpdXDNFwtbeCN4hdY3icpqn0BG+G4zuKczu2hyi1/ENl80Y50Ig2oMz+wgkA9M7K
	 SeSYnzaGMm4C+0NjoMe/Fk/ANUxG0wk5zHgkUgPMA+kmxSlAJX+0cPZH8F8vJ4b+zfwR2
	 bsHF5KFwV781SzdlFrHAuB0nEuBdohoVfITDTy1HlX4Iz600PqBQlOf25/p4nOpyftCKD
	 KEA/ZKTps8AeWOzHOCuZwdcLu1JIdtWXyp5ItN/O9blFuJCSsfxseL8jsFllHW+mECGew
	 /QBMzAMVol4m8ph0YV0SLoQ5DQoXV6b/ZLavMXhbW9uWTnHDwjsTSpFu8vgaE6l/63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zypsGp0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16215606A320;
	Wed, 16 Dec 2026 15:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zypsGp0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1151F01562;
	Wed, 16 Dec 2026 15:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436045;
	bh=Q7MJWkUbmpxDm9syYbHqq5VcnHc2DRumYYqb/OxvCNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zypsGp0R0x5dflMZfV4cCLJbBsrNMPuhkq8M1d/ynO/zj/3nMqNJ2OzVYJx48JzJ1
	 uvMO0qCFci7IsW7NxYefmlK/fdYiukpSGtHzya4K8mc7ehriof4swhcfqoOjTTDZaP
	 VQBcNBeij0hq1gVu8fWeeJ296p30EtObTvUSHsaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0917/1124] mmc: mmci: stm32: release the delay block before enabling it
Date: Wed, 16 Dec 2026 15:50:58 +0100
Message-ID: <20261216145405.768252963@linuxfoundation.org>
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


