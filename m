Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436903;
	b=hgmjeVL7J2ckjgxhumGkdxhnCnoK9D5GGPc2oGw8CA5s47kuvoO7fRZvSI1+78X/y5o+
	 B1DJA2OLzod4HWpYmGJoaCYTK3Pai8Q3IR3u/w+t2g7ZrrZJMPJ/Pt4xlLhdm+yD+0xms
	 JOmYiIcnatre3k/3flCSAz0Y6HjDRrqYOj2SvF+NG0e8Obgb4ECNH+1rIIJk2LLXPaQnG
	 Ju8NqLbZKevMZgjjCQ3waj78qyzXsG7vg+lJtmqDB0vHvz5X5PJbREEm7nvPHBaUPiNrT
	 omCl73szld6K2a5LWGgkANLNEFTovwRPDUgOyfg64kKgYMhOvBDz9wXh8XKNIuXIjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/tnxVdQnJBy92UZK6/071ezeTmcBLYw5Kp1y8u37+1A=;
	b=35tdTpcKwyt0i+URERRD9rJCI1OI54pA79B1efo1tkLv+lgtnNMxjIELcGoSSCxM43j4
	 0CaQof1RSs6lsLhoe4oKN0qFw+7GvOK9OHUSib6AeUFo57t819X8AdOKZzJO83hHarNzj
	 XrxCmyoS16m03oiM2i9L0+uP1F9sF5KhIuYkB6bGzjoio1k6ksaTzaikwIK5TF/zcTGNJ
	 +1ELq6wOh0GbS+9alDliBylXJNga+fsAB5Bik9edG5yqYNQlWIsy11wxJy5RhacM/X6Rv
	 eslFJOwVK1fOEPM5h7A85Ww2o4s5hKcP4nHGqGZPdEAKm6Ox6XGGp7KvZQi7hXFjp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UdVSeGfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FE9606A31D;
	Wed, 16 Dec 2026 16:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UdVSeGfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35BEC1F01562;
	Wed, 16 Dec 2026 16:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436903;
	bh=/tnxVdQnJBy92UZK6/071ezeTmcBLYw5Kp1y8u37+1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UdVSeGfwO8HW5cStNoyOLLMuVF0Rs3EjoCv5FbGpz0cKwz6IWUaPR+idmmdrhN/Fg
	 osAJi958pNWvda75OdlFc9O3AXpeRWACDTqD+bpnvk7AV2FxVM/I6JJIDsMnKo8Ffb
	 8+quX17fyinCR4e6d1kk+z9uXnsfa2LckAqX7F4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 062/986] scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove
Date: Wed, 16 Dec 2026 15:38:41 +0100
Message-ID: <20261216145331.095305227@linuxfoundation.org>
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



