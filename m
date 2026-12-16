Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433167;
	b=qlN1gahXJuHCjTnksGEnZvh/4xOxVGYtaC6WgvgbhoWAeuCFB11DhtX768ejIpQNT4Zu
	 RoWQL9CB8xX67Hyo9+VbBi2CyO7wnlJtNUXQUrWS+r37vkezcqTknUZf5p10ODsmkh1/t
	 BWwcRB38mb/Dh6mQnFd4REajKOSpPA4l6cfLFCaa6EpYHjdRuahrl6OAaDH5AQB07fLSS
	 uPYIayj63KSAigGTwQ4sCKopfBe+nnxbLHpvI1200EI8dUkSa/tiNhrVXxWw/OX/xP+qm
	 xOfFUeEEATNvB7bnMmmyMsMJMeJNOSnSKR8sE3dTbNF0nDNZ/PXrj+5/RQKD2rIZt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mTOhADs+AJXFQRtYxER/DCny6cDP2WSL0YTcsZDheBw=;
	b=Qrf/DLRls5JdkI+nJdK5XyLhjqB1ToJuj9lvloK34jByJs51Ibd2YAJA/VZseP5LOyPz
	 mWyT0zB6mQdaVAIT0N4RmmBJAhnJpNksefTjBa3MbfPDeeRF4ZPIZtvGbq6cRfbBF88aV
	 tI1U85yWslh3Bjr9UreU5pb1edXDjxEWCW00D9JtdTDXkIX5ID9IT5xZyqj0DQOzzPKg3
	 YaMmxhIdnu/pAQBJi1omkobAjyKhrmnvi/4fMt2RaHjDNnEg1fMLOOHKBbkqeooY6FEcJ
	 puEEzjKVM8/lRcSu0Bom16MwFCGSUOLcxt0y6k9MsK82W+l87a1p4oWc7frMq1PteoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xGVRpEbK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17084606A31D;
	Wed, 16 Dec 2026 14:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xGVRpEbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D351F00936;
	Wed, 16 Dec 2026 14:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433166;
	bh=mTOhADs+AJXFQRtYxER/DCny6cDP2WSL0YTcsZDheBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xGVRpEbKMzCN5sYUWCyHmvxbW9jXgAk711XNWtfbctERM93U5AlAb/W/XD14ya/L3
	 BDiwcSTHIczHtN6imdUwS2b5X71oxNwMdOdGD178GFQK0UpLnN4oDQSvgL/23L6PrB
	 WpVWeFtOu1s1ANA8dewcEfq+k1FPmkF8T6On1Hps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0107/1124] drm/verisilicon: disable the output before enabling it
Date: Wed, 16 Dec 2026 15:37:28 +0100
Message-ID: <20261216145345.302016287@linuxfoundation.org>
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

From: Icenowy Zheng <zhengxingda@iscas.ac.cn>

[ Upstream commit c0fb88e2e8ad086cffb4d1f85a8d31cb77ad66a3 ]

When either of the RUNNING bits are set, change to some timing
parameters won't take effect.

This will lead to failure of the first modeset done by the kernel, if
the bootloader sets a different mode and keeps the display running
before it.

Flip these RUNNING bits off before setting it on to fix this problem.

Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261118153448.375639-2-zhengxingda@iscas.ac.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/verisilicon/vs_bridge.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/verisilicon/vs_bridge.c
index dc7c85b07fe32..a095b20e81c00 100644
--- a/drivers/gpu/drm/verisilicon/vs_bridge.c
+++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
@@ -162,6 +162,14 @@ static void vs_bridge_enable_common(struct vs_crtc *crtc,
 			VSDC_DISP_PANEL_CONFIG_DE_EN |
 			VSDC_DISP_PANEL_CONFIG_DAT_EN |
 			VSDC_DISP_PANEL_CONFIG_CLK_EN);
+
+	/* Disable it first to prevent stale hardware state */
+	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_START,
+			  VSDC_DISP_PANEL_START_MULTI_DISP_SYNC |
+			  VSDC_DISP_PANEL_START_RUNNING(output));
+	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_CONFIG(output),
+			  VSDC_DISP_PANEL_CONFIG_RUNNING);
+
 	regmap_set_bits(dc->regs, VSDC_DISP_PANEL_CONFIG(output),
 			VSDC_DISP_PANEL_CONFIG_RUNNING);
 	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_START,
-- 
2.53.0



