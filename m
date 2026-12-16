Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443485;
	b=r4qpQ11WA5sPHGeF12JCaH18I6x2ETCewFbJVpBjLUp4mrZUULcCwInlP7IE721ngnCt
	 Vxu/32muJ57uP9fbdJs5dPyDSA3zLGZDTyv/d2L2Mnc15Bw424JNQgsZU+fr8MDuXRK3g
	 7D9Y5h3r/+V0wu+Yzpw5bZDH8fuAyAhhZe7zpepuKf2BNdASZMZHcPKlinqaL4k40FDxy
	 /pV7yHhURdnF4kRL/Vpkh5LnLesZ7ONNCy8B9flTpXMPXED9sm687px6iCIcQqT8zLpYJ
	 SVyA7bTdsFP1FY7/YUYLS+i1qdTe44QMZGQ40gmwDoH/YKUdYq6H66xLENh6zTIQQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R0ASG9SDV4K3cPAYieXIQI/zsCWfh/M+RrrnkRmvph0=;
	b=N3u2zuq49eDS0nZb28vOjthiqZKHxWgB7rU4DQrFhjzrppi9m8Ko2OWaufL1H8Jtdo55
	 Yr5F+Ki6tykf9o65c2zhnnF9fUHnCp7eFc00oWqfNv4yefZJHTCPMuZbgXjJM05tk1Gy3
	 TLkHQd5vpK8FOoCOSFlXercL0CgRp49EDmz1siVdx1FqzvkUQxCnAVMICOAG9+aR3i0Lr
	 XDgFxinOOtHhzszclk/nxvaaT6SJwewxDHuIqtY1sXw6iIxoiNUilfnDeY9qVQZQqLtEM
	 fLPVf0C+esgpJpcSTr4B39b0yuR9cLrnnwSbnffkPH/xToD5h41OP8SayN8NqISyVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12G3jLwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F40E606A31D;
	Wed, 16 Dec 2026 17:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12G3jLwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 835E31F01562;
	Wed, 16 Dec 2026 17:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443485;
	bh=R0ASG9SDV4K3cPAYieXIQI/zsCWfh/M+RrrnkRmvph0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=12G3jLwXgTApbQs9dR0gUu9N1X+N1/o3U3q15RFFgzYYXdQT7Q2B8YYaw/5D5VdJQ
	 Un81SxRbjCQv8O6RQ7Sj7EXIm8ZKZf9WnfRYGgY++EpeOKrCPGeVovMkx46lGFEfHH
	 uLXWH+DudPnkKS+6vFKA6+RBB5b2+5sC+H1lSzN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tim Teichmann <teichmanntim@outlook.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 365/631] ata: libata-core: Add ATA_HORKAGE_NOLPM for Apacer AS340
Date: Wed, 16 Dec 2026 15:49:01 +0100
Message-ID: <20261216145303.772693013@linuxfoundation.org>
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

[ Upstream commit 3cb648c4dd3e8dde800fb3659250ed11f2d9efa5 ]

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

The problem is that Apacer AS340 drives do not handle low power modes
correctly. The problem was most likely not seen before because no one
had used this drive with a AHCI controller with LPM enabled.

Add a quirk so that we do not enable LPM for this drive, since we see
command timeouts if we do (even though the drive claims to support DIPM).

Fixes: 7627a0edef54 ("ata: ahci: Drop low power policy board type")
Cc: stable@vger.kernel.org
Reported-by: Tim Teichmann <teichmanntim@outlook.de>
Closes: https://lore.kernel.org/linux-ide/87bk4pbve8.ffs@tglx/
Reviewed-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 96655ef79f7bf..267d5179806ba 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4250,6 +4250,9 @@ static const struct ata_blacklist_entry ata_device_blacklist [] = {
 	/* AMD Radeon devices with broken LPM support */
 	{ "R3SL240G",			NULL,	ATA_HORKAGE_NOLPM },
 
+	/* Apacer models with LPM issues */
+	{ "Apacer AS340*",		NULL,	ATA_HORKAGE_NOLPM },
+
 	/* These specific Samsung models/firmware-revs do not handle LPM well */
 	{ "SAMSUNG MZMPC128HBFU-000MV", "CXM14M1Q", ATA_HORKAGE_NOLPM },
 	{ "SAMSUNG SSD PM830 mSATA *",  "CXM13D1Q", ATA_HORKAGE_NOLPM },
-- 
2.53.0



