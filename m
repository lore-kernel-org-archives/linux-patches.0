Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443422;
	b=ow2uF9qtlOGX9g862pCRv25FctvenEwNOBZ6fmQn0n7QKdxfuMeZqZL945+Qvzo+ymFd
	 YyPuXaPbVyFfvsjmxck0HIje0xz5LCwt2SFEdhCf6GqIq/5XrbgXIoz2P/15jJ5mas26U
	 jgxGWhLMcYgokBlRcuUmYadncfTqsW2T+DGHTBrtW6EleB9+AYFEnghjLTV53nGSAE48X
	 e7Vzxpi52C6XRstoHjARhukVnZLcUpW3giVBxK1F7lojEdeX4qOogeO9XM/lD4HAd0Qda
	 HORo4LWVWCleAMeOReJ7XgPIyBXXuK+dNBqJTE5mOrqsMBwnnezhrlZKpTlvyOP3T1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nysYdkHg0kQIC3qgg1UW5sdjBunRC9ytGtypBrfX9yo=;
	b=LAPMUB0sIBJsQW3EjKpz14Nq2q06oPyU/Bb4FdgSjTLmOzVD5Ls8T9/tX5DAQkxpJCTI
	 IbHwQ/+iRPMICKIsvrs19WxFO6onqUl7TZsvAWO4ORPakqLI5EUSA/CBIycKEeS89yjBK
	 wKr9UutUkgZaFKswpKrpvM8gktND4aJ+wK4yt22s5p6N8cPlhpAR0fwj47NHSXZHMUCOm
	 QfjPDRCd2v4aYfqIp8TgdaQVeQuUpyew5kKEfllolVScUqpnDPvTT6ykNvC4mmUOlkYD1
	 Zsd+eHbCU+2FM+uxMyUQZDjxxXQAWSoFpRsfzid+5ArJBYnp+rjgLUEj62kYtXJJTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sZY/RB02";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A685A606A321;
	Wed, 16 Dec 2026 17:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZY/RB02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31F91F01567;
	Wed, 16 Dec 2026 17:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443422;
	bh=nysYdkHg0kQIC3qgg1UW5sdjBunRC9ytGtypBrfX9yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sZY/RB02gFdRRxNi7nc/lp2pdOI4Q6V2EKH5zQILMbUIOpw5oxnMttl9FhA/+tCrM
	 7ReufblsxPYJVr7pm3P7iZbooVKuGd07FYO48uGq5WW8M652uIMIXSBf7/m+dPKkAS
	 K8MSczeScu19PYZgZcjc0sfDL43M/lPbzuGUmi5k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aarrayy <lp610mh@gmail.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 363/631] ata: libata-core: Add ATA_HORKAGE_NOLPM for Crucial CT240BX500SSD1
Date: Wed, 16 Dec 2026 15:48:59 +0100
Message-ID: <20261216145303.722352940@linuxfoundation.org>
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

[ Upstream commit 86aaa7e9d641c1ad1035ed2df88b8d0b48c86b30 ]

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

The problem is that Crucial CT240BX500SSD1 drives do not handle low power
modes correctly. The problem was most likely not seen before because no
one had used this drive with a AHCI controller with LPM enabled.

Add a quirk so that we do not enable LPM for this drive, since we see
command timeouts if we do (even though the drive claims to support DIPM).

Fixes: 7627a0edef54 ("ata: ahci: Drop low power policy board type")
Cc: stable@vger.kernel.org
Reported-by: Aarrayy <lp610mh@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=218832
Reviewed-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index e2221d4408485..40cd3ad32bdd2 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4227,8 +4227,9 @@ static const struct ata_blacklist_entry ata_device_blacklist [] = {
 	{ "PIONEER BD-RW   BDR-207M",	NULL,	ATA_HORKAGE_NOLPM },
 	{ "PIONEER BD-RW   BDR-205",	NULL,	ATA_HORKAGE_NOLPM },
 
-	/* Crucial BX100 SSD 500GB has broken LPM support */
+	/* Crucial devices with broken LPM support */
 	{ "CT500BX100SSD1",		NULL,	ATA_HORKAGE_NOLPM },
+	{ "CT240BX500SSD1",		NULL,	ATA_HORKAGE_NOLPM },
 
 	/* 512GB MX100 with MU01 firmware has both queued TRIM and LPM issues */
 	{ "Crucial_CT512MX100*",	"MU01",	ATA_HORKAGE_NO_NCQ_TRIM |
-- 
2.53.0



