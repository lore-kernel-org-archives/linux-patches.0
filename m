Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381349;
	b=aXVpBkmg9NHYl6s7pQz2ngIq/JSkDEvSNxmcc86RS83p7JYSiRKg81tgDP++0GkjM67Y
	 /2ZAGuyScRV7sgui5n6/W0+877ryw4jIkYIguThbl5eOF83HXcn32Pj0fMnIRumC8Ri7U
	 8CpOYMlUX6G3X0POrauhlHGlXcYcp1bWF2+A8vFkuB2JZLkNWPxusfx1a1bRcRhhND1fp
	 H9ToKzXQefhnoUkp/SMpU2u3eNoovSldHMKmLSPJCkxa7yZ7bymCqXB/0fg4iONHiK0C8
	 Q8+ZxKK5N+PLrmmb7KoSk6OoYAKbvmHLOJfpcE6Q9O5iCj+f9rFD/HA9QfAAHNM6tkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7DGLN4DYe4TE2311R1TLQP6uG3Gba42SP6Owcwiu9Y=;
	b=1x7Przv8tyk30mltJMywVK2Dv7XuOS2tIKZMsT8B1DpqztaTtZDNs8dG58d0+RPvnA49
	 tTVyaCOX5mGm/ElkhiJfxW0ntI/0nbwImX+9lYXu8YlvzMvJkCHd5VBg8/s8vQ5OpGWHu
	 v83Nk+0MiJE52UyzQEA7VQFelaVLLamyvy5Sp8bdFoooYKJ8O08CQKmDsqNDlL+1+2qIf
	 z3izofs1LIu88CEvzONkvNIUEmP3PEYPhERmuF8FHnfKNiG4RkiqWug4y5Gxj7T+avjOY
	 IHdoa1HG0f8sArRkAx2UWeqLDpQahRizALLM3neEDcCdKAxsn/UQGkQQdgzh4g1XJTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBwmPExT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E4F606A330;
	Fri,  4 Dec 2026 10:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dBwmPExT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1E41F000C2;
	Fri,  4 Dec 2026 10:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381349;
	bh=x7DGLN4DYe4TE2311R1TLQP6uG3Gba42SP6Owcwiu9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBwmPExTdJ9q5+25XrBQAWgZEAgGm+tDrUmacB80XAbkD/cBpSAK5HmqOheyXcxT4
	 /0vRHVI93qBUL1APmc7qRv1OxXmyeyIcLV+Kn8dw85AvsODS+YsNPz7pr1jqW1dc8/
	 F5pB4/YYoBa5NDSo67tBmUmHqmJflYpS1ozK+mL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 658/742] scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
Date: Fri,  4 Dec 2026 19:08:42 +0900
Message-ID: <20261204100652.557782858@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

commit 9eb89611d95914e47cec62826e4000396df0f953 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufs-debugfs.c |    8 +++++++-
 drivers/ufs/core/ufs-hwmon.c   |   12 ++++++++++--
 2 files changed, 17 insertions(+), 3 deletions(-)

--- a/drivers/ufs/core/ufs-debugfs.c
+++ b/drivers/ufs/core/ufs-debugfs.c
@@ -70,12 +70,18 @@ token_context_lock(ufs_debugfs);
 static int ufs_debugfs_get_user_access(struct ufs_hba *hba)
 	__cond_acquires(0, ufs_debugfs)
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
 	__acquire(ufs_debugfs);
 	return 0;
 }
--- a/drivers/ufs/core/ufs-hwmon.c
+++ b/drivers/ufs/core/ufs-hwmon.c
@@ -61,7 +61,11 @@ static int ufs_hwmon_read(struct device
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
@@ -113,7 +117,11 @@ static int ufs_hwmon_write(struct device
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


