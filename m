Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912614;
	b=zw6EcMNVdS/u3tPWTpBYdjIXlNlwWo3ZyOWWuodZb2dVg9X6oRROCePUvfT3bWQiCIQ1
	 pBEZQljlQ/YZNdzkUQYpQ49fyiRHHWJnwM7bPBLJsMJvsig/noTG/s66sgvcBqsdRTGhI
	 XJRNPCuHZQx1fdbXsFF+2yWnPd9B6+qojhZG2LvUO8GDwKg0gIHXpHLTnOqOSkky66JiQ
	 uEc3un3eUCH5u48eM3KWGHWFAGCpxMn7+vP2FU1TmuLPICzaSlwkI8iX/5llq2hKnsuUA
	 OkhFUO3muFHBGQgZfwpqWRgXu859/NbE+6kD2rBLeRBV1DEkxY5hX2cw3ptO7yxiMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2GBzyTUBfG9OACsWre8qIoPt6Qtvdx/SVDKdnPmAaCc=;
	b=QpIBEJ4GI3CkqaWixq7WX6CIi8FjNq6Dwr0EQ+QyhNG2r8mQB/R/RN1UFiuEWfOSbrN6
	 1JavY0J5abqlhMEke2nNwDHar9I28kS6uPjx4d2T9zWCYukCjhQLk5Y1oZK40cyr0UEQp
	 qNBpvqdKDiwUOK7NgNstDbUhqRG2qlpgM4LsTT7n9WtQM1K3upzKFhWSdNIYvlogPkO25
	 vYyIRba/dxPUkQ7y0Oxxi9hHH0dA6rVK2YHPkc370eLJ1OW92NQhovhJEIrsNH0JqaG1Q
	 o6urF/YbPE2XBLXsm4K4v5CXqWCNzecpGeTiOXQmFt5KzyFJsLX7rg7FF5WkJjXprQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3QF2Yka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAC606A339;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3QF2Yka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771A21F00A12;
	Thu, 10 Dec 2026 14:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912614;
	bh=2GBzyTUBfG9OACsWre8qIoPt6Qtvdx/SVDKdnPmAaCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3QF2YkaC03jb9FA84WLT72ukfFqjPboyqzZU9nFLtMyHYlL+o07sWlshMdJFcdVX
	 1PFI0EhCFpA03RTOaLsZD7H3NfAxrEblkz9QZObXuOIDy0yhn9pK/YSjiiTpydo9bX
	 3HRBcIDPIwj/XSyd6GbZ/zZLOIu8s/i3cEF+a2DE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	=?UTF-8?q?Antonio=20V=C3=A1zquez=20Blanco?= <antoniovazquezblanco@gmail.com>,
	Alexander Usyskin <alexander.usyskin@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 377/588] mei: me: add ice lake point LP iTouch DID
Date: Thu, 10 Dec 2026 14:37:29 +0100
Message-ID: <20261210134041.609345898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>

[ Upstream commit 73383d06da9a1ded4c85845407cb4029aeecca39 ]

Add the device ID for the Intel Precise Touch & Stylus (iTouch) function
on Ice Lake Point LP. It appears as PCI device 8086:34e4, next to the
regular MEI function at 8086:34e0, on Microsoft Surface Pro 7 and
Surface Laptop 3.

Without this entry mei_me does not bind, the touch controller is
unreachable, and neither the touchscreen nor the pen work. Users
currently work around this by binding the device by hand at boot:

  echo "8086 34e4 ffffffff ffffffff 0 0 9" > \
          /sys/bus/pci/drivers/mei_me/new_id

where the trailing 9 is the mei_me_cfgs[] index of MEI_ME_PCH12_CFG.
That is fragile by construction, since the index is positional and any
reordering of the config array silently changes which config the device
gets.

This ID was first reported in June 2020, together with Sunrise Point's
0x9d3e, in "mei: me: Add itouch device IDs for SPT / ICP" [1]. That
submission was declined over the server platform ID conflict, and the
Sunrise Point half was subsequently added in commit 372a829862e5 ("mei:
me: add MEI device for SPT with ITPS capability"). Ice Lake Point was
never added.

Use MEI_ME_PCH12_SPS_ITOUCH_CFG, so that the device is reported with the
correct kind and the SPS firmware exclusion applies. Note this is not the
config the manual new_id workaround above selects: it reports kind
"itouch" rather than "mei", and it does not set up a DMA ring.

Link: https://lore.kernel.org/all/20200601155954.764558-1-dorian.stoll@tmsp.io/ [1]
Cc: stable <stable@kernel.org>
Signed-off-by: Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
Acked-by: Alexander Usyskin <alexander.usyskin@intel.com>
Link: https://patch.msgid.link/20261029084859.4537-1-antoniovazquezblanco@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Added the new PCI ID table entry using this tree's no-space brace style ({PCI_DEVICE_DATA(...)},) instead of upstream's spaced style to resolve the context conflict. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/mei/hw-me-regs.h | 1 +
 drivers/misc/mei/pci-me.c     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/misc/mei/hw-me-regs.h b/drivers/misc/mei/hw-me-regs.h
index 5967f95891a1f..dd44cadf6c346 100644
--- a/drivers/misc/mei/hw-me-regs.h
+++ b/drivers/misc/mei/hw-me-regs.h
@@ -92,6 +92,7 @@
 #define PCI_DEVICE_ID_INTEL_MEI_CDF        0x18D3  /* Cedar Fork */
 
 #define PCI_DEVICE_ID_INTEL_MEI_ICP_LP     0x34E0  /* Ice Lake Point LP */
+#define PCI_DEVICE_ID_INTEL_MEI_ICP_LP_3   0x34E4  /* Ice Lake Point LP 3 (iTouch) */
 #define PCI_DEVICE_ID_INTEL_MEI_ICP_N      0x38E0  /* Ice Lake Point N */
 
 #define PCI_DEVICE_ID_INTEL_MEI_JSP_N      0x4DE0  /* Jasper Lake Point N */
diff --git a/drivers/misc/mei/pci-me.c b/drivers/misc/mei/pci-me.c
index 5b6aaa4d3a1cb..2ec8f9fe88919 100644
--- a/drivers/misc/mei/pci-me.c
+++ b/drivers/misc/mei/pci-me.c
@@ -97,6 +97,7 @@ static const struct pci_device_id mei_me_pci_tbl[] = {
 	{PCI_DEVICE_DATA(INTEL, MEI_CMP_H_3, MEI_ME_PCH8_ITOUCH_CFG)},
 
 	{PCI_DEVICE_DATA(INTEL, MEI_ICP_LP, MEI_ME_PCH12_CFG)},
+	{PCI_DEVICE_DATA(INTEL, MEI_ICP_LP_3, MEI_ME_PCH12_SPS_ITOUCH_CFG)},
 	{PCI_DEVICE_DATA(INTEL, MEI_ICP_N, MEI_ME_PCH12_CFG)},
 
 	{PCI_DEVICE_DATA(INTEL, MEI_TGP_LP, MEI_ME_PCH15_CFG)},
-- 
2.53.0



