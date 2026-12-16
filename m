Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439643;
	b=rBIQTVemi57a1UYDjYQf51xsGRpsA9BqRCCO9ZGnU49A70LpgLw+U0eEye2C471DoBWK
	 PQpIu8goBOQ52tUnsB+fjSWdya4vIJj7lvrTn8MCmneVsJ0ZgFreh4yJmm/NfWCvZZtRf
	 /VW6JBShHpTo1oJ7zZ4jLNzdTCWd1mwUoV3GGwvTfJ89CZs3YnuNOapCuIkR0L85rD8XQ
	 DxJmj6xAZNuw9B7OV0kQuKuQlAf9na0SOtPLBy6byUYcfxk83yYGFql5qBeG+b/wxyBCf
	 pLnunXsJYScNbD51SNJFbAnWomnAeGb81Q+3jnplVlnZuDF2w5v77gDXyxkCvZV0gIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWrMvnlLGtT7dQo+Zdes5Swen5I1aylTsGkGUDtf/yQ=;
	b=Redfgs32fmkK7rdY4Pe7VzxOkWSAwhOWEemIVENJt/pNEnSPU0iQ+jMB+jxY/tzRoQTx
	 GRqHsPfEVO5fMO9txFHZjHhJExQHi5Yz4XGvC3es41oqFYPTpr3d3aCkicUB69CmjJ8Ib
	 EwapL89IIZA1A/zUODf2OsQFKbmbPrn3cfKGHr2ocoiXDqI9MTzz7ZZJ9GwxWF1/oRDtv
	 LNR6fawydG59z0TWgh0ANSFEP4NXqSIFtxiw0A4xHf/+/brEvaHv+naSkJoaF0alNMo3/
	 Bi4wMu8EN2kJ+WpDXSCVpWOV15Qab+I2xb7lkV8rlo0gwQGuXMA+9Lrk8pnxVn0aKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hOlEmgUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49957606A320;
	Wed, 16 Dec 2026 16:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hOlEmgUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998A51F01562;
	Wed, 16 Dec 2026 16:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439643;
	bh=jWrMvnlLGtT7dQo+Zdes5Swen5I1aylTsGkGUDtf/yQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hOlEmgUWkExQMX1+pYsFLk705JmGB7xX2dBKe9TXbjUQcCQmR99IrXWf+MfjIMTk2
	 koo941UaFPk2Lnabagt4HSS0RAdYU72srRMk5zpGCHodJksMeUVY75nPacBFC7/Yzs
	 mrkTPUNM+oSdxasBe8gD7ijNUEbG672W9uK0ACcg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 771/986] mmc: core: saturate erase timeout instead of overflowing
Date: Wed, 16 Dec 2026 15:50:30 +0100
Message-ID: <20261216145347.399123427@linuxfoundation.org>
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
@@ -24,6 +24,7 @@
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 
 #include <linux/mmc/card.h>
 #include <linux/mmc/host.h>
@@ -1567,13 +1568,21 @@ static unsigned int mmc_mmc_erase_timeou
 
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


