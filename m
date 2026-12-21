Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869952;
	b=SzBitti1v1f6aZWZGIQS4yOigI+145kO3T3jrygQumn8+kFyU+SOtphatfplR91IWn6k
	 q4eVnzun+N75ErIf1Tldp4TRkZlDW4eUeBMAz3HtcIQtKMCvygc+tSMJtWJMs/D+yj9iW
	 kMDK5O1hkNbv4Dke91Za3ZfjEFjXkdt5+yuIVE5oXoBxiPfpdAeW0JXYWIUu020ah2QRP
	 kwVztb1statF6tDHWfzyDPGPE/ew1iuu326L6VtiF81yN8T1elswsKY9q0NHtxS3ZXvs7
	 mot5hbISNvf9DI0o2MELix18LB3dsrGlaQfxGxcr6JA/zui4mr8LVQznfqYekHyL5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hCwLSv/Hy5n7uyU6yyCNdveCkElqXUg3mCe6G1psASw=;
	b=fRlwCCeuEaaynJ3Z+saNqzcbML505iIkX3nh6EgiA/nWr3m1eeMQsOMIlF5h6g2YSn6P
	 YsXmx+wDG2rUUgaXxWtw7aZOEXec3pj+yhrdwpCcksiGFv6eoMLZNmMo7D64OdmHfgCSm
	 3R1VpqiowqLEjA9/zg1bmhPbYwZN+6bN3kyyEQ8eTD5RSsOKMNo9NyzIQ/UGNeh5a5A++
	 O4YtwEWainpvlZ9Huwk/wPUOa/bFWk+HPkXAuOyAlg3yNxAZZSJaA+RPpcXzGccKg2DAW
	 7M/T20p3jJUPakITnLtfbb1R5xIo8thWKYCWzRCmJ+PgkubTCxh3IWQfDqmCEGe2zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XLzb2L9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B15F606A31A;
	Mon, 21 Dec 2026 16:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XLzb2L9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE261F000D9;
	Mon, 21 Dec 2026 16:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869952;
	bh=hCwLSv/Hy5n7uyU6yyCNdveCkElqXUg3mCe6G1psASw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XLzb2L9OAapleblCATM5XR8RCOqc9SwN8VGXww4CDFWZH5MBrY9ktjDSaiYaH3mHn
	 Tyqq2UmZbogabME/MPqyjJKfS3dT9HYwJeWEQLj3vrPUbSfrm05275aEpFu+RN4fHc
	 ln3fJmTetHFHDQnTBBdFexUKKLyRx0JlhOKr4ah8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Hans Zhang <18255117159@163.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 242/336] PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()
Date: Mon, 21 Dec 2026 16:53:03 +0100
Message-ID: <20261221155109.000809966@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Ja Mozart <zhangtao.ma@rock-chips.com>

[ Upstream commit 9888b5f7401546695692cc1f5120385941c67e36 ]

PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
u16 pointer:

  *(u16 *)prev_ptr = __prev_pos;

but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
16 bits get initialized, the upper 16 bits keep whatever was on the stack,
and that garbage is later used as a DBI register offset:

  pre_header = dw_pcie_readl_dbi(pci, pre_pos);

which can read from an unmapped address and crash:

  Unable to handle kernel paging request at virtual address ffff80009bd10148
  ...
  dw_pcie_read
  dw_pcie_remove_ext_capability
  rockchip_pcie_ep_init
  dw_pcie_ep_init_registers

Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
by the macro, as already done in dw_pcie_remove_capability() for the
standard capability path.

Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Tested-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Hans Zhang <18255117159@163.com>
Link: https://patch.msgid.link/20261214025212.1113825-1-zhangtao.ma@rock-chips.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index f2e2dbae050b2..71fe184e2ae8b 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -260,7 +260,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
 
 void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
 {
-	int cap_pos, next_pos, pre_pos;
+	u16 cap_pos, pre_pos;
+	int next_pos;
 	u32 pre_header, header;
 
 	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
-- 
2.53.0



