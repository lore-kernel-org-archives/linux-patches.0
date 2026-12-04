Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379984;
	b=TxVoeUbmE7ggMY+Ih9a6IiKXBjgnQdx6oOApwFG+DjZm/ISA76pLaZlKsY/v/juBriNK
	 k0rnht8zoeE75SBn+gmso+pyQjizeByy4rGbz1MwjK9yVl+dwFRsDxvhWH8g8yX6sc8qJ
	 vFca3NxIIczyLvNVWal0CDQe/rZl6mQJuZX4uiZXgHEbfUp39VXD0rD3yHHfsT5DK3hGN
	 cf+se25WChGMv9K6XVuOMkkEtbLMz95/oXHQ6ieyAwRh7ON0BX7lH5BpBspUwQe+JOwqz
	 acDatvwM2pgH87XHrzuwj7IthjYrc26jX2MNDn143IlOQ+TsVBiwgGaI3S4XdTBO9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmqNeOpS0ACciLzpWkdEUs1CCTyGXRa1Hf8rbs8h+LY=;
	b=V+nMOZbG8M+vfS7EbRwr1F+z8RnPiZHR85KUCIEVFPlCdONt3Wflcunm4tlC3SDKtOGy
	 Yft8OTLxuREYgw4dVoJ4ugA8CCW+GAWFBR5myIBG6yCN+uWZaSK0yF/7AhnrPyeNBCZ8w
	 ZWLiex9MM/Yzg+GwDXwJyhX7oCTzyRbBvnQBiHPvDCekfsVmNh15P643MAntXBooNTYq2
	 vqTIi/FBkmS4WvXzM7htHJibPetNT4vuCe+fOrpBCcUO/yODC6JFUrHH1CgdH0luMlPyp
	 nr5eVJdlgSXY/lobb5NMSttIDjj7byau0rQfhfRARNQhp2n1/+7fWdFIkGMZHxHCS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dExvW/xU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24947606A322;
	Fri,  4 Dec 2026 10:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dExvW/xU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2EE1F00897;
	Fri,  4 Dec 2026 10:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379984;
	bh=VmqNeOpS0ACciLzpWkdEUs1CCTyGXRa1Hf8rbs8h+LY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dExvW/xU6DxJCgFuDakWt1TGzTKHCRqMNcSx/Aw6V2fUqSyICtXVElvdC25kyxXaV
	 J2zOZu3PnY8Dl64B1Hqwhs1bG2WEw9HcN72EfwYa/fChoiUNKyBCjZI9jADQOQYAE7
	 OGFd2/EoqUnhVcvXw4Ux6xibnbbn/E/OfevqEue0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Gu <ustc.gu@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Olivier Louvignes <olivier@mgcrea.io>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 078/742] phy: ingenic: fix unbalanced regulator disable in exit
Date: Fri,  4 Dec 2026 18:59:02 +0900
Message-ID: <20261204100637.158397814@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Felix Gu <ustc.gu@gmail.com>

[ Upstream commit 71c1be5cc4e083852c8437bd6afcb99ee3050e8e ]

exit() and power_off() both disable vcc_supply, so the regulator
gets disabled twice for every power cycle, causing an unbalanced
disable WARN.

Drop the regulator_disable() call from the exit callback and leave
the regulator to the power_on/power_off pair.

Fixes: 31de313dfdcf ("PHY: Ingenic: Add USB PHY driver using generic PHY framework.")
Signed-off-by: Felix Gu <ustc.gu@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Tested-by: Olivier Louvignes <olivier@mgcrea.io>
Reviewed-By: H. Nikolaus Schaller <hns@goldelico.com>
Link: https://patch.msgid.link/20260906-ingenic-v1-1-2311f3df8ddc@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/ingenic/phy-ingenic-usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/ingenic/phy-ingenic-usb.c b/drivers/phy/ingenic/phy-ingenic-usb.c
index 7e62d46850fda..d8e5ef302b748 100644
--- a/drivers/phy/ingenic/phy-ingenic-usb.c
+++ b/drivers/phy/ingenic/phy-ingenic-usb.c
@@ -124,7 +124,6 @@ static int ingenic_usb_phy_exit(struct phy *phy)
 	struct ingenic_usb_phy *priv = phy_get_drvdata(phy);
 
 	clk_disable_unprepare(priv->clk);
-	regulator_disable(priv->vcc_supply);
 
 	return 0;
 }
-- 
2.53.0



