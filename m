Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442262;
	b=tgs9feV/ISST/8WQDboDEfb/pzHX2WAYt36Qm+O3pSE2ZC+L17bA3hi1p3aPqkUOfSn9
	 rvTyKvqFzyJNvIld8Gb41bWWgUfrtdBBlC4UHlxIoePFMzWq1I4EoJ/sTTLKjuxaBaC1I
	 xtE5gz+ggpYu/DAMxdnY6+AdphUD9Y+kaV1qJM9mLQDUOg3pTxtl4NHN0LJ4Qi17jbLAX
	 +UdLYO3z49Ev8E/Oof5qJ4khEfOI9/UULfNdvXJTkzVMJvq/ybM24RXm0GaXJDeEcloo8
	 c+Qx4/G3Oh+/1vdty35Nf4KnUf9PQEzHm5QYgUci3U9p+bcCJC+ul6s5gw3X4OnkIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id8t8dM5RswNKp9mQPziAhXBLjhXv9/uv6jUwD71lfw=;
	b=i03wsTvDjwiX3HEQUmwH5n3HsNwwc4ELuCFyJ1qbFx0p2cmBrfDmOD1q4Dpmj9/Ug5p5
	 Cg3XAeK0X7RDfVc/6Gr4cJdG9OvAmjFKdx5cL912/8eDnpdBsuGvdR0Tp4c6eQxJAbHc5
	 jTRrBgTn/DfpgSInW4NZB8i4WFRqGBDbFUbQryJEMnCHaLYGS/XPrFHaGQ+aY5cpa5rU4
	 J1fh/1/y3DwmTvo36p/n+Yg4o844PldSuw1EMPEAUcK+NfN3UjSetscFWmnisUaGH9u6E
	 5N6YiLPKEvipeNtCh4KczHDO0aM54muCxjLEq7yVg6GDPA1h1wGNm1tX9YsPG629dFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGcImgBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5E6606A321;
	Wed, 16 Dec 2026 17:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGcImgBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048C31F00936;
	Wed, 16 Dec 2026 17:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442262;
	bh=id8t8dM5RswNKp9mQPziAhXBLjhXv9/uv6jUwD71lfw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bGcImgBye8kY1RjUaI0ATpUXgoyieavA3qePP/DimXTem3cuuHk7fcVkZEHLYeOti
	 gxguxG4tCyj89a7R2KeTR1Bzmz5jUSLDPL/FsLaumr9fDI5YcSij55Gn98oTXOSTSy
	 QiCgJJGq6XGnfV88oUPWUnwTMfJzHSxHggBKeJ7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 670/747] mmc: core: saturate erase timeout instead of overflowing
Date: Wed, 16 Dec 2026 15:52:20 +0100
Message-ID: <20261216145323.452295827@linuxfoundation.org>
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

From: Michael Haener <michael.haener@siemens.com>

commit 4f34c36696bbafb7d3c94e1f6a562665dc791408 upstream.

With MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME, secure erase/trim requests
are no longer limited by max_discard, so mmc_mmc_erase_timeout() can be
called with a qty of several thousand erase groups. The timeout is then
computed as erase_timeout * sec_erase_mult * qty in 32-bit arithmetic.

With 512KiB erase groups the block layer limits a request to about 4096
groups, so the product overflows once ERASE_TIMEOUT_MULT * SEC_ERASE_MULT
exceeds about 3496. The wrapped value can be much shorter than the real
erase time, making the busy polling give up early with -ETIMEDOUT. No
card in the quirk list is known to reach that limit today.

Use check_mul_overflow() and saturate at UINT_MAX.

Cc: stable@vger.kernel.org
Signed-off-by: Michael Haener <michael.haener@siemens.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/core.c |   19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -25,6 +25,7 @@
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 
 #include <linux/mmc/card.h>
 #include <linux/mmc/host.h>
@@ -1539,13 +1540,21 @@ static unsigned int mmc_mmc_erase_timeou
 
 	/* Multiplier for secure operations */
 	if (arg & MMC_SECURE_ARGS) {
-		if (arg == MMC_SECURE_ERASE_ARG)
-			erase_timeout *= card->ext_csd.sec_erase_mult;
-		else
-			erase_timeout *= card->ext_csd.sec_trim_mult;
+		unsigned int mult = arg == MMC_SECURE_ERASE_ARG ?
+				    card->ext_csd.sec_erase_mult :
+				    card->ext_csd.sec_trim_mult;
+
+		if (check_mul_overflow(erase_timeout, mult, &erase_timeout))
+			erase_timeout = UINT_MAX;
 	}
 
-	erase_timeout *= qty;
+	/*
+	 * With MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME, qty is no longer bound
+	 * by max_busy_timeout, so the product can exceed 32 bits. Saturate
+	 * instead of wrapping to a too short timeout.
+	 */
+	if (check_mul_overflow(erase_timeout, qty, &erase_timeout))
+		erase_timeout = UINT_MAX;
 
 	/*
 	 * Ensure at least a 1 second timeout for SPI as per


