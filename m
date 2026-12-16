Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433535;
	b=1G89VVKB/JqRTT3Gmbkr+qnIWIKGACVqbjByoPQm5tpxJvRsHp+sZhcFrh2wdCECYiav
	 yzMpg43oY/BFbcF2syZvuO2rbLD6KH2gipJIS94xEv4sg3Cu+ZO8XkqMgtTLflsOUsnab
	 WCjAAEsadrp1RSDAXgUB7gkctP7mhwfNCy8WhUVw/yfT6l/F4GGBMP5lO8Wv+mG+wNerH
	 Hbxr7IeiYIpPpZI+ScNv2ekElDptXHh1d9/GW3FZwyAgzizAYxL83fFFOSJgLTzwmufpu
	 6jSuNJKnkte4P8c7xBG/rcFb7UuPqER7T0AKcAJ3ae7h2UEKEcNYYoJ/gTA+F/4U1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y/ewwiJKF8RvVEND756689vfTGonZqJtklCVDbSRlSc=;
	b=0WlX74eYtHGGgsYJXUwmkdqg1D8oefvUOv6JUA8TTdbP66iGXy4xudEI52qs2UJu7KR7
	 G4TdCw2QSoXVT+v3tOR4Pduuss+7vSjzk+q+XojKBsUK3Rp43yVQrxQ4MLvb0Owfe4LVD
	 fttwhxexULaLYlg016Hem2G+3KOjTfrx0yqAqDkwBpAUp+NKYZFymeZ5q0ykXNQDKzEbk
	 aXOOji+zpJ0xTbMV80ij1Y64Y3u8Ws4OdiSTdkXRH2DLKm5pAQkaYqPGBhdQzcnrryr5V
	 RsRgywOjNLKiICZsqbh739F9s3UB0/Y9VoB7GdiTym0KGWYqbcWF//V/ZOKvA6lM58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="L3NHxU/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71435606A31D;
	Wed, 16 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3NHxU/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7508E1F00936;
	Wed, 16 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433535;
	bh=y/ewwiJKF8RvVEND756689vfTGonZqJtklCVDbSRlSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L3NHxU/lTxZh9UEy/kRTlZZvfYNP2mq1LiedJKl8MG5ixeDS5iSzGRWyoVUcJ8Iyg
	 4UgOjAKz6tdZENsWHJAj6PL/6tzNCYcsXirWBPrMfolwqi18Sk3lfMS/Eiz5E4tZru
	 MfLPEvQhoIP0yr/IJWZ/5ADJJm4DEbzrmgYENLMY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joonhoe Kim <26rote@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0237/1124] scsi: ufs: qcom: Reprogram ESI after a host controller reset
Date: Wed, 16 Dec 2026 15:39:38 +0100
Message-ID: <20261216145348.432340254@linuxfoundation.org>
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

From: Joonhoe Kim <26rote@gmail.com>

[ Upstream commit b3da73f09499b34faf5c43c50e1d09e4286226de ]

ufs_qcom_config_esi() returns early once the ESI interrupts are set up.
ufshcd_config_mcq() also calls it after every host controller reset, which
clears the ESI base address, the vector mask and ESI enable. After the
error handler has reset the controller, the completions then arrive only on
the legacy interrupt while mcq_esi_enabled stays set.

Allocate the MSIs and request their interrupts only once, but program the
ESI registers on every call. The MSI message is not cached for platform
MSIs, so keep the one written at allocation.

Fixes: 519b6274a777 ("scsi: ufs: qcom: Add MCQ ESI config vendor specific ops")
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
Link: https://patch.msgid.link/20261022165006.1275-1-26rote@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/host/ufs-qcom.c | 12 +++++++++---
 drivers/ufs/host/ufs-qcom.h |  2 ++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 08f83d789e46e..e013d96213c49 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2382,7 +2382,9 @@ static void ufs_qcom_write_msi_msg(struct msi_desc *desc, struct msi_msg *msg)
 {
 	struct device *dev = msi_desc_to_dev(desc);
 	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
 
+	host->esi_msg = *msg;
 	ufshcd_mcq_config_esi(hba, msg);
 }
 
@@ -2409,8 +2411,10 @@ static int ufs_qcom_config_esi(struct ufs_hba *hba)
 	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
 	int nr_irqs, ret;
 
-	if (host->esi_enabled)
-		return 0;
+	if (host->esi_enabled) {
+		ufshcd_mcq_config_esi(hba, &host->esi_msg);
+		goto enable;
+	}
 
 	/*
 	 * 1. We only handle CQs as of now.
@@ -2449,12 +2453,14 @@ static int ufs_qcom_config_esi(struct ufs_hba *hba)
 		}
 	}
 
+	host->esi_enabled = true;
+
+enable:
 	if (host->hw_ver.major >= 6) {
 		ufshcd_rmwl(hba, ESI_VEC_MASK, FIELD_PREP(ESI_VEC_MASK, MAX_ESI_VEC - 1),
 			    REG_UFS_CFG3);
 	}
 	ufshcd_mcq_enable_esi(hba);
-	host->esi_enabled = true;
 	return 0;
 }
 
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index a5ad5ce44a192..1a20e007a546e 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -5,6 +5,7 @@
 #ifndef UFS_QCOM_H_
 #define UFS_QCOM_H_
 
+#include <linux/msi.h>
 #include <linux/reset-controller.h>
 #include <linux/reset.h>
 #include <soc/qcom/ice.h>
@@ -359,6 +360,7 @@ struct ufs_qcom_host {
 	u32 phy_gear;
 
 	bool esi_enabled;
+	struct msi_msg esi_msg;
 
 	u32 saved_tx_eq_g1_setting;
 	u32 boot_spare_cfg;
-- 
2.53.0



