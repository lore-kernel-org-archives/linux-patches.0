Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869430;
	b=hReTmwNLjeVu232o9amAFitjZLehnZNsdB+KZXfFeqT+k9Opl0S0PyK5vRzsEZxFCZ+I
	 /HTT1Cd9diaeMtwkv9l6sCtDmAW5OxN4CE40pZwhCwd5umUTqgmIg15P36evTECHJ2FjR
	 cQeX2qX3V+4rMc8bhelyyJK3azzNP4LeXVHe7o9sf1Kf22YG4euXlQF1aQzs+PrRaMA7p
	 zhCUO9ftjX4fcNRWiMlT8cws6xuVl5FZI7obKKJaBZFEGuaTCQdLXTMVPIb5AN6yzA7lQ
	 b6724xmrU8HgW8vGUxgTEA/fCxwUFzSJpX3n2YE45kDPEl1EI0K5I0HmAcmLlLNDlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3zpvT/scKauCpfWKYji35o5CfSoZsyNJUJPZQpbu6L8=;
	b=s4gs3rbPKOGKr+ZvQKQuP/Qr5DNsZPfYIsIUk9ZSHkXyJphOKeo1xCzxrtVqAixHjqNc
	 9G2vFnFat94yWx2b8ohfPqUr14x2S1q2xLZkJkMB5Gpf0LYzC7CrZIDnbNWnXun8QFlia
	 fEQ338hZJwFW/4rpZQFY+yfdMuw3TQt3AbpNeKVmm+yp5v1jwWe/CeV2BDwOPOW/DPdJ/
	 n4SPeELdRSDtPLzOKSXTQyi2g8o/xYS1jfP7i671TLakoVfgejD00ZxBjXLocyZvjZpcY
	 HAeX0p78Es9PhIswJjyz4TTO3PV2JK3OIi1dpGthOwXNt7mX9Y0uGfIaFt4OPoQnwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SnLcWdCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B606606A333;
	Mon, 21 Dec 2026 16:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SnLcWdCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8CB1F000DB;
	Mon, 21 Dec 2026 16:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869430;
	bh=3zpvT/scKauCpfWKYji35o5CfSoZsyNJUJPZQpbu6L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SnLcWdCqPG4LiyWeeeQPVG03pCHT0WUp5nujWnHhr89LtOGBioJlCMcXGO3Psh99g
	 Vabg5lBTeN45vmJCikqo6b5l8MmW4sm6EGoPDTXx+wnlLaebSs1m5PVP4rq+Xi9ybz
	 kGJJ8t9iE9kASeFI1x4vwXIVbsvZ6YpdO0fLwFTg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Broadus <jbroadus@gmail.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 009/336] tpm: tpm_tis: Add settle time for some TPMs
Date: Mon, 21 Dec 2026 16:49:10 +0100
Message-ID: <20261221155103.533889526@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Jim Broadus <jbroadus@gmail.com>

[ Upstream commit 661f4d304960e3b093fae5211504e0e8c9fd4f23 ]

Some TPMs fail to grant locality when requested immediately after being
relinquished. In this case, the TPM_ACCESS_REQUEST_USE bit of the
TPM_ACCESS register is cleared immediately without setting
TPM_ACCESS_ACTIVE_LOCALITY.

This issue can be seen at boot since tpm_chip_start, called right
after locality is relinquished, will fail. This causes the probe to
fail:

tpm_tis MSFT0101:00: probe with driver tpm_tis failed with error -1

This occurs on some older Dell Latitudes. For the Nuvoton TPM used in
these machines, add a delay after locality is relinquished.

Signed-off-by: Jim Broadus <jbroadus@gmail.com>
Link: https://lore.kernel.org/r/20260526232245.5409-3-jbroadus@gmail.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/char/tpm/tpm_tis_core.c | 6 ++++++
 drivers/char/tpm/tpm_tis_core.h | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index e831b849f9ae4..b8dd419303abd 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -178,6 +178,9 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 {
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
+	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
+		tpm_msleep(TPM_TIMEOUT);
+
 	return 0;
 }
 
@@ -1174,6 +1177,9 @@ int tpm_tis_core_init(struct device *dev, struct tpm_tis_data *priv, int irq,
 	if (vendor_id == TPM_VID_IFX)
 		set_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags);
 
+	if (vendor_id == TPM_VID_WINBOND && device_id == 0x00FE)
+		set_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags);
+
 	if (is_bsw()) {
 		priv->ilb_base_addr = ioremap(INTEL_LEGACY_BLK_BASE_ADDR,
 					ILB_REMAP_SIZE);
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index f2c77844062a8..aa6d78898ef31 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -90,6 +90,7 @@ enum tpm_tis_flags {
 	TPM_TIS_DEFAULT_CANCELLATION	= 2,
 	TPM_TIS_IRQ_TESTED		= 3,
 	TPM_TIS_STATUS_VALID_RETRY	= 4,
+	TPM_TIS_SETTLE_AFTER_RELINQUISH	= 5,
 };
 
 struct tpm_tis_data {
-- 
2.53.0



