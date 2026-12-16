Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443496;
	b=kuImfJG86zUe7gC6RqR7C6Y3C65l2cWO8NgggTX/bLQCuaJRyqKEApnMFEdEIeJv7/Qb
	 VJtESUkw+tlZqlZvkeDuRNyHVTEwUkQN1EEXekiEByiOvbbbq6aI98MPVDoYtye7mGASu
	 NwUHYrXLMSLlqKAsd9DIXrRM18pDG+5prMk0Cp/Fqz+oBLwNgtkyEuVjAPQlkPbeXPysR
	 0yMlmfJz0sdcXdjNO9eUPMry67nEVsKDRtEwzyj1KaZJ9wv8aBgem9tAD7HveBwtUC/WO
	 sd13Xiy83h/LK0otNDP7I2vPdeD6MLIW0IdmfH9yeNVOOAvFcaAMqslNGpECxIrDttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DZVl+v5A8MlhVR+FLA/wwHgI4TYHMAYIJvHpK5ysTx4=;
	b=mZ2BXGqH9nwGXK+tXrFiZ+CGs/b6Rb1zqpWEFOpJydNy33ugGfKJQHNiLC3vvWa0cgO0
	 Fi/7EOgiNcebi11ntezLCiN2mQeYeUdklAADlFjqJ15lK9iPJXpOdlhm9KDm6zmMx/jMv
	 oE5VEMu0ZjycjO4b8lb2ZlxEueN++dW/IQ0UhRe4APjpm+LDqFKcIqC5+inEUwd5TZPlR
	 7ZKeOJ6P1cezEHd0FVNkzhdsBN1ZbW6K2MxqZ5R6093oelYLsAxEWUbcojq45ZFkKrLGo
	 Ne2F+FUHzgOft+oNC0miO386ob/094nIHfUmpgNOM62HSttttuwM1zFCYZ0z5LKQCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUvbbQX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43284606A31D;
	Wed, 16 Dec 2026 17:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUvbbQX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B311F00936;
	Wed, 16 Dec 2026 17:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443496;
	bh=DZVl+v5A8MlhVR+FLA/wwHgI4TYHMAYIJvHpK5ysTx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KUvbbQX3GUFp/SnUvCGMqPjWK24Tk5L+iZ8hpNwwixsNw2qtATlSJG6KxC87hUQT3
	 L53v2PSNWHl7aAAZWkI+kNPw/UT46ic5QeBemDG9CFwvJ0JpMhS3GZE0omVmi61Yr4
	 zpUip/2/PqNvbqXkfR/dxAnTCaM0IFTKYPjHFoNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Igor Pylypiv <ipylypiv@google.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 368/631] ata: libata: Rename ata_dma_blacklisted()
Date: Wed, 16 Dec 2026 15:49:04 +0100
Message-ID: <20261216145303.846371223@linuxfoundation.org>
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

From: Damien Le Moal <dlemoal@kernel.org>

[ Upstream commit f209d8ed5249691076a3b425667a1bd94f90887b ]

Rename the function ata_dma_blacklisted() to ata_dev_nodma() as this new
name is more neutral. The function signature is also changed to return a
boolean instead of an int.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: Igor Pylypiv <ipylypiv@google.com>
Reviewed-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 3035411e0f192..108654a6529a1 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4378,16 +4378,17 @@ static unsigned long ata_dev_blacklisted(const struct ata_device *dev)
 	return 0;
 }
 
-static int ata_dma_blacklisted(const struct ata_device *dev)
+static bool ata_dev_nodma(const struct ata_device *dev)
 {
-	/* We don't support polling DMA.
-	 * DMA blacklist those ATAPI devices with CDB-intr (and use PIO)
-	 * if the LLDD handles only interrupts in the HSM_ST_LAST state.
+	/*
+	 * We do not support polling DMA. Deny DMA for those ATAPI devices
+	 * with CDB-intr (and use PIO) if the LLDD handles only interrupts in
+	 * the HSM_ST_LAST state.
 	 */
 	if ((dev->link->ap->flags & ATA_FLAG_PIO_POLLING) &&
 	    (dev->flags & ATA_DFLAG_CDB_INTR))
-		return 1;
-	return (dev->horkage & ATA_HORKAGE_NODMA) ? 1 : 0;
+		return true;
+	return dev->horkage & ATA_HORKAGE_NODMA;
 }
 
 /**
@@ -4495,10 +4496,10 @@ static void ata_dev_xfermask(struct ata_device *dev)
 		xfer_mask &= ~(0x03 << (ATA_SHIFT_MWDMA + 3));
 	}
 
-	if (ata_dma_blacklisted(dev)) {
+	if (ata_dev_nodma(dev)) {
 		xfer_mask &= ~(ATA_MASK_MWDMA | ATA_MASK_UDMA);
 		ata_dev_warn(dev,
-			     "device is on DMA blacklist, disabling DMA\n");
+			     "device does not support DMA, disabling DMA\n");
 	}
 
 	if ((host->flags & ATA_HOST_SIMPLEX) &&
-- 
2.53.0



