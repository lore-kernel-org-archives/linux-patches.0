Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438305;
	b=VHWIZx2LBNflVLxypl16aku18e9CLL64MJ7OsgOJ5VQC7XHcCJmzYTMsrcarX0IV9fpc
	 9lPrgiyV5jU1kGeELRMVOctQir4gtu7wzJqoaUwyFZl1++om35w6e3STAlAikPMwaU0Dt
	 oNyuZ2fErDg0MwoqG9So6b7JfFvECsTJSMfikPT90KEI6NISfQ6GUu00CJEZrS6K+avpI
	 /pFsq52h/5z7gaTSyKaxUNkCblxbOKQwXf+TFN3nvJ4IyF4JUhHKcA6e7NduFiVTGYuzK
	 9VDUA7CZrmRDyAelPZqO5tIqAXk+DU5YzCeFgpmVUtmwSml2iQKrL4m6zMZkTyKsoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zxRMhdDRtwdnHhQGLu4nvRL4Y5NrbfRInTjAzcLIdIQ=;
	b=gLPlhix627YPWzOg/3nc+8aQpNyQyG0cdgPeREpnjz/N0qpKeHocl2Yj/3GsZcuYDDSO
	 5DhBgtAFH6vrHqZzhgWxHnnVE0s+NIBrlgD9IskQLEuOOhp1lRqADbto+iU6onZ6CIagg
	 EBKaAeeMhFcnSsyK5hOVEhb6zVH0ApywpioWx62GrLHeI8WoU2UXdeJodlPzSgny4jh/J
	 FCeCplQ7buSJr4TJH9rZDAM8su3XSYBt7D1mY+muN80spyLfQh8fu6DOR4MC2ExKVYbDZ
	 XCQ8uDTNmJuJbBuSRLDP1QfFa/zNESL04UQ+4E+6Xub3cOqEHsmvz0fEHhrbf8WfMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A9ORDAM1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B3F606A324;
	Wed, 16 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A9ORDAM1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4AED1F01562;
	Wed, 16 Dec 2026 16:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438305;
	bh=zxRMhdDRtwdnHhQGLu4nvRL4Y5NrbfRInTjAzcLIdIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A9ORDAM1v33ApbK6US/zJ987mAV21OY08kxY1BOch4vNTBgHnwOP/0+Hxzx0Z3wGv
	 7GmF2zDLl8fL46G9b0qNOMZwmDCuMommpLe4in/owETTvaBisB9I0XHjXtbbP1sZfk
	 TA5plgO0bVGbmSHDqK+KW4GJIOFHAIgQAJqB3axQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Platon Miller <platon.ksenzenkokk@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 268/986] nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table
Date: Wed, 16 Dec 2026 15:42:07 +0100
Message-ID: <20261216145335.796082163@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index dacc6d0dc2c04..bb1a32a9d3475 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3961,8 +3961,9 @@ static const struct pci_device_id nvme_id_table[] = {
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
@@ -4020,8 +4021,6 @@ static const struct pci_device_id nvme_id_table[] = {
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



