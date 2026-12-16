Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443490;
	b=jAvXBWM8cgZgn8CM++LdfBESduUgTx3kY3e8RnyHaJYKxifaXCoSi6+3jzMYNfEbkQRM
	 fZBwChCnrMHu/pAIfMDcjWuusXU3TtASmBEFipi+nRedfi05ewXFgk92GMmowuRqyWYla
	 G1dn2o3PWHiovKXdrfulbtwdiW4m6KjSWHfgo0oxAWf+WIoEWQ/bc+jDH69zc2Id1vy2Z
	 /l7MLimeV7AH/Pyf3URP8c8/sqLcS+M8FGG9NH1JvR+xtmDYva366cMRF94nti9pmDuNK
	 dPGlmgiO+tKki5U0btbo5S4ZwZtW+UfPWZ9yTpYdEVsi0NBrphJHcX6XCi9Wah1wOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhoYS6hnHxktCXu93t1KHWBHKyG3IJ2pzqTTftLjtKw=;
	b=K+TIVENE3ioNMZWrAk3oNK7G8yV71VAb8nt2l1VRIn967qk2i/xd1yL4FRyZZakLh2hD
	 d/HUZkWl0FaqbXDoVUWPDqoIOoNTHyY/kKtAMR4VNn4yw1WFUJfqYqY0jEEtJZ5t4IH2T
	 cH9fyjsgC9/0x8nSDA6zWgOSsJEvlx7wX/+uMHTMg3caX1y1O3OkiHqIfz9qlFibURy5g
	 K04qIbG0ZViy8GTiCmoUy7T8V37WD6CR0daG4ApjQJiB793bQ/Xvua4h9+IypMkvX811P
	 617dFmOPVjtGGw3UKOh2/xFhpiUZug6gqT6CJ8MmwMbIoWvQk9hmorzYRaPDzva6DUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQ0a2Tro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFD8606A31D;
	Wed, 16 Dec 2026 17:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GQ0a2Tro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124BD1F00936;
	Wed, 16 Dec 2026 17:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443490;
	bh=PhoYS6hnHxktCXu93t1KHWBHKyG3IJ2pzqTTftLjtKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GQ0a2TrozdvKGZwIB8bvs+Ybwi+GDoYBvSMugBvC8eOkXAS4eKheNo4AM0qANzAC2
	 DxighpXq7i9QkMxA7C9o+MrTb6O62ltIWTtUIv7Mt/QsqxrHFp0uHR53unOHo9GuWf
	 q+BQQX5lcrPJjdW3W/VOxw6uhxeviTWHHMdxkltU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alessandro Maggio <alex.tkd.alex@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 366/631] ata: libata-core: Add ATA_HORKAGE_NOLPM for all Crucial BX SSD1 models
Date: Wed, 16 Dec 2026 15:49:02 +0100
Message-ID: <20261216145303.798776691@linuxfoundation.org>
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

[ Upstream commit 1066fe825987da007669d7c25306b4dbb50bd7dd ]

We got another report that CT1000BX500SSD1 does not work with LPM.

If you look in libata-core.c, we have six different Crucial devices that
are marked with ATA_HORKAGE_NOLPM. This model would have been the seventh.
(This quirk is used on Crucial models starting with both CT* and
Crucial_CT*)

It is obvious that this vendor does not have a great history of supporting
LPM properly, therefore, add the ATA_HORKAGE_NOLPM quirk for all Crucial
BX SSD1 models.

Fixes: 7627a0edef54 ("ata: ahci: Drop low power policy board type")
Cc: stable@vger.kernel.org
Reported-by: Alessandro Maggio <alex.tkd.alex@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=218832
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20240627105551.4159447-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 267d5179806ba..104db96667e6f 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4228,8 +4228,7 @@ static const struct ata_blacklist_entry ata_device_blacklist [] = {
 	{ "PIONEER BD-RW   BDR-205",	NULL,	ATA_HORKAGE_NOLPM },
 
 	/* Crucial devices with broken LPM support */
-	{ "CT500BX100SSD1",		NULL,	ATA_HORKAGE_NOLPM },
-	{ "CT240BX500SSD1",		NULL,	ATA_HORKAGE_NOLPM },
+	{ "CT*0BX*00SSD1",		NULL,	ATA_HORKAGE_NOLPM },
 
 	/* 512GB MX100 with MU01 firmware has both queued TRIM and LPM issues */
 	{ "Crucial_CT512MX100*",	"MU01",	ATA_HORKAGE_NO_NCQ_TRIM |
-- 
2.53.0



