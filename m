Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444518;
	b=trOa6eQsmj2PBJElQDfpWgkj9/ph7G7SI3QuDoEPUYotpJr7cmxbF2EjNtSVx1j8kT3R
	 ikzphrx89X1NuxGlVA7d9BHAC7Xbd+RttTdSFrZHZt8GX0PuqY+LbknxmF8UDXWth3xDH
	 wKmm9JwON5na7XbMxwl2F29KfRiCVIn+B94cvvN/xTAqoMEyCjurM1rwMAlvbTl+e2rLB
	 P3AimJPGHTH/gxZLlhBS8jAKlT06hwIaWMcweVyGm8nT21fW9Tud0Z9+PNqVczsQ3RoJy
	 Ifr0HxRQ8YLg8KM5MvcnAPbOJvgEYvv3mh/o1pmn/cZkU/hhoEosO0KwKfdSH/jooNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pk1dCeCySJQor36KIPka2YEJh8ydA5LuahZVGjX1fMQ=;
	b=CAUyeeoQmO/7tqQ5COF6lxjHxqfkYUAfrJ9vI8o63quP/uhdF4lW5eI5sZKuce09yPR0
	 DWvV0/QCAo8E6tOjwzJN0FRWTeCb1PFdMz1BRgzhSoBYtsoo5uoe24meRALCXg4m4tWLc
	 9rvMxIBA8E35VbijQhhR25kLGWOSNFgNPTT6ao2QoJ0Um1vI/WZRLiXxWwEDGFl87EkDC
	 1uwea8tWeIRtuQgOzaB2UuWb2D2UGII7eFi7tFHPJsMqd3sd2zgSPvf33520zNcX6l7Xx
	 IDkGFT/foHcTKQbiNMjdvtddbWMBRpfIOgl7GdtLYwke9KyeNXC/Wld7KXGICN9xg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XkkKQDFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1490606A696;
	Wed, 16 Dec 2026 18:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XkkKQDFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C541F00936;
	Wed, 16 Dec 2026 18:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444518;
	bh=pk1dCeCySJQor36KIPka2YEJh8ydA5LuahZVGjX1fMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XkkKQDFfTx8RsCPQgbdkpy97eLs6JhKMSXCbQ+NfeSS6TWnZej5xse/6WeXVg+OfH
	 9ogVAfYCimUJeZwwArJ+pcGkzycOM4vaNIFr32vqvhER2/c9IB7I90UOkgsc6FlH4I
	 D7LwjDMm0rwxthfeuWPijShwV0XkahB5gbj+QWVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <jjc@jclark.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 120/540] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Wed, 16 Dec 2026 15:46:17 +0100
Message-ID: <20261216145249.337708742@linuxfoundation.org>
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
index 3c81ea343a2c1..daa442637318b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1212,6 +1212,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.53.0



