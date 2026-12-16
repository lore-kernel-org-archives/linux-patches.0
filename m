Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433082;
	b=MnQk6OGl0w6Ir5EnbI8CSBUio1w/aPPYwmAcvqigYL0fflxrw4psh7l7iB257QUzbeEg
	 q+CJWd7SMcLHsIeVOyt0wxevEOedb0fnFirByeiv/WxgA2hXtUGxTtJrc/qc+ZiuWVHP3
	 LXIfinLh7ROuBV5FBPvf5yX7diKq2VOPZjUryyHLgFTLIx4lEHHVTOTk0Xw8IMKOtIE2M
	 wTZmlIWHStLmH3Lac6D7frQob0nT68sHgHsVoTJaRu6tz2gTjg/Xy8rqPNyqPl23SvECX
	 nxsMpVSBMWfQJpaaniyQmA/4O+iKvcWKj/CgE22NOPVrvzGOVGRuK4qxOhMax06mPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VTUMDwUxb2Dz2tjnX8EC0AnJUhepa93ibXU8S0B6Op4=;
	b=v+NVlVsY7QtsvaESyZXadpjbXFe9poG3vuargpzEjNV01yPyJx7nHMmOgPO8URIktqyW
	 9O9uogzt07Mg0nWi84sBUu3IQywn8WW8Qnd6InaNXPbGjfs9b1nTLk7ouG0DB8MozW83W
	 5TllgTAFv9Z0sshxbMSsOiqZDXAG23Pbsu09MHGjxIQ3CciywUTyeaDQiD4cj7dS3hdPL
	 0f/sPM1O54mwV3aww/x/GI+hAlYjl6Q/DhT3MI3i8CaK5PFAh/88ttcoEuaaAxGF29txO
	 QF8LeQPwTTP0iPuId0nokw8D9+Dp2qgRsuuKJap3oUz2eiptrwPlqJe1iPib2y+6kvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B+w4k1OL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9223E606A32D;
	Wed, 16 Dec 2026 14:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B+w4k1OL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C721F01565;
	Wed, 16 Dec 2026 14:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433082;
	bh=VTUMDwUxb2Dz2tjnX8EC0AnJUhepa93ibXU8S0B6Op4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B+w4k1OLux0FCDXsuFiraQ8J03qaNkkFbGqNu5YBuGBuEt6QGnlm6mlryY/wdNvLV
	 x+3yOBogeSKXSX+eGwLSIEsrmnhAFJEh3wCBRroHnDphGEfKA9SqooX2Ibz++J3FuE
	 kO/3BVkkB2XEcVdvcigLc2TFVhkwNf4ejWNBalXU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0039/1124] scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove
Date: Wed, 16 Dec 2026 15:36:20 +0100
Message-ID: <20261216145343.672813529@linuxfoundation.org>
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

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit 4be084ac36f95f95e21a1e39207e87326967a73d ]

ufs_sprd_n6_init() enables the vdd-mphy regulator, but nothing ever
disables it again: the driver has no .exit callback and no other path calls
regulator_disable(), so the power rail stays enabled after a failed probe
as well as after driver removal.

The UFS core calls the vops .exit callback from ufshcd_hba_exit(), which
runs on probe failure and on remove, so an .exit hook is the natural place
to release the supply.  All other vendor drivers in drivers/ufs/host/
already provide one.

Fixes: df7320bac37e ("scsi: ufs: ufs-unisoc: Add support for Unisoc UFS host controller")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261110065457.1280-1-laixiangwu@cmss.chinamobile.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-sprd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ufs/host/ufs-sprd.c b/drivers/ufs/host/ufs-sprd.c
index a5e8c591beadd..3c29caef4a7c7 100644
--- a/drivers/ufs/host/ufs-sprd.c
+++ b/drivers/ufs/host/ufs-sprd.c
@@ -266,6 +266,13 @@ static int ufs_sprd_n6_init(struct ufs_hba *hba)
 	return 0;
 }
 
+static void ufs_sprd_n6_exit(struct ufs_hba *hba)
+{
+	struct ufs_sprd_priv *priv = ufs_sprd_get_priv_data(hba);
+
+	regulator_disable(priv->vregi[SPRD_UFS_VDD_MPHY].vreg);
+}
+
 static int ufs_sprd_n6_phy_init(struct ufs_hba *hba)
 {
 	int ret = 0;
@@ -394,6 +401,7 @@ static struct ufs_sprd_priv n6_ufs = {
 	.ufs_hba_sprd_vops = {
 		.name = "sprd,ums9620-ufs",
 		.init = ufs_sprd_n6_init,
+		.exit = ufs_sprd_n6_exit,
 		.hce_enable_notify = sprd_ufs_n6_hce_enable_notify,
 		.pwr_change_notify = sprd_ufs_pwr_change_notify,
 		.hibern8_notify = sprd_ufs_n6_h8_notify,
-- 
2.53.0



