Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445657;
	b=I4qu6D4OsH859r2/keS/Of6A5wbv5OU4xtFv9YQ/VpzS0yCSH8o340OHGx0ci7IofuOP
	 Vh2QHQqWZBxM3Xv4ipMTGEjzI/Cbzds3qm2SZ070YjyNszEBR3hhQOFpLidi64h4odDOn
	 081iOMSiLI+g0vOS8f5X+1nE7186GY2byZxTGPwU8dNXUbth9VJK1ykFLUBZofJxj27SY
	 tMTdDunXRg7q8IC5YtBc7uTa7mj3//WroE/pjoDkWQE9XD+ZfQ6/n1jl9GXt59hISi1vF
	 NfZ0A+4AgCZOxFFxOsIWPYH/OcwZz8JDWsEU1z4G99MwUoSN4XCdBc7Cd4ik2hzxV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u8AjYsyGuNoioORmvko97ytdQOwEaxi5O4hFk2JbeCo=;
	b=Tv1VcBE7h0MsjdfRlHEC+4XWL9gQ8bDaVzFMeCGFDPCpolaL+olV+671iNDqKV57nXCK
	 aSWxJKkxoS6IirLp7jM2uDR5tMhQBS6HQ0EI/lL+4sD0eWpkCEfdREyjBA/llX93TBFrx
	 4hH4blc2HWph0mwifFDxKaSb52anLb3P81L6QEnsyHosOe+GWRE3FWo/fLTglIYdgnmsE
	 N9+cydaY5kVeMEKiDC1Bt56ODWz0DbHle/QEXbTLujlnGdQaJdczwJmgMpod1jNfUZf/C
	 CZYWPdBPNRZgfXixzHj/0GCzQiG0rQhwvr2gH4KGzxL1u+ZZFox4csAwHZLLeRDE2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krxAgr3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E742606A31D;
	Wed, 16 Dec 2026 18:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krxAgr3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E0A1F00936;
	Wed, 16 Dec 2026 18:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445657;
	bh=u8AjYsyGuNoioORmvko97ytdQOwEaxi5O4hFk2JbeCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=krxAgr3FZbT7FaIK14WyaCNcavgGf2hZTaUWvjkUZ5p29aqmQkaY1JBTf31ofq2s2
	 TmgmABT8UiNqVfXpnddSwZcGMIG+nUcPIqV66Li2Onw7za5eN4bnzu6ip9dQeo/ftY
	 LR6B8QejooGD2W6IWvdvUcf7BEVyIq+SBhesYR+c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 499/540] mmc: core: saturate erase timeout instead of overflowing
Date: Wed, 16 Dec 2026 15:52:36 +0100
Message-ID: <20261216145259.997652041@linuxfoundation.org>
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


