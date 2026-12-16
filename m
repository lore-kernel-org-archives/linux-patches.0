Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443019;
	b=MzvLOHHqB4osnvEPHh15ye21MIpGjrj2mkyM9jD7yDBd4tbIQbEDKEUXikybo+ItJg4W
	 aC6NurwfHiG72zeZBwAw0ieXzoJH/HITW0DST9dXeeQqeO+a0klRu91v2mnuUkBbcTzr9
	 PbkoGZpXFIKTCN4ALngBFmZ1VcCNOniBVjFYUxzIsYtS1z9pqncIoyqO3lPAXTzyd/pox
	 AJY/YI2VeEydGXImOCTFtTCXYc6MSB0LTuIln87/KdbdJZE9sLROoNIbJycPuZe1NtWtn
	 sWdr/lvrKtzqtsxBaNNAt1OE6PAqMksvyEiJ/4QeVMXNeka5cieZOJRMtJogZZ0t6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tPM/cvwiJEdPW5cYi+p5Eoh7WW5zXJSQ+a0y/RidHsE=;
	b=z9Ba40BHpVnePR8rSRlS7joDiaAKKyT3J9gpjOLl//i0YKgzEATcZ+3eHk2Gh/eb1KWN
	 vgIQfeokt7TXR2BZvdZlsr0DQMBOEXAP3YnxSSsDhkgFQO62UZ4F42xN8bLBW1/IMyY9a
	 4l+dZK3MEVn3LeVvYYaz90An9uL7taVbnX5iOGL2dRVUD6VlJv9HQMJIrcpfn0g/4L3eT
	 kjYpa2Cg4VMwVd4GTuVi+UbZ0uBNYo108QkdUTSrvozAOL9l9cbCZ47LksLQtrjICKBTl
	 8OY7ugZB8s+063Tqot1Tt+K4hEzOl3K6Q2ohFwj+cswzytiGv/zHSpXOfbJ8M3mJr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RL3eI2/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4E7606A320;
	Wed, 16 Dec 2026 17:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RL3eI2/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861821F00936;
	Wed, 16 Dec 2026 17:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443019;
	bh=tPM/cvwiJEdPW5cYi+p5Eoh7WW5zXJSQ+a0y/RidHsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RL3eI2/m+OA+O+uLjDyHS+rm9kr5w/ddkfdOP5LH+JnLaWt3HT7/AfvOS0jF5cR92
	 sk8h6Ioiojh/fl/1g9nwdtUPK/4lY/cSmXq88RDAaJ7bk+kxrfn0Vdda0a2I5Tz5qq
	 EAtTMGSfx5YIc+di9UzlKQPLvnzXggRnMLP/vjBE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Platon Miller <platon.ksenzenkokk@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 205/631] nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table
Date: Wed, 16 Dec 2026 15:46:21 +0100
Message-ID: <20261216145259.582927434@linuxfoundation.org>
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
index 2645e504787ab..979f509517c75 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3578,8 +3578,9 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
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
@@ -3637,8 +3638,6 @@ static const struct pci_device_id nvme_id_table[] = {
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



