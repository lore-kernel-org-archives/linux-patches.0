Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916927;
	b=Fhgngc5icj3TTzurN9hSBlybAK0KKX66at7/xdtIWoKw9H3jeILxi+PbezVWx6MeOXUd
	 gJzATx8efxMq9nN4AH516dTEsw8y0nQDMvR51Gp8ob4LjVIqedIQ1g84v6vMZgLf5nflz
	 I5hXd8oPaSTHGHgCNcbCz7/HZs/tCgOf7I1h7v9y9HQ77CSG0Dill8ZGmTjZVeMHrsYHl
	 KN5ztj0HDDnYsYRX3kI7Tbwz963A2zGsms0P4M4jYirw6XtgXYREs4cjxKzVxiZ0AyvB7
	 +oVBg60mhAldfKQTu82auFNqOchw6f48ECAzquxOVtsz6BFi3AYlM3ibF5wOW91ZVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oh7d9uOsSNfRe1IJZW12O6TbGUBGBtoS+ZIPhl4bD8c=;
	b=CAXSASsLG+dn/A4DVYU6pv5kPF1tFh6GrDYQoVZ8MuUCq8cNV50kVoLyXoaBjG1vDbkT
	 mlVJbJO/WvQ4MFRP2ZbeuDTeshduv8/zlTVVbm36KQadKImlxPMEsguzYfv0mTL+SHpbV
	 Yc0CpNZF9NuFxeU0WXUrUc7Dr0E7TJwmVLSg5CLhWhrU3Cqa1SMGVrqwiF0Rq4amz/S9/
	 thNVlFCr8uNvlteKWgMtil25PwamLfccpDhwMX44aXNBXrzo8iFB5J+EVeGAfQUwqdYDS
	 Xc4LaGUHFJI4sblVC05ZgP6F6z+H/YJw7S3Lq+t5iwzffq1zaZA/0+zdFPU8+xtXx8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kEEBq3aG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E334606A325;
	Thu, 10 Dec 2026 15:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kEEBq3aG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6631F0092B;
	Thu, 10 Dec 2026 15:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916927;
	bh=Oh7d9uOsSNfRe1IJZW12O6TbGUBGBtoS+ZIPhl4bD8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kEEBq3aG1YFO/RlzkvKjZPEmCaVMuVRAeDp/yXV9rOL4q/lWfDFtZyyBezglJfyhq
	 1ULzaoDH3BGMLghOy/wjbmXYmXdhaPQg2JZRES3RIygUMMpnlgccluEVly8C0VRvT9
	 LczpwPBbcZAQqkWTlkdyQeKEKUNmUdvCuiTzw2xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 048/443] scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
Date: Thu, 10 Dec 2026 14:34:11 +0100
Message-ID: <20261210134021.111146148@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit cbab12e5b4a7f49d5add4301de275351269cd431 ]

ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() resume the
UFS device W-LUN with ufshcd_rpm_get_sync() and ignore its return value.

For clkscale_enable:

 1. The W-LUN is runtime suspended and clock scaling is disabled.
 2. User space writes 1 to clkscale_enable.
 3. ufshcd_clkscale_enable_store() calls ufshcd_rpm_get_sync().
 4. The W-LUN runtime resume fails and the W-LUN stays suspended.
 5. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 6. ufshcd_clkscale_enable_store() enables clock scaling and resumes
    devfreq while the W-LUN is still suspended.

For auto_hibern8:

 1. The W-LUN starts a runtime suspend.
 2. User space writes a new value to auto_hibern8.
 3. ufshcd_auto_hibern8_update() sees that the W-LUN is not yet
    suspended and calls ufshcd_rpm_get_sync().
 4. ufshcd_rpm_get_sync() waits for the runtime suspend to finish and
    then runs the W-LUN runtime resume.
 5. The W-LUN runtime resume fails and the W-LUN stays suspended.
 6. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 7. ufshcd_auto_hibern8_update() writes REG_AUTO_HIBERNATE_IDLE_TIMER
    while the W-LUN is still suspended.

Add ufshcd_rpm_resume_and_get() wrapping pm_runtime_resume_and_get() so
failed resumes drop the usage reference automatically, and return early in
ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() when it
fails.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261029040003.2100003-3-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Replaced the ignored ufshcd_rpm_get_sync() calls with ufshcd_rpm_resume_and_get(), using the older ufshcd_hold(hba, false) signature and a hand-edited older ufshcd_auto_hibern8_update(), with the helper placed after ufshcd_rpm_get_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufshcd-priv.h | 5 +++++
 drivers/ufs/core/ufshcd.c      | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f68ca33f6ac78..8802f16487413 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -267,6 +267,11 @@ static inline int ufshcd_rpm_get_sync(struct ufs_hba *hba)
 	return pm_runtime_get_sync(&hba->ufs_device_wlun->sdev_gendev);
 }
 
+static inline int ufshcd_rpm_resume_and_get(struct ufs_hba *hba)
+{
+	return pm_runtime_resume_and_get(&hba->ufs_device_wlun->sdev_gendev);
+}
+
 static inline int ufshcd_rpm_put_sync(struct ufs_hba *hba)
 {
 	return pm_runtime_put_sync(&hba->ufs_device_wlun->sdev_gendev);
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 24d1321a9b519..509f9f4d96b5a 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1574,7 +1574,9 @@ static ssize_t ufshcd_clkscale_enable_store(struct device *dev,
 	if (value == hba->clk_scaling.is_enabled)
 		goto out;
 
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err)
+		goto out;
 	ufshcd_hold(hba, false);
 
 	hba->clk_scaling.is_enabled = value;
@@ -4282,7 +4284,8 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
 
 	if (update &&
 	    !pm_runtime_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
-		ufshcd_rpm_get_sync(hba);
+		if (ufshcd_rpm_resume_and_get(hba))
+			return;
 		ufshcd_hold(hba, false);
 		ufshcd_auto_hibern8_enable(hba);
 		ufshcd_release(hba);
-- 
2.53.0



