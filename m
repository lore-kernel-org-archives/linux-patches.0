Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444677;
	b=vRvot4M1RjLQLsf5s0LDXfD6BG9mS/F/ty/W5KCMS5Om8ZAhywwV/z21BsirNgM9nHn2
	 /MFsIncZGEMZ3ncTRCd9fRa8NyFrYe4Piv4VdrSKIRqNVxegRVZkomHgezNuwrl5xOD2d
	 oFEm1X2xH/FwHdYth4JK4gb0/1uyXZ2YjFTDZQJTnTresNRTRIR+kVSVT15QGkHl9bR04
	 Fq13Yw9cJ4SqNE6PwbjrcfgVkwbC5B9V1EaWS2p2+o8eY2C3lS76fgiVFi5oJ7OL/J2XO
	 KSC1qG3LvTeevX1G6lGd/isaeDoqU/QKHi1ytx+FccjV6HLYgDHgbRwPP/l40VPiWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NjuV+SuoU269Hnb0tus58f9Z/4Rv9DLW1kj37yzOKGI=;
	b=ML1EU/pL2WuV1HysATZtXvRb6J4qa3U4QnzUGqYg9K1bkWvMzVkhiGJDP+6QMWVjIWj2
	 AlgvOwvOzSaq0KFaw3tul9WTvidOjiDV8K4JQeeLfiHQWO4jLv2clcVOYR8UuS58YmX+H
	 0pA4yVTqpnAx8FfK4kM5rWvTxnvYqZdGU+xFercC50f4gOLqs/VrjHOAUJYsknJWltPXm
	 RDs5UYjdltDdo/JjLFqZFn/7NhTUulfvumA/BxTKxZ/CoQTp9hA8h3usAO4iubaz75xmr
	 LczEoqxJW8BUp7K0qGZ1cPGLekcAN0cbTJbOIFab4qr5FMkFjDJ5o9DTOgYqmAqC1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Foci010u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93692606A68B;
	Wed, 16 Dec 2026 18:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Foci010u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00DB1F00936;
	Wed, 16 Dec 2026 18:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444677;
	bh=NjuV+SuoU269Hnb0tus58f9Z/4Rv9DLW1kj37yzOKGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Foci010uxOARtXd+cB8105dt8iNoDsAyfN9mvvMjJYvLCU4YqLbvz4nNW+OoxiMTv
	 DpaHEGXIXlMNn3QmWoF7YXAjvIia+ky+dmgYU/eQLxKIdEoQ/7hK7ea2gmZ2+Az+AE
	 PAQYWu37nUvWDkaQq1xi7thtaCR30/porCwGR/JQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Platon Miller <platon.ksenzenkokk@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 191/540] nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table
Date: Wed, 16 Dec 2026 15:47:28 +0100
Message-ID: <20261216145251.404262779@linuxfoundation.org>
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
index 5a7822d1c9c1e..323988c2b3493 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3619,8 +3619,9 @@ static const struct pci_device_id nvme_id_table[] = {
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
@@ -3676,8 +3677,6 @@ static const struct pci_device_id nvme_id_table[] = {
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



