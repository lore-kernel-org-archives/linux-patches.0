Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435876;
	b=ISBfXEUrxHKFzk6n/QVjEMNpsRB+hyx5pRvRFFkcL21R8dS+09X5UxZ9BLfmlh56uOpJ
	 Tmdci65+aGMUhf/2i9JdqMjghXVmtuBG8d81M74+tI5c5uyirtP+g6NprDtxQ5eb8qnrO
	 dsHsoE8gzDd5DtDhfycGl1yBsAUiKYzCZYczaaHuIiZkjze6LgBRfhmjtyriLv2grghGq
	 Yq/5LbBkkXNhyqLo0JRamK53PHVKFtyanrzqRL6xdU5XSYBxRytLzu4aNQak2aAcFrWT5
	 iMFqxbH8/V06Kt/pcfhjai7/MwbUZZsRzvzkPwUzo0uSWBIFo1Ie8LOImtnatDPShvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e46sF/zusX4rzWt8l8eualaP2cqU2gp/1qpnrklYFxg=;
	b=33o3HKDtVF8ol6ewCi4+WoE4U1FNzj0534a6fq5yOLl83+oiNilLjKAqWbJncgxWxXm5
	 jD376zYXIlInPr+O87LZ5Bg5t+QJNfM0QQOmb3dPlqClgqkWoHb2agdETKNxWaMINkE4K
	 FGcuLruTLdwBiEXhQe5OgCaZP4hlwovLSAxk91HMMzfAXAqqY5Ij7S4KDxpz4ge09a45A
	 vku9ZwGesPngIi2C8MBrGJ/MrtixL7R5UYwPSe+/pRttBqxOg33mxSJTMKIC+m/7k4E6Q
	 yfsRnUksQjC22m+XSYvotXk0EfvTmhpoAfIBAoOx1qQW1+8oaJhbDW3327Ws0mphb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z57sQnvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AE9606A31D;
	Wed, 16 Dec 2026 15:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z57sQnvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0F91F01562;
	Wed, 16 Dec 2026 15:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435876;
	bh=e46sF/zusX4rzWt8l8eualaP2cqU2gp/1qpnrklYFxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z57sQnvQnY6oUTHOysEoEDGFR0SmjEmiqfacE4+aqSeKxhIhKyU5wFZihJOPE4AtI
	 boYP419YumyIVnTQ2GxU2J2Jm5xgVC6PuWN60eOPE5M1TH9YrJTGZXTSvfllk3kGxm
	 Soh9fwrHYjFaXxgECP9D08AYP2xNxW5VVEIGpD74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arthur Husband <artmoty@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0854/1124] Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"
Date: Wed, 16 Dec 2026 15:49:55 +0100
Message-ID: <20261216145404.233313315@linuxfoundation.org>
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
 drivers/ata/ahci.c | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index fdce365969b4f..f54953c258423 100644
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
@@ -954,14 +944,6 @@ static const struct pci_device_id ahci_pci_tbl[] = {
 		/* Elkhart Lake AHCI */
 		PCI_VDEVICE(INTEL, 0x4b63),
 		.driver_data = board_ahci_pcs_quirk,
-	}, {
-		/* JMicron JMB582/585: force 32-bit DMA (broken 64-bit implementation) */
-		PCI_VDEVICE(JMICRON, 0x0582),
-		.driver_data = board_ahci_jmb585,
-
-	}, {
-		PCI_VDEVICE(JMICRON, 0x0585),
-		.driver_data = board_ahci_jmb585,
 	}, {
 		/* JMicron 360/1/3/5/6, match class to avoid IDE function */
 		PCI_DEVICE(PCI_VENDOR_ID_JMICRON, PCI_ANY_ID),
-- 
2.53.0



