Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444063;
	b=SuEBSepe5R6Z1W/dLvzUOoudkHfpM/9fjx85PWnwTg/Wqw2yzQEOjKHRGL36YW93c3pT
	 iAJ1lpL2NVUvvGCDyHdFXvmpKb59TjSuqOgKmCvEVqato4UKt+5XAug17BAURcoFlr3Gb
	 3qZtXBa3O2AuXfZC1mRJcW++7GU1atN0fbVlApDVlUbrDMJqp6XLJa/FoyHjMC7Cvb17R
	 QYg0R7NDHOP52B34Iwe9APbZ3zrkW83j0flZh0vpAvSjolqj/nQV+fDnYutGOBlQ1GU16
	 LzhDORlDjwwRdgbAOSrdz9fifqXJ0H3n77+XWvi19gn22Zm0+OH89pjz3dC6wjX0gNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aa3weVS70L1ZLJ8xfe18fFS47KOPNOxRE8A2F/wvMKk=;
	b=0wyJcx+xkGxNggn/U/yYU1k7CS7K3vlGUuokAQLH+Bw/Fm6wIKYg7I9zvPc7t/5xqo43
	 k5ERG/D+YryHp4b2bjwE4kpyo+mzpYAe5TbxKmA/MUC6VyVg0Z1ETwNkTaNW+tCHs9G5s
	 7yRxiixklcmHQKedhPSNQB2qkRmafvIBk7JbLBU6jMCk8T3sYwm+bgNnYYD4XSmORrNnG
	 /xdN2OL3aZEC1/2tRjW6RHkLRgQ04017PcUgBJ10csvSgnp13Dw446esgGEN9XFHkqx1s
	 ciy3FZV9PefLCXOPaoiI/ql7ghZrXjMVFrf669LpHdT9YWaTJZGdnhhc9j3kDwTZBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tEJiSmih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFCD606A33A;
	Wed, 16 Dec 2026 18:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tEJiSmih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F00936;
	Wed, 16 Dec 2026 18:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444063;
	bh=aa3weVS70L1ZLJ8xfe18fFS47KOPNOxRE8A2F/wvMKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tEJiSmih8zHn7S+C4HMkCzz1iN/9XgCh75jhwTCn705ogEEe5os//3p2BPW7W0Sog
	 vbPw8sDRqyEhYmYT8jOVlRgGHECD4ErgPBWPWS+JfMom6VhrfpfeJ2DU36KmuBRD1b
	 0aOGYnjmOtX+facLm9GTchieZeqXH8UKIiuGckZ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 571/631] mmc: mmci: stm32: release the delay block before enabling it
Date: Wed, 16 Dec 2026 15:52:27 +0100
Message-ID: <20261216145309.391462885@linuxfoundation.org>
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
@@ -536,10 +536,20 @@ static int sdmmc_dlyb_mp15_prepare(struc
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


