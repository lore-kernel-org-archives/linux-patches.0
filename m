Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381708;
	b=d8D11nIQSO4ZlKb0u5CZG/Ds+4NwDWXxhG3+T7YN9LqCqQ/vBQGR0SoXv/FPNeHBpyn0
	 CiE+9cCFSQ5eAWar/403IZzZH/UoZ7x+wDyPgdEsUNUdr1EQ3IHK15YQWdqBxA53xgzuO
	 /JoBJg6eW9o+o/PC5S1JHMeupknlyzjWvsSLld1c4Yo8L5ZbeppCO4gjGmyP+CIG38+wG
	 Jq1Mgm8R+gBzgDpc4jEe9TOYiJD2yx7Myb9fKTKXkej3awcIUwigaXXIcd2jAJtC6Dn9w
	 ulIyMjepjsc1FL3FdiXqwdnqnOT8C8H+SAA+6SEIcA/VMiMmI5DWxKY14wHP3Y8TTgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MVIpRLvj+PEExim9rGzkoPWVuCKTqapOxcGAsNGO6g=;
	b=aH4qmCkmhDXm7iZCllGC42Q7Odp4aHRNArBc8qaHVVj5hFYLKOc1JE3SkcVhJxjkvY7c
	 CUE7XPLOlaydtuzZqQ24NCSudLsSF2IUQwZTHTYyfps/HtuIs2sa2WpBWuJusjT3c10SO
	 9KgFCRLK2HbbqwVMzlFYSdn+pf4NKSsxQliRkaBEH8ZZBcVB1nkOsG3VJQZgiVVl1kq5g
	 LCqjiaysYhp2Yn4nwOMYi50dkckYs14ApZXe59TXE16gUGGaBNNsf3KrfA1C164/Bqj3X
	 PPUOpnNS2Oxenf69NkoRHPVBV5qaQb+yQwEyfIwyb3z/0DxkKfltuPCabpJwWxYnl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XquRkh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819A5606A322;
	Fri,  4 Dec 2026 10:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XquRkh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1181F000C2;
	Fri,  4 Dec 2026 10:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381708;
	bh=8MVIpRLvj+PEExim9rGzkoPWVuCKTqapOxcGAsNGO6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1XquRkh2zAhzVpRArsm4ETJgcJVyDX99IZ4p4C/etyeLDb3Rw4p8xW4JtcXtFwU17
	 86KIWQcT4g6BvjPq0FmDMB1CVmXBSBbNZKeXCU6qzszpQMp7IRrNUYiiecoDw+PoI+
	 OnBJPFz7aA4/eYrH2iSt7PXod7moWYcXPhdSZsE4=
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
Subject: [PATCH 6.18 138/703] phy: ingenic: fix unbalanced regulator disable in exit
Date: Fri,  4 Dec 2026 19:00:37 +0900
Message-ID: <20261204100631.557883974@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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



