Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439651;
	b=hxiaA21qUNST6tL1UTHDcVcqT+hU6vOW2pdW74bWZo5e77xsiRrs/90wbEyayrZWGj6a
	 LKaADMiiWKyKXV8cL0TUoJ81gP1eYAJ2AgpgFMSiQqLdtd2ku/j2dZi6lS6vSxfqb9/ub
	 V6WppbC2OaS4B1PGvalDM0K+irwK5/S8pog/dIivgZS8cBnq9qdNKJGmpymV7be3YScTw
	 96SaTSlAsLxd6AfOrw1fhZQid6sftgsY219Z3smWGetUmfoJDQBP1THiUkAPkUCU8RXtt
	 pwEoMMGuRY4npsncwoAO7f9ZU3mot31FlhT47CsNZBNVagemRmTPsjpHsuigwZNWDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUTQKruat05RbhmYzpGEY/xfvYGJzurrnZ/oHrH2P6A=;
	b=Uaf1s6pqKuS+QHW8zW3WNkwZJx33MxlTQ+rT/yBkEzkPbh8C8HpSKB3XSbJhYVA+CoG6
	 o6tRstmXx7kF2CGRY/KO8TzloXFimhIcgj9lakrUqT5HecxcjtaDRazygUL0YWy1kvBA8
	 C541lGAi9NqukjtrNLkN/YtXpezEhGD2f8IUtm+9lVk/CEL+dWz33WOgCF6cVXrCpo0/Y
	 H/y0CCNuThPpsr2v8l9JdgZdRDbszWil06VyXEZHJYVTE2ieQHbjzE5uq9yFeauci9Hog
	 xUZnur9/F/rNBwb0vGzb+rhmuC9Pb9T2FpC44tqJrkAbfJKibAMyIM9xpS6rNmPRyXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rU0IvQj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF505606A31D;
	Wed, 16 Dec 2026 16:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rU0IvQj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4041F00936;
	Wed, 16 Dec 2026 16:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439651;
	bh=oUTQKruat05RbhmYzpGEY/xfvYGJzurrnZ/oHrH2P6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rU0IvQj0A+7ZV49mactxCW5Q3ZCziUpQq8nvHkdd1P2KSWudWNE1RstSQLgGbUqWW
	 nAnEMlyzPaOvU7BYjkFT4nbQ6i1GIRz5tLIeGFJy/fiNZ9gboVaiVIxfUhVLAn+Qgl
	 b2YlO183ZTAXYnFSC1tap7NQrZsTHCWFGKZGF4Nk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 774/986] mmc: mmci: stm32: release the delay block before enabling it
Date: Wed, 16 Dec 2026 15:50:33 +0100
Message-ID: <20261216145347.469523317@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


