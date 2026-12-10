Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915007;
	b=E0KOrwlIiiVrPeVA7jFOEpJrwkxEULx3cBavIm1dP5rc5G7kdRY6AzBypYfTy9m/Wa8E
	 KGlAe8tZbAglF7mgiiTsaWXA1U6FsbV928AhY/Lv1GeYbUPJVw/Dq1K6YyfmeVotldqRJ
	 uHQ45IqMOY7Vz/vDh/wzVe9SchocvuHmTJa6hp0d+p7J57fzjs6y51dw3XtW0UEgy+BVP
	 TNMi8IaseE4HsozpfPdxP8YZmtDyng2498GD6pE4GWzoqRxDA9GVVUzMUkAXErGyIh/nA
	 VQWnqERIsq2J8M4IAc5t+TYdBT+Q0uU+JN5YwVUEJ0uX6iUPUQgKO5LSZUEMGHOBREg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KIsVHL/GVMEkOd9jbvBwtwMOb6x3yOmq+sSfJJuMcg=;
	b=ffGVHlx24E0kx9wTIxbSivJpWrRIx4ETIw0HDfGg3Xf+GGfQB+9KxIUuPiD5dZUxV4mV
	 979ZBhjsunZfZfr4OWJmwShIh+7IpBdmo9D67lahcsbP5lQR4a9BTDMQr5E/oM28Oen9d
	 CHob21+sNwUdXPHCLJofGnm6sMZRV2XyYI0iFTBMp+NNiTscD1EEU1n9TU6w8FZUe7HKF
	 pROWLvx1CfIBKl3hk5uVElXxKpN/YOptw+2tMmZwEpaMawZZeZDNCWhnP7PHM3EIn7HKE
	 6VVHwuDJd7hfzBmDxWOw/FeqNhmlZcu8w78K28dGrbh0xKB5Tfa66Ze353nKhHcyWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMPaQbes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2B9606A325;
	Thu, 10 Dec 2026 15:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMPaQbes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600D71F00936;
	Thu, 10 Dec 2026 15:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915006;
	bh=/KIsVHL/GVMEkOd9jbvBwtwMOb6x3yOmq+sSfJJuMcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WMPaQbesfcz7oOFeLaQqC5DBO9rn/TD5CajtMY9Bl9aVXUIZigC/aEAnQrfROAxLg
	 093XQnZdoJir3BnikLNxTPZnsUJhqN6aK1LZS9796LCbrm6bi1BbEy3MNarXxIvMTF
	 51HrVnQV/YNugzwsUidRzcugAgVm4JwE/WDMjHZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Peter Wang <peter.wang@mediatek.com>,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 433/592] scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
Date: Thu, 10 Dec 2026 14:38:24 +0100
Message-ID: <20261210134043.237432287@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 1053166105139..250db0fbbc295 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -637,7 +637,7 @@ static void ufs_mtk_init_va09_pwr_ctrl(struct ufs_hba *hba)
 {
 	struct ufs_mtk_host *host = ufshcd_get_variant(hba);
 
-	host->reg_va09 = regulator_get(hba->dev, "va09");
+	host->reg_va09 = devm_regulator_get(hba->dev, "va09");
 	if (IS_ERR(host->reg_va09))
 		dev_info(hba->dev, "failed to get va09");
 	else
@@ -1133,6 +1133,14 @@ static int ufs_mtk_init(struct ufs_hba *hba)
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
@@ -1915,6 +1923,7 @@ static const struct ufs_hba_variant_ops ufs_hba_mtk_vops = {
 	.name                = "mediatek.ufshci",
 	.max_num_rtt         = MTK_MAX_NUM_RTT,
 	.init                = ufs_mtk_init,
+	.exit                = ufs_mtk_exit,
 	.get_ufs_hci_version = ufs_mtk_get_ufs_hci_version,
 	.setup_clocks        = ufs_mtk_setup_clocks,
 	.hce_enable_notify   = ufs_mtk_hce_enable_notify,
-- 
2.53.0



