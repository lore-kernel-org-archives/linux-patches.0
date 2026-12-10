Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913310;
	b=raWIZVrtAUveUEJndx4KxGYfeJ0V2ItybEcz80uBGrYXlRobgfmQosDAKKqBS+b+w1/q
	 veO0E2rhYK1ixTuGwnMoc/FbDrHYbqrIWgvOH9c9N2LBT7uRHDypdxmHs0FjaiXNnX9Z9
	 ow9ikTkt+mVm3Cfy7aiw6CRUXjcoM0fRomKK+FcGaJ7WSPkLHKG3NKwalUnNkMw4pse9f
	 S8WXug8eCSj/4g4xvUcxck4KextRX+N29I7o4LjISaEmRUFLsw6D0GF6rO/ay9Cn1HLI8
	 6S8dBRAbqsvvs4w8LTcEQiX2AoglIhaz2bHYNP5HCNNeNaKEG5HwD35HkVeUg+YVBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hhRRnBAkWlOO4CvwWkSVUF4Ny27btOC9kZFK4kWxH94=;
	b=J6IfIPruOgIwtprv94JFuOWPNYaCHzBWdFiG83yp3+A0WGq8XXNQBiBcSDsU5fymO+HK
	 RtO2NV5ZzWuvQrwo3QBz+05bufZi20R9W6+MufTnGFk+Dra+qgCy847IKicnyuNmBPxNt
	 hxP0N9uuuaSLkvJmQGQMqyxFQidvHe6ww2j+0xB0MfXtwISjMKpIsnjcN1PeKv+9Bbj90
	 gXWP1FV5STGreOoDL0DxT1NLureaKypOEDaL2R63Cz6BsY7UG/xO/1D2PQmgHDFs8ygfT
	 mrnUUCMOAy1B1WF/JjAHoicky4lNJUz8ALoc7KhzTwPBgC6anHg+0eEFrvq7stYVagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2ZZmRaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE4C606A335;
	Thu, 10 Dec 2026 14:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2ZZmRaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016691F00A14;
	Thu, 10 Dec 2026 14:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913310;
	bh=hhRRnBAkWlOO4CvwWkSVUF4Ny27btOC9kZFK4kWxH94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2ZZmRaL9PfYJg6uslR9zqA/oWb9/oHIgS+F8A5rnMbzzlm5mdeDe8AuWEnezmCHr
	 La2s1aM7u6PRlTTPR+jDgE0WpX2vo7z4Tvp+JKDHaIv3OPCMhCcr7XHavIJB2Ay3ZX
	 Qh8K9eaQQqqMy0Uz1/ODI1c1B/aMFoWCYktIci5Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 434/588] scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
Date: Thu, 10 Dec 2026 14:38:26 +0100
Message-ID: <20261210134042.972682810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit 9eb89611d95914e47cec62826e4000396df0f953 ]

ufs_hwmon_read(), ufs_hwmon_write(), and ufs_debugfs_get_user_access()
resume the UFS device W-LUN with ufshcd_rpm_get_sync() and ignore its
return value. For example, for a hwmon temperature read:

 1. The W-LUN is runtime suspended.
 2. User space reads temp1_input of the UFS hwmon device.
 3. ufs_hwmon_read() calls ufshcd_rpm_get_sync().
 4. The W-LUN runtime resume fails and the W-LUN stays suspended.
 5. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 6. ufs_hwmon_read() sends an attribute query UPIU while the W-LUN is
    still suspended.

ufs_hwmon_write() and the debugfs writers that use
ufs_debugfs_get_user_access() (exception_event_mask and tx_eq_ctrl) follow
the same sequence.

Convert all three call sites to ufshcd_rpm_resume_and_get() and release
hba->host_sem before returning the error, ahead of __acquire(ufs_debugfs)
in ufs_debugfs_get_user_access().

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Fixes: e88e2d32200a ("scsi: ufs: core: Probe for temperature notification support")
Fixes: adbabdcf0db0 ("scsi: ufs: core: Add support to retrain TX Equalization via debugfs")
Cc: stable@vger.kernel.org # needs "scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper"
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261029040003.2100003-6-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Replaced ufshcd_rpm_get_sync() with the error-checked resume helper, but dropped the __acquire(ufs_debugfs) marker and kept the older __acquires(&hba->host_sem) annotation since the lock-context infrastructure is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufs-debugfs.c |  8 +++++++-
 drivers/ufs/core/ufs-hwmon.c   | 12 ++++++++++--
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-debugfs.c b/drivers/ufs/core/ufs-debugfs.c
index 6dece24baad15..9b15a0fadce6b 100644
--- a/drivers/ufs/core/ufs-debugfs.c
+++ b/drivers/ufs/core/ufs-debugfs.c
@@ -68,12 +68,18 @@ static int ee_usr_mask_get(void *data, u64 *val)
 static int ufs_debugfs_get_user_access(struct ufs_hba *hba)
 __acquires(&hba->host_sem)
 {
+	int err;
+
 	down(&hba->host_sem);
 	if (!ufshcd_is_user_access_allowed(hba)) {
 		up(&hba->host_sem);
 		return -EBUSY;
 	}
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err) {
+		up(&hba->host_sem);
+		return err;
+	}
 	return 0;
 }
 
diff --git a/drivers/ufs/core/ufs-hwmon.c b/drivers/ufs/core/ufs-hwmon.c
index 34194064367ff..cbdfd26d30010 100644
--- a/drivers/ufs/core/ufs-hwmon.c
+++ b/drivers/ufs/core/ufs-hwmon.c
@@ -61,7 +61,11 @@ static int ufs_hwmon_read(struct device *dev, enum hwmon_sensor_types type, u32
 		return -EBUSY;
 	}
 
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err) {
+		up(&hba->host_sem);
+		return err;
+	}
 
 	switch (attr) {
 	case hwmon_temp_enable:
@@ -113,7 +117,11 @@ static int ufs_hwmon_write(struct device *dev, enum hwmon_sensor_types type, u32
 		return -EBUSY;
 	}
 
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err) {
+		up(&hba->host_sem);
+		return err;
+	}
 
 	if (val == 1)
 		err = ufshcd_update_ee_usr_mask(hba, MASK_EE_URGENT_TEMP, 0);
-- 
2.53.0



