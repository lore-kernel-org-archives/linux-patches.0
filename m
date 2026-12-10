Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916449;
	b=Do7Nps1Ocdvcx2QMhtHffZTMmzediG1r9Kq65L9AwL/8kvAQLzW+Pl+AQnOyT+gSoiVB
	 nYNyX+Wkn4dxP+SDv6mHJbmLFUzeQJG90YD1Ywnso4FIEtj01Dy9vHagiS98FDwUPRQUW
	 8bcHlL2ifRa5z4x94crwQQYkx86jUKlIeQjJdSy5w+Q0ah88NOIGwVAqvu4cmYND16buf
	 HFUYblL/gs0z/q41eCDI9rbPKg+U0ePJLHv6YwPyUk7cXGvoYJgzsAuR6ZuKrgQwdL8dZ
	 kSJBnxT5RK/BY93tUFUC7ZGs6XVawHEtzSVgaKNSJI1A7QD1iYEOZiSXuiL6wF0ewMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rT9ernhumzHj/eAODKx95dVF5pUzFYR2Lzc6CFwafPo=;
	b=aZXNJsY5NlrI4HmTYaD8Br4oRQJyeAuLDZ89458SjHgbfXIvv4NpjbP3IGJ3TPyHW3ca
	 xqxgO3jlzRsoLwPVZOzjTWUXLHgxrdjZJzSMTYJNKMc9rOhtuMFNfsoMDnnZJcIiqzpI4
	 tmZbQfNJ04/7XcCMWK6O1qh30T6kLIQTI5Fk2o0kuY/PrSAIaa0gWRe7XhjLbG3s0nWGM
	 o7U5mhrLpSQqblaHmC0z/FXadZzlSaAvf26XEUFVYw4nK9sbNrRYbIyYGBOQhyrpU+o4e
	 CeMREUcpm5NuzXxVlXJLNPknFWeQkngv/Ds/wtgpTUA7gplUYl5TVzzJdC2rezCIp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iOe7/TpX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B116606A31A;
	Thu, 10 Dec 2026 15:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iOe7/TpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB591F0092B;
	Thu, 10 Dec 2026 15:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916448;
	bh=rT9ernhumzHj/eAODKx95dVF5pUzFYR2Lzc6CFwafPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iOe7/TpXwVYs6MafU3nOaNcxp2hkZ5h6oc5Av1eHdEf9c/bJk7PN4tgf2J0AQYofn
	 f9CNySeytgQK1xrMYgiQhvzWz5F5/sD+rbUU57ZRFUzVDkcdE+YaDSTmrywqglUnN2
	 p/qhyhF/0+/gdS7Za8QferrndFjx6ZmcYOScUqsg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Peter Wang <peter.wang@mediatek.com>,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 352/502] scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
Date: Thu, 10 Dec 2026 14:38:20 +0100
Message-ID: <20261210134032.504034442@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit def1745a6a8bc44b39e8670c737c27fd38b3595c ]

ufs_mtk_init_va09_pwr_ctrl() obtains the va09 regulator with
regulator_get() but the reference is never released with regulator_put(),
neither on driver unbind nor on probe failure. The other regulators handled
by this driver (dvfsrc-vcore) are already obtained with
devm_regulator_get_optional().

Use devm_regulator_get() so that the reference is released automatically
when the UFS device is detached.

This alone is not enough, though: ufs_mtk_init() powers the M-PHY on, which
enables the va09 regulator, and nothing powers it off again on the way out.
The variant operations have no .exit callback and ufshcd_pltfrm_remove()
only resumes the device.  The devm release would then hit
WARN_ON(regulator->enable_count) in _regulator_put() and leak the enable
reference.

Balance the use count by adding an .exit callback which powers the M-PHY
off, in the same spirit as the .exit callbacks of ufs-exynos and ufs-qcom.
ufshcd_hba_exit() invokes it both on driver unbind and on ufshcd_init()
failure after the variant init, so the enable count is always balanced by
the time devm releases the regulator.  It relies on the state tracking in
ufs_mtk_mphy_power_on() and is a no-op if the M-PHY was never powered on.

Fixes: cf137b3ea49a ("scsi: ufs-mediatek: Support VA09 regulator operations")
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261119071611.117-2-laixiangwu@cmss.chinamobile.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Adjusted the insertion context for ufs_mtk_exit() because ufs_mtk_pmc_via_fastauto() follows ufs_mtk_init(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-mediatek.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index e7f5990ac70cc..8488c161a39ce 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -606,7 +606,7 @@ static void ufs_mtk_init_va09_pwr_ctrl(struct ufs_hba *hba)
 {
 	struct ufs_mtk_host *host = ufshcd_get_variant(hba);
 
-	host->reg_va09 = regulator_get(hba->dev, "va09");
+	host->reg_va09 = devm_regulator_get(hba->dev, "va09");
 	if (IS_ERR(host->reg_va09))
 		dev_info(hba->dev, "failed to get va09");
 	else
@@ -1044,6 +1044,14 @@ static int ufs_mtk_init(struct ufs_hba *hba)
 	return err;
 }
 
+static void ufs_mtk_exit(struct ufs_hba *hba)
+{
+	struct ufs_mtk_host *host = ufshcd_get_variant(hba);
+
+	if (host)
+		ufs_mtk_mphy_power_on(hba, false);
+}
+
 static bool ufs_mtk_pmc_via_fastauto(struct ufs_hba *hba,
 				     struct ufs_pa_layer_attr *dev_req_params)
 {
@@ -1776,6 +1784,7 @@ static int ufs_mtk_config_esi(struct ufs_hba *hba)
 static const struct ufs_hba_variant_ops ufs_hba_mtk_vops = {
 	.name                = "mediatek.ufshci",
 	.init                = ufs_mtk_init,
+	.exit                = ufs_mtk_exit,
 	.get_ufs_hci_version = ufs_mtk_get_ufs_hci_version,
 	.setup_clocks        = ufs_mtk_setup_clocks,
 	.hce_enable_notify   = ufs_mtk_hce_enable_notify,
-- 
2.53.0



