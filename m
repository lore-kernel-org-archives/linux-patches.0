Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442146;
	b=yEo/uZMks5NdD/BF/sE8qxA/AC5GDobC40wy2xuJ2IcywJOuHmN9ZOUfWFJBhBvy6CrY
	 sIY9LSgwmuEPMwxkcZSL0Ho2/oNyQMSSKjBCEqMP/C1JwyAsdyMoRmy2QXXoeCXcKFQe/
	 5cyj9bErvPSdX9PTNiNSdTHy0WgOqLCJvsIRM2rkp07/mKydA8w44LKGHUbf6XYeU405/
	 HM1mwBoqq+6Np8o5h2ylqUZEv+6u0CiqD8FQHaX2yGPuO5fQrZbyiFo447bn2jClWFVv5
	 UwU8gG2lOecdZ1ncV5LSaJS3DezuVdaz3tWd3c2ihHHNxhDIsKGew6lU8yLR7UhmdLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2lF0JxEN4z5QqZ7fEvlWTQg7MlfnnjOl8MSpCexLIpI=;
	b=B4e5naIxnGBX2K+lhFGYHWrnS/dTvYxYZjAsA2NYFyFvFBDLtVr6yGUPIcLVz0A/IWCO
	 lGGpfCd31YyoliBAKrx9TkTHk4ONjW10EOBLkJsZDcMRqeozSAB7X99IKpIxOVpG0YKIT
	 gRNuUWwWS5ffUstT0SjyADQnLcf6WKQkAgpP0FqjZsUyH1e4s7NA5a1QuwjFOtTiDKKQE
	 w/5BZdKe0Efw46ADlT3LKareWXsTR5xZtOy6lN8dW9IycX/CqZTbTt7d2WLqceeEDcSgN
	 2nF1g6Hg52zcdN9/jfya/GO5XMeEwlYdSUd6AaK8kYM3vSV6qVAGGpvGBk7minlB39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sBjdYYKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63952606A31D;
	Wed, 16 Dec 2026 17:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sBjdYYKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85C01F00936;
	Wed, 16 Dec 2026 17:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442146;
	bh=2lF0JxEN4z5QqZ7fEvlWTQg7MlfnnjOl8MSpCexLIpI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sBjdYYKwpK7dLcpcBTMW0CbzkdXAe6U2nrwBCZyMXfsvN+WBOOk11006f8H+kBWdV
	 A1xrUmX5aMF8AoHiMRhtCVKGCJQvDRUsa46NZC7zqdxoiANdZ/L5u8Espr9t6ebqrs
	 sTREIIdDSF+jVj231cMZRgLJqyA8ElphCvBLBESU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arthur Husband <artmoty@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 628/747] Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"
Date: Wed, 16 Dec 2026 15:51:38 +0100
Message-ID: <20261216145322.465006605@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

[ Upstream commit 6b28e0e7a07353544de517c2c06357260637a6df ]

This reverts commit 105c42566a550e2d05fc14f763216a8765ee5d0e.

The 32-bit quirk was incorrectly applied to JMicron JMicron JMB582/JMB585,
but it turns out that the root cause was actually a problem with BIOS
configuration of PCIe root ports, enabling a features that causes problems
with 64-bit DMA.

This problem has now been fixed in commit 4fde44822512 ("x86/PCI: Disable
enhanced atomics on AMD NBIO 7.7 and 7.11").

Since the real root cause has now been fixed, we can revert this incorrect
quirk.

Cc: Arthur Husband <artmoty@gmail.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Link: https://lore.kernel.org/r/20260908190600.226485-3-mario.limonciello@amd.com
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/ahci.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index bd543a5ee8c49..85a6c57d79fdb 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -68,7 +68,6 @@ enum board_ids {
 	/* board IDs for specific chipsets in alphabetical order */
 	board_ahci_al,
 	board_ahci_avn,
-	board_ahci_jmb585,
 	board_ahci_mcp65,
 	board_ahci_mcp77,
 	board_ahci_mcp89,
@@ -213,15 +212,6 @@ static const struct ata_port_info ahci_port_info[] = {
 		.udma_mask	= ATA_UDMA6,
 		.port_ops	= &ahci_avn_ops,
 	},
-	/* JMicron JMB582/585: 64-bit DMA is broken, force 32-bit */
-	[board_ahci_jmb585] = {
-		AHCI_HFLAGS	(AHCI_HFLAG_IGN_IRQ_IF_ERR |
-				 AHCI_HFLAG_32BIT_ONLY),
-		.flags		= AHCI_FLAG_COMMON,
-		.pio_mask	= ATA_PIO4,
-		.udma_mask	= ATA_UDMA6,
-		.port_ops	= &ahci_ops,
-	},
 	[board_ahci_mcp65] = {
 		AHCI_HFLAGS	(AHCI_HFLAG_NO_FPDMA_AA | AHCI_HFLAG_NO_PMP |
 				 AHCI_HFLAG_YES_NCQ),
@@ -449,10 +439,6 @@ static const struct pci_device_id ahci_pci_tbl[] = {
 	/* Elkhart Lake IDs 0x4b60 & 0x4b62 https://sata-io.org/product/8803 not tested yet */
 	{ PCI_VDEVICE(INTEL, 0x4b63), board_ahci_pcs_quirk }, /* Elkhart Lake AHCI */
 
-	/* JMicron JMB582/585: force 32-bit DMA (broken 64-bit implementation) */
-	{ PCI_VDEVICE(JMICRON, 0x0582), board_ahci_jmb585 },
-	{ PCI_VDEVICE(JMICRON, 0x0585), board_ahci_jmb585 },
-
 	/* JMicron 360/1/3/5/6, match class to avoid IDE function */
 	{ PCI_VENDOR_ID_JMICRON, PCI_ANY_ID, PCI_ANY_ID, PCI_ANY_ID,
 	  PCI_CLASS_STORAGE_SATA_AHCI, 0xffffff, board_ahci_ign_iferr },
-- 
2.53.0



