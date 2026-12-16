Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436994;
	b=qahBaX7ozVZk6r5DgGqzhnZH+oCOr5s8idma9627fqCD2IVh67Kza6Db5zurlJXdzfTP
	 AT3Zihdris4f08kbH22zJiRz4KSwTPanZORXfqRk7GGLKSX5DvD2e4d8UEey9/pSgfshf
	 7rEMoO1Yv8hOs2/BBieH1kGQ6hT/Anlaw1M/K9IcwNHSXPO87TyMgH4zH9+exOydZHmuU
	 qBpJ2848+Snq/s11tDgx27eTYavSSrjwJUhSwoMETPynJ3mif3mrDcoUQ81Q889hQMSgO
	 iUGIBsLVk5rwI2QKGs0vq0SJtZ0steZ6h8J36hyfvzgRgKEaeXDNg012v5f4wFZ+m8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W4YsBswAouxe9DmPxMJKu5l+1bSmJOTBRPvsw36Efs8=;
	b=LitRSC+lpikWOpX+Y8OTY2zhUUL0aH07wfbx87La+rVIA+pI024xWopdD5Lm9zUPxl3w
	 vLBPeteJBcW1sAAC+jj8afZV4SOg1l5ThmXYUxM53h8XoYAeINMr+O6b/Kqk/Gtlo0QOY
	 N1cT/c+6bvSFsRxx5DL67R7DZSeGFdOlI1WK2KtTOxQuDgC4593VyUbkvyIqkTydn1cDJ
	 fAP32Iq42iAgdEmDe8aovltcxpwjQk8O7UDDl5HCy9D+jyehNlKQqGfG95cNAb8Mb7gTW
	 Rs4qMHhL2p5sCaUpdkf+AJo/aqujXRpxIUWnh4E1Mn0HQRW4jTDmo1fplt1pwPTY3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOstaufV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B9E606A320;
	Wed, 16 Dec 2026 16:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOstaufV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256E11F01565;
	Wed, 16 Dec 2026 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436994;
	bh=W4YsBswAouxe9DmPxMJKu5l+1bSmJOTBRPvsw36Efs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jOstaufVVxt3HpIc5BO3g45u9ay+yD8v1c5KN3JxDo9vmYtQDX+VfxijmndYHmK5E
	 FHm60mL57aBEEKjXMM9MUxgtyrEFBnvDwGUWUduJ57OTPBwi+zGV5HxVsXPT0n2X4E
	 q3jOcDZdm6hszYwxQFP061iyziX8Uw7Zzhx0Yj74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 131/986] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Wed, 16 Dec 2026 15:39:50 +0100
Message-ID: <20261216145332.733874483@linuxfoundation.org>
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

From: James Clark <jjc@jclark.com>

[ Upstream commit 5b9348168b132b7880362fa4e1013495ad389665 ]

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
pin instead of stopping it.

In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
clears PPSEN0 and then writes the stop command (0x5). The MAC reads
this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
frequency setting.

Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
("net: stmmac: fix disabling flexible PPS output") made the same fix
for dwmac5 after the XGMAC code was copied from it.

Fix tested on the DE25-Nano.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261205092716.17734-1-jjc@jclark.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 1c9fbf2b5a3f4..73d88c3bbda85 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1182,6 +1182,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.53.0



