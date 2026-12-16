Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441034;
	b=B5rTCjS3wK7GOtkWdDaSxAUCmdBPIMOulHmSaw9Gzfy2MlUJ6nOYs8tABcBoYSydh/OI
	 NXZIRNKMXPPg12B8baJIQ5ZHRhNOg6UsukegCnL0tezI+Mpa7739cGsKSxRMoJfP/iWFe
	 AKrlMppwagoR4egE6hZ35Zx1mozEegiKlPjf0v8YahRNKdwgjMwLjpO+Wm+9QfY62NPXW
	 H9ZUn8WHMVPNn/juWnSFsfR9eLVEhKzttoj2GKhrwOPZhQHD//8Qg+iZcE0gasF1+65wY
	 FJ2EWGLu4crkyMb3d5ezKwYMpNssVUD8U2MHpsf0KotLc8cGHjZHKohplWD6p0A3M2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ufI8p/bjZQmDV6Gacnsw72m9Eme1Atvbt7By0Rb5CwM=;
	b=UxWbFbUr4UwlWifX8IbxyZsRUZAtDLnOeBl6QWxk19rLyEQX99wS5H7gAWDssgZWkTAj
	 imaMIN4H2s2W/Hc/jWzkb0/ldYKUW4XzhGlXtdbAcPPkEE6q9m5SFdUEMhRETXsa6E7T9
	 JMMI4RzZUGfZl+AhM4Nzg6GbDPTyYQ9OoUtIm5uS9XztLXUJ9OqiOL2EEpcQYf8SGtgWG
	 6g2N1lilMb3UNfZu4y0AxW8U+yvFoSqiSTu4c8alDzTPYanH8/JPVtKBZkLL8XFdPPTzv
	 hl991OopC1JtQwLrqFiBmo+FRin6KSJelPv5pOBt1ELrQ34+Pl+/O/d6lirtDER9Srg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjIIJNwP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF5606A31D;
	Wed, 16 Dec 2026 17:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjIIJNwP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14EE91F00936;
	Wed, 16 Dec 2026 17:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441034;
	bh=ufI8p/bjZQmDV6Gacnsw72m9Eme1Atvbt7By0Rb5CwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pjIIJNwPaKdiNJ2N3BrwPLFJRatt4rA+BbS3JHRRGZ/ZLQdjGCRtDK/qDC6x4k54C
	 UKkUUPDa+QqTI7dTDUQDnl4YfFqhs5ldxvyXAq3tFZaEZFrPSqhNVUI8zc+WGvcsat
	 Holwsbp2nfe9u62YUuDz9Ijbd324XeUzc1ak1Ytg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Platon Miller <platon.ksenzenkokk@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 263/747] nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table
Date: Wed, 16 Dec 2026 15:45:33 +0100
Message-ID: <20261216145312.968847385@linuxfoundation.org>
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

From: Platon Miller <platon.ksenzenkokk@gmail.com>

[ Upstream commit cb21777e86a33286badffe5fa76c6a0acb086cd6 ]

The nvme_id_table currently contains two separate entries for PCI ID
1d97:2263: one for SPCC with NVME_QUIRK_DISABLE_WRITE_ZEROES, and another
later in the table for Lexar NM610 with NVME_QUIRK_BOGUS_NID.

Because pci_match_device() returns on the first match, the Lexar NM610
entry is unreachable, leaving those drives without NVME_QUIRK_BOGUS_NID.

Merge the quirks for 1d97:2263 into a single entry with both
NVME_QUIRK_DISABLE_WRITE_ZEROES and NVME_QUIRK_BOGUS_NID, and remove the
redundant entry.

Fixes: 200dccd07df2 ("nvme-pci: add NVME_QUIRK_BOGUS_NID for Lexar NM610")
Signed-off-by: Platon Miller <platon.ksenzenkokk@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/pci.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 7c79d691e191a..7a32000693d45 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3705,8 +3705,9 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x15b7, 0x2001),   /*  Sandisk Skyhawk */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
-	{ PCI_DEVICE(0x1d97, 0x2263),   /* SPCC */
-		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x1d97, 0x2263),   /* SPCC / Lexar NM610 */
+		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES |
+				NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x144d, 0xa80b),   /* Samsung PM9B1 256G and 512G */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES |
 				NVME_QUIRK_BOGUS_NID, },
@@ -3764,8 +3765,6 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0xc0a9, 0x540a),   /* Crucial P2 */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
-	{ PCI_DEVICE(0x1d97, 0x2263), /* Lexar NM610 */
-		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1d97, 0x1d97), /* Lexar NM620 */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1d97, 0x2269), /* Lexar NM760 */
-- 
2.53.0



