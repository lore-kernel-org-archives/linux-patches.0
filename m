Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435823;
	b=QO0E1tMeTZNQEEkHDCOdxy/SWveB3b5nShV0NuU+fqRVg+avo9y7AmEz+wC7ykQIefaZ
	 4YV6EcobPW/pGeQi5q7hPfAnX6kXqtQfLw8QN4AbrvGq2LelbEczvLH0mw4SaJilKR23m
	 rx7aHX0Ivkoxynux+7Yr60JJca78KXO66OemH7GfMDbCJ48+lS2NdXq10Dqgkv62wYgsH
	 S7faLkoNUeHDjRGWFj+OOdDbjfXMmJ9kz0g5k8FEBxoHrmIYUinkzV1khcdQvANNv0YBR
	 6YjZ3SUUqeAW5Q64T8TXAaQCSsZVmOw5uGtrn//BKcBb2tAo+aNx5nkMDnyFZUm7Okw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7/sUFOJ2CE9Zss9vrgWjOarx5HWMJGlP0Cxy68BW+I=;
	b=jydI+7VAnV8n+YRe7TXMYIiAU/AbGHyut5PtaYx2VkSVNp49A+dkSME9UHu19ccrKO/F
	 VU+tT8WP0TrcM/e8Ta+KW3ziWCwMMBSdCKM8+EYSbNkqK3CQIRZkxZ+Gzs8nx83VKF+vG
	 5htpPHt/50qJ0vW5HGVX9fSf6KiR/zzFvM7YfS2hPyBkDhehzWI4zFZTRWnrIz9I3D25m
	 jq368RD/ccjM+Xl7ouypGEt/2nBbSYN6IyxsMeKAGFsTGy3rzEt90TBxqRDADIOy4HOj6
	 hI7LaiFsppLHlCxDFHpKXGSsqq7kXVymAxxJayzR3peEJ3H8gUT6rpDGQ6tN13SBQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mCeFBC6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EC3606A333;
	Wed, 16 Dec 2026 15:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mCeFBC6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7401F01562;
	Wed, 16 Dec 2026 15:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435823;
	bh=x7/sUFOJ2CE9Zss9vrgWjOarx5HWMJGlP0Cxy68BW+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mCeFBC6hDvEK0o0hmtjRVnr8GjrWAGB4EypAFkdmSKeLplHrmtFtmPbesTBAH21YZ
	 Zqtn6xitpHvUnxX1BfHADhw9T6DXNYPm2YAue+spvXkvDN517gtCknSqC76ZcxFczq
	 LgXFFciKD3bFDQHq28/wIEFPW29W99BNuhsllbrM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Le Cuirot <chewi@gentoo.org>,
	Niklas Cassel <cassel@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH 7.3 0819/1124] PCI: dw-rockchip: Clear stale link down interrupt before unmasking it
Date: Wed, 16 Dec 2026 15:49:20 +0100
Message-ID: <20261216145403.344799802@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

commit 8e6f678dfd09b0f3d3feb72830af556877760fb5 upstream.

PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
the RK3568 TRM "is asserted after power-on reset until first link up".
The bit is thus already pending when the driver unmasks the interrupt
after resetting the controller, both in probe and in .reset_root_port(),
so the interrupt fires as soon as it is unmasked, even though the link
is up. Since each recovery resets the controller again, this results in
an endless loop, as seen on a Quartz64 Model B (RK3566):

  pcieport 0000:00:00.0: Recovering Root Port due to Link Down
  pcieport 0000:00:00.0: Root Port has been reset
  pcieport 0000:00:00.0: AER: device recovery successful
  pcieport 0000:00:00.0: Recovering Root Port due to Link Down

Clear the bit before unmasking the interrupt, and in .reset_root_port()
only unmask it once the link is back up, like in probe. Also keep the
interrupt masked while .reset_root_port() resets the controller, so the
link down caused by the reset itself is not reported.

Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
Reported-by: James Le Cuirot <chewi@gentoo.org>
Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Tested-by: James Le Cuirot <chewi@gentoo.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Wilfred Mallawa <wilfred.mallawa@wdc.com>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261123121217.1107902-2-cassel@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pci/controller/dwc/pcie-dw-rockchip.c |   24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -685,6 +685,18 @@ static irqreturn_t rockchip_pcie_ep_sys_
 	return IRQ_HANDLED;
 }
 
+static void rockchip_pcie_rc_unmask_link_down(struct rockchip_pcie *rockchip)
+{
+	u32 val;
+
+	rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
+				 PCIE_CLIENT_INTR_STATUS_MISC);
+
+	/* unmask hot reset/link-down reset */
+	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
+	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
+}
+
 static int rockchip_pcie_configure_rc(struct platform_device *pdev,
 				      struct rockchip_pcie *rockchip)
 {
@@ -738,9 +750,7 @@ static int rockchip_pcie_configure_rc(st
 		return ret;
 	}
 
-	/* unmask hot reset/link-down reset */
-	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
-	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
+	rockchip_pcie_rc_unmask_link_down(rockchip);
 
 	return ret;
 }
@@ -897,6 +907,9 @@ static int rockchip_pcie_rc_reset_root_p
 	u32 val;
 	int ret;
 
+	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 1);
+	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
+
 	dw_pcie_stop_link(pci);
 	clk_bulk_disable_unprepare(rockchip->clk_cnt, rockchip->clks);
 	rockchip_pcie_phy_deinit(rockchip);
@@ -937,16 +950,13 @@ static int rockchip_pcie_rc_reset_root_p
 		goto deinit_clk;
 	}
 
-	/* unmask hot reset/link-down reset */
-	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
-	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
-
 	ret = dw_pcie_start_link(pci);
 	if (ret)
 		goto deinit_clk;
 
 	/* Ignore errors, the link may come up later */
 	dw_pcie_wait_for_link(pci);
+	rockchip_pcie_rc_unmask_link_down(rockchip);
 	dev_dbg(dev, "Root Port reset completed\n");
 	return ret;
 


