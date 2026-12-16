Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436037;
	b=iYn9a+cH1lrxJPg0pCw92LIEf6cmFOq9deQ/RQnTDUO2u988pKJYt1Cb/IFn77u05t2I
	 N6pT4s2EpGRR/BO5s2O1wuGDJqB2jLMhjysRUBzE8EdkNyZt+7+QOU4jplqwA8xdf3LPd
	 ZXL4fgpw+Ox10M9p4vhBKPxP55mXmEmURmOWiRpoyMssPYeaezCAQdK1ebMudX8FRyu/M
	 Gq4ZGrgt+k2KritQRvxThb9+avv3bWm9ZRQg3Iey7RememXGyO9JY2bPnXT+Csjv4lr2E
	 2TjH8Pi6GsUh++lyD7Al1gAardeZs/v9k/QkZA8AnPY6L20YjQM1idKwGDziTE+zJ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+wCbjp15U5lSsg+WRwuxvZndXK9jEZqftWIlQYrUTuQ=;
	b=aABH8U9/W29E4/Ums4CJ5T7WcjeAzGniNANdInmYFn1LhF+Dk0iMo+XIpnJREclt2MD8
	 onsNXW2JQPwkF5EHrOdycPn9q0HKHFVDuGscxBfWC0NNo1EpDYATzN159PU6OMeR/MHp6
	 JS5f/6+V9gVEN/4WL/0Ljh+HxpuTU8OdOt9IN5fnpA/dpI6hgrqpXyVln67mtS8hPa2V7
	 LUqAa7Xz97L6gTvSogHWz43k9dRVpdzW+zH9tXO0104ezwsebqvv0KI+bC1x+XApeWL36
	 joL6Qov8KmoCvGwrnNzzurX0zESoJLDeMdCostHP9Ay+c8LLy+fooFnOh5mmiNP5uOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QZlpzC9w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB641606A31D;
	Wed, 16 Dec 2026 15:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QZlpzC9w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5C791F00936;
	Wed, 16 Dec 2026 15:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436037;
	bh=+wCbjp15U5lSsg+WRwuxvZndXK9jEZqftWIlQYrUTuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QZlpzC9wu6W6he7eIWqYbKioygv0hgWhbcP4S6dVxRhu8GQgMJwD9c/T+vL362N0Z
	 mWz4jKRv7Xf3qIWFfq+fcOehe9b8Fxfksbjrccwo7aD71XvX/gWlcm7XFA6ccZrs+E
	 lUNBK8VFjCOTlQ9x6mMGrjLRjCwILvHLx+PAlCHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0914/1124] mmc: core: saturate erase timeout instead of overflowing
Date: Wed, 16 Dec 2026 15:50:55 +0100
Message-ID: <20261216145405.693816406@linuxfoundation.org>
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
@@ -1568,13 +1569,21 @@ static unsigned int mmc_mmc_erase_timeou
 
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


