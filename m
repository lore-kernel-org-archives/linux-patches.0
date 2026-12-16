Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433662;
	b=myy15RbTierp4kEYgwLngG1TFWWWKvxM7rPo6c6KuTShFO2/CbzIwNwgvdDS2HkqBkfM
	 rAx8KtWgqIHrsU4sjMazStR5Z7a3jn3mnivNmPhSoda9kZIaUEofrET/pnG4Nw76VQNmJ
	 Y3UMhwfAazvok7Y9vNJ0PXhvp1rYIiT3bskaygoR4mp1O6cXoSjqZXimbAkyUN6SqZcUN
	 2A7x3L7lXGajuXT9TBnJQ1llIuloK84xLCV5Jf1ovDppGb0l33ycKbItKNP7z0GPcqMaD
	 /wWR7qxp9hMRdC+umNgPFJCAFc7E/agLAO5+05L3xZ7rKjMJo/kBDhGrJ9aC6HhQjDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yi6pO+buMUveAsMr8cG2RAzWYdoJozPtxDIMmN7Nrfk=;
	b=2AyoyLu1V7NciIxyTOCprd/JEaHK1zuatt6gekgknro3EmLiu4AJyrMHijgc14DbHPH5
	 nAxgMhP/vAv18o+yc7OaIcvlHd3wWWIl/MIr5KLp5PFN2vrRBwEQl4Sdz+TY61SinLP+S
	 Rva2QHrmflPILvO1s5FRanoZ1JUXJda9YJx5aWcAtBJB9GfEg92EPuWYZ/HJSo5Vt+rPc
	 3id/68S49z3f7mxCB9pGZu6teW2uJ7tmDyHv/qGh8jvDm9KMkkTnMcty3dNad8qRcb/m4
	 I3coRZbjq6bgLiolPHVtQxvWLDeD4Ka/wuyh2eLtw9s2rsjIDzn7ctTcsBux4hILX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+VqAMc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139C6606A326;
	Wed, 16 Dec 2026 15:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+VqAMc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679321F01562;
	Wed, 16 Dec 2026 15:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433661;
	bh=Yi6pO+buMUveAsMr8cG2RAzWYdoJozPtxDIMmN7Nrfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1+VqAMc3HZe1Ah6lG/TWXbrAf8HZ/MlGvM5PO90r/GwO2vdILuxvMRscc4O7or7NE
	 75lM0BfD0aYkpX4+jRIBkAfgdG7E3jIAohK1JSYfGEbj3j6PhWu8E8xQq5hgZO61WG
	 r2M+KmxrBmt+GUZwG5N1Yix5cD7v48RzFBMVfBR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Platon Miller <platon.ksenzenkokk@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0282/1124] nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table
Date: Wed, 16 Dec 2026 15:40:23 +0100
Message-ID: <20261216145349.515366649@linuxfoundation.org>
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
index d5bf31573f7c6..fc245ed2dded1 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4220,8 +4220,9 @@ static const struct pci_device_id nvme_id_table[] = {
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
@@ -4279,8 +4280,6 @@ static const struct pci_device_id nvme_id_table[] = {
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



