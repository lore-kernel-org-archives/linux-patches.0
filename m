Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385703;
	b=KVDAlygK1JoCvQTVU7Fo/l3F4K+LngVAUxLDJoJjjlOAwXjATBouoOkSDRnebWPiqJoh
	 DNIMgWKKSkJgmwJEmSvV2U1wscFgP8EX9KATn3iAL0pwBjdczftCNQZJxQ3EUcq3abltG
	 K7THOC1Yp7w4VD2xGeNADmZeDwbrYp69upnVpJbWHSK1qzeEXwa7THpNNLnZPB9QVVocw
	 VedKa+aPhFcUgHqIpZ6HoXCOjQLV2FVIEXcb20sv1L36JbrQSi0z/JeWc72aYPn4aoUNg
	 bVSptJuoBkTYH2zAgO4rLyuLv5cXi0wSeT8dOulhaF0e0DaakHhhbCzln/xfneY3wYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uVwvtaPCliwzglANB41UGIdxVsSJB9rfHqwrK4sm5cg=;
	b=ygPzt6XuyzFa8sYwP+0sOJd8g4raVf4JNLSyl8U3QFn2hb8vYYkfuTHArUJxoRkSlCBI
	 CimQTshVg47KNdQbuKpneOADRu38nLbPQnTmTDpQvzS88hZQkpv4k/yjGIpeiHAAOU9si
	 +qLtZi1U0CvuilUSzCWpkQr+lN3q8zmsv7CPDMnvX6MQ6kDLrO7ckQQ5O6dvXmPqVvUfi
	 y+68zTztUX51vHup5qVyzHYf9sDC6bGrHWIy+Uday2Ci5q+R3SkEoYtwyGfpwnZ9ve+4A
	 AJs6dDxbAV+FvGpFIXJf5h7rEzvgp1hoXlzf3oMCYF+iyBiXEtXEY3iFTdm2ZJhgTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vMl9AVup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A159D606A322;
	Fri,  4 Dec 2026 12:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vMl9AVup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1291F000C2;
	Fri,  4 Dec 2026 12:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385703;
	bh=uVwvtaPCliwzglANB41UGIdxVsSJB9rfHqwrK4sm5cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vMl9AVupPY0kzOSd+ZKgHws4BGkA2R56ez4gnNs/1ma+hxFaDQfzG4KLfRaXKylxZ
	 Xf3DUvXVnMLrzl9SLzevMF38ugFaFUKuoHkr1Wexxwt6MZw+auhZZlpZFlf4NpWAmJ
	 N2Sw2wDrwLHLTyxqPNr1T/cFsFENNJ+GNsyMCXsg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 0659/1167] usb: dwc3: xilinx: fix system suspend and resume PHY handling
Date: Fri,  4 Dec 2026 19:01:26 +0900
Message-ID: <20261204100719.222628752@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

commit 2fad8d241a6833d0c7aeafa0ab596e83c7b4ec9c upstream.

System suspend and resume error paths do not handle PHY and clock
resources correctly. Suspend calls phy_exit() without first powering
off the PHY and ignores failures, while resume can leave clocks
enabled if PHY reinitialization fails.

Propagate errors to the PM core and unwind resources to ensure a
consistent state on suspend and resume failures.

Fixes: d6edcdc1ef06 ("usb: dwc3: xilinx: fix usb3 non-wakeup source resume failure")
Cc: stable <stable@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260928120015.3152461-2-radhey.shyam.pandey@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/dwc3-xilinx.c |   24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

--- a/drivers/usb/dwc3/dwc3-xilinx.c
+++ b/drivers/usb/dwc3/dwc3-xilinx.c
@@ -350,13 +350,26 @@ static int __maybe_unused dwc3_xlnx_runt
 static int __maybe_unused dwc3_xlnx_suspend(struct device *dev)
 {
 	struct dwc3_xlnx *priv_data = dev_get_drvdata(dev);
+	int ret;
+
+	ret = phy_power_off(priv_data->usb3_phy);
+	if (ret < 0)
+		return ret;
 
-	phy_exit(priv_data->usb3_phy);
+	ret = phy_exit(priv_data->usb3_phy);
+	if (ret < 0)
+		goto err_phy_power_on;
 
 	/* Disable the clocks */
 	clk_bulk_disable(priv_data->num_clocks, priv_data->clks);
 
 	return 0;
+
+err_phy_power_on:
+	if (phy_power_on(priv_data->usb3_phy))
+		dev_err(dev, "failed to restore PHY power after suspend error\n");
+
+	return ret;
 }
 
 static int __maybe_unused dwc3_xlnx_resume(struct device *dev)
@@ -370,15 +383,20 @@ static int __maybe_unused dwc3_xlnx_resu
 
 	ret = phy_init(priv_data->usb3_phy);
 	if (ret < 0)
-		return ret;
+		goto err_clk_disable;
 
 	ret = phy_power_on(priv_data->usb3_phy);
 	if (ret < 0) {
 		phy_exit(priv_data->usb3_phy);
-		return ret;
+		goto err_clk_disable;
 	}
 
 	return 0;
+
+err_clk_disable:
+	clk_bulk_disable(priv_data->num_clocks, priv_data->clks);
+
+	return ret;
 }
 
 static const struct dev_pm_ops dwc3_xlnx_dev_pm_ops = {


