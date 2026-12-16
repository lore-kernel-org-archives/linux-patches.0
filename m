Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443969;
	b=NP/t0cxM0Zz4Y8onfHDGW4oO4iZnkoYrIHBg+Bo1ApuqJkhDnpFQkQpkjf9UvOmT/aKh
	 AliczreVVWGBF02Fi8Le0ha38mOTiz0VgIdZNnOsx45htri7J7LWbpfxDvcZwvuu84hZ8
	 aA4ICcWRgcgd42+s9QJyFDDHoh3rr6XgSncV3gWEF0O42eIk4WDgCTt9IYxqAGLCUw+cD
	 BWs6GAx7PhfIlwzyZwAgRwKLBgLupigYLl9D24F0MVLvR24p0GUNZIDUHw+BR0YD+IU0P
	 M1S29WuY/NmFpw4ZrfIN6Spj06WwBK1iFMk8/fnUEG6JtJJnFdExpkYQa13iDsh1djw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EeyvCeCOmnignFJc/td8nicC1VxlwpbAddDNO8J4lEQ=;
	b=KqNQQ2coh8BrsyTb0RUCBSXG7KIeaKr9RvZYD6mMVMCGoe8x8gyVwC0PVmXpbj57GOUi
	 ZwCJ763oe98l8aPfIyJgU6EyljhbUZbs5ZBTCn5K9kkHUw9TgfLRdt/CsNDKzuMwqZDIa
	 /0XSKfhW6Wzmr+sMuriZ7G7KrXL+wmbLkXJL5CH78Zzt/as+nWuDO8SGBEroYzxrceKG/
	 FwUVJ0UDlZ3RNmatYpvQYCd1IjLGlQsIv8hGJKena7OWoJJOKtcSwZXbQxRKn0xKpwBZg
	 UcXH8lepza107aPQoD4HzHl96P2VqcfCUtRC3dIwczGLuyMWJ8tWeC/bOZfTl6JTZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=taIYlZyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D50606A31D;
	Wed, 16 Dec 2026 17:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=taIYlZyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848C01F01567;
	Wed, 16 Dec 2026 17:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443969;
	bh=EeyvCeCOmnignFJc/td8nicC1VxlwpbAddDNO8J4lEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=taIYlZypz57zSXNRL24jn6TexIOvJqpd5N9ws2lT++ChFyi1kLJtNfKEXshf89Tci
	 rY+5yhxOFAWoOyBnGO7yDal1jY9401/iHQFqXYVw5HVa5B10vyFGeBzHZa8n5aGfRr
	 o6JaK41gsiCBgYm2Dd/TXpgzh99NiLl3oRHqNCR4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 568/631] mmc: core: saturate erase timeout instead of overflowing
Date: Wed, 16 Dec 2026 15:52:24 +0100
Message-ID: <20261216145309.313339500@linuxfoundation.org>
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


