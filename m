Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443454;
	b=cqyw65b0oCgylO1b1HPTgMivF9YvLEehO+uEbJB47dE9RqdvGVMwi0x5wTx8fLyhfdGQ
	 bHpVLN46Ks39UyVP6EG2mtxEjpUy4+GNZnaPGBNMj7rFBI8UoShMqhDBRxv5+75swJjay
	 17Kd3c7+VDXg8gG6eal2u9jcPFCTfUcPJjp85jfbEftIMNrY+kEE0SdvMRWrwNtS9sAQq
	 NZmKTDEnaYcNVbhfRPu92bVLgzs+z+cwJQyucduCSoC22iomEbfbK2nQ/tasascn2OMj4
	 YW+QrwjUGAPVgajPqX1viFUZU2HXnp22yw41uMBNfuEHyW4kC6rQV0I0YBZbxwdCGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GmvCFbPe5vWCGFoKag9xSuo0SvbqK7AuVm2dyYqRono=;
	b=TKffAQZExbE0GFHm8SV70N/mu1qujrDO9jengSACagTb494mB1hKNR1EMJHV2mclCcYU
	 GmpgkvazAyIn+0A2HdFBc2pmWg3hfXAYzOVAJwviS1has44HWYId3u4eBaJ7wl1unwGSe
	 0VPCthdqZpz3+1EgiooCCL+2b1SzK8XjFOZO3rJHPspOizkH2EVvUzWjNn3m0B/iRA7qc
	 97K3eXd1/NXnQYDlQzh+29Ot7lXj55bWJd+X9JTqhKgd9MWv8nJT2SgFB0ObMzYkx6K6s
	 rs0ngr3Aj8KVHwHNXxzO4hUl5j1mpkY2MsQdJGXwjIO70Zqo/ElNMVYSodyJUg1kwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ytznWw+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1672606A320;
	Wed, 16 Dec 2026 17:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ytznWw+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD441F00936;
	Wed, 16 Dec 2026 17:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443454;
	bh=GmvCFbPe5vWCGFoKag9xSuo0SvbqK7AuVm2dyYqRono=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ytznWw+0wr9/sh3Lkf5WEvzP+h/dv+5IycUVPRrSVscx8aBtIep/QPVXZd2FR/BB2
	 knJO6hzzL+cJs+Nmjl48yeZyfJ+GRafXs6hdSTVF/KrqaMr90PbNPxeTSXLl4d2PWx
	 SH2xU0R9a2e272U1waRx04avhptEPF07i4bkXM8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Doru Iorgulescu <doru.iorgulescu1@gmail.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 364/631] ata: libata-core: Add ATA_HORKAGE_NOLPM for AMD Radeon S3 SSD
Date: Wed, 16 Dec 2026 15:49:00 +0100
Message-ID: <20261216145303.748825810@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 473880369304cfd4445720cdd8bae4c6f1e16e60 ]

Commit 7627a0edef54 ("ata: ahci: Drop low power policy board type")
dropped the board_ahci_low_power board type, and instead enables LPM if:
-The AHCI controller reports that it supports LPM (Partial/Slumber), and
-CONFIG_SATA_MOBILE_LPM_POLICY != 0, and
-The port is not defined as external in the per port PxCMD register, and
-The port is not defined as hotplug capable in the per port PxCMD
 register.

Partial and Slumber LPM states can either be initiated by HIPM or DIPM.

For HIPM (host initiated power management) to get enabled, both the AHCI
controller and the drive have to report that they support HIPM.

For DIPM (device initiated power management) to get enabled, only the
drive has to report that it supports DIPM. However, the HBA will reject
device requests to enter LPM states which the HBA does not support.

The problem is that AMD Radeon S3 SSD drives do not handle low power modes
correctly. The problem was most likely not seen before because no one
had used this drive with a AHCI controller with LPM enabled.

Add a quirk so that we do not enable LPM for this drive, since we see
command timeouts if we do (even though the drive claims to support both
HIPM and DIPM).

Fixes: 7627a0edef54 ("ata: ahci: Drop low power policy board type")
Cc: stable@vger.kernel.org
Reported-by: Doru Iorgulescu <doru.iorgulescu1@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=218832
Reviewed-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 40cd3ad32bdd2..96655ef79f7bf 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4247,6 +4247,9 @@ static const struct ata_blacklist_entry ata_device_blacklist [] = {
 						ATA_HORKAGE_ZERO_AFTER_TRIM |
 						ATA_HORKAGE_NOLPM },
 
+	/* AMD Radeon devices with broken LPM support */
+	{ "R3SL240G",			NULL,	ATA_HORKAGE_NOLPM },
+
 	/* These specific Samsung models/firmware-revs do not handle LPM well */
 	{ "SAMSUNG MZMPC128HBFU-000MV", "CXM14M1Q", ATA_HORKAGE_NOLPM },
 	{ "SAMSUNG SSD PM830 mSATA *",  "CXM13D1Q", ATA_HORKAGE_NOLPM },
-- 
2.53.0



