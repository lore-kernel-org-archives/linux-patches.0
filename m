Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869149;
	b=SiK6OuDpc94Nlnq0ak64YoplRN8Qyh0G51Lxnus7TFrnxdM3/YRTzHQdQtBh/FbarX0g
	 f9+PGu4IIyldur/rezN3LXW+2njw+hJ9pQvsai5A3ehGjdMPPOv57nD/jPDwInaWpCdIc
	 upVsSXMc55RsH+XRKpQv1Ytqw6g/SZTYaEt7r7oVlFMmG9LxTBu/xZEoukl3vbVm/d62C
	 HEYOgGp0ibijzmpI3G7CY+TPVqwrUKwc+op+klR/cIyTEyQub49B51YIOZo0EfkE/s4Hn
	 Gx3D9gOy8h/OcbX8fW7mtuwAHAGdmwTn7TH0/GyAQruo0nfSqKanDJD5WERSRYLtqeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3r4RJu9kRChE6tCciLihyupy1ffaLgnKUhjh6ZE+YKE=;
	b=IfaZJkD+w4iYdyw/EzXgYJf808lZSdsmmhAak/siN6rTH7qOWjeFvDtMyHdglLxWJYiQ
	 Qacglq5cLvegZnEtK0SNZ173kMXs00dbrIiwJaJZELMoJp6BZ23EGUJx8rJ9vbKznl1n9
	 LqMOHWSp2SQPpFhypq9rPQR28s14PHgroaoQQO33P+DvlN8PhVPHNBj+pvkEtD9AJsMLY
	 0yxk08who9JpYNcJVrpTL3KEFQFPQO+xN1JVOYv44WiTNXU/6uN4oUbO4asRUeT1O3icC
	 ilM5r4De8z5V3sYMc92WpSDCppT1Nli7MXtzTAFe+gQevZEMSDITx+2Hx4f2wDkGudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SrqJcp2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53228606A31A;
	Mon, 21 Dec 2026 16:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SrqJcp2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C161F000D9;
	Mon, 21 Dec 2026 16:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869148;
	bh=3r4RJu9kRChE6tCciLihyupy1ffaLgnKUhjh6ZE+YKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SrqJcp2ScoKJGNvYf0XdcB49gJI51fTcz+rgL5sHp9D8lejCvxDPQ1Ye531rGzUh2
	 k+NV7C7Ff9EF4WDInYhyuxDZ9+7z8kvOBKdPp2s+UGHoRRlp5tn+J7EChNnF8o7xdr
	 qakgrxTwBVjiVjr3CZYy8YaYTCxN1OytzuSh5k+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Hans Zhang <18255117159@163.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 282/359] PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()
Date: Mon, 21 Dec 2026 16:53:02 +0100
Message-ID: <20261221155112.599299802@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 9297d0e607e3a..d2372191d71f3 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
 
 void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
 {
-	int cap_pos, next_pos, pre_pos;
+	u16 cap_pos, pre_pos;
+	int next_pos;
 	u32 pre_header, header;
 
 	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
-- 
2.53.0



