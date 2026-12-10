Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915032;
	b=CVgwIDXqaW9jdCNFxC0ULGgn3auE5wA/kEMo0khQ9KkR444uLAk5F+h5LxurjlXsYUD9
	 +QpLKZTqgc34G8+j/84QCs6KdRw740tZr50PZgNuhQa1XzBFZcsPK4Jzu1xm1Ce5Te1bf
	 8WQoRq5IqmHEGiGVjC63j7rcU7VVCkIbagBcLSgKvDfd0hyOvm1ugZ0jmXpZZMRd1lrea
	 ORtYkhf1tsezQWbnmZMVEVfwIEiXAjLx2RGnJ6yRwMrEApjzHR6KBpLim7zL8N+u0wcVS
	 glcdR8bqbiIUhIMqTMF7BllvToB0cFgjvukaJNtjPsU/jXtu8+y1ON2YQPlF3y0QN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VAcJqDHbfJfK3JxNTTi0TFcDwpQuY/sFtstJLrzvm4=;
	b=Y19M+RgiYm7Bkl7uCsEEchq8jSI+HWXZWhitoN2liuRobPPuuooj8/iaAFxjoahcy9+K
	 nmHSSJRkn7PGRTtair4Llyt942gJofG734WxGQFyJDdEUKPzJzFJzOgHyNO1ODBIjW1W7
	 8BdC+/MCqMpUPut/EMQFyKItxc1Y8Fr6oqLsQLZei4RoZ5X8mjj6tTH3WJ4HfiMTeoLcs
	 zXT6t7PSqCyXN/LqLdUiFLH5s8y7bUWplK6dvQNjUkc//uDvQSvdm/quWVi8deVKdn36Q
	 9O5eWVusDiRktaPn+7dROogHj7L9cJFWpsLEg/Dwf8xF774HncJk/Ta1OIbdtrFFhsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbuOLZAT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0AF606A31D;
	Thu, 10 Dec 2026 15:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VbuOLZAT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9461F0092B;
	Thu, 10 Dec 2026 15:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915032;
	bh=+VAcJqDHbfJfK3JxNTTi0TFcDwpQuY/sFtstJLrzvm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VbuOLZAT03v8D7MlSvcojmfERQthYERfvJ5mZtkQnKVRh6Lf6IWbQn4SZy3tB0nfm
	 yu7SzK6cxtmZkZXtf8qEnYM5BRanfb/mh3RrAbErRtWzrt0ghTk8fFUKiyy7LhCshD
	 rw8d3l/Gnr0KcrBfbdaHtbRpy9gy9bEYd+em9Nmk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 480/592] scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
Date: Thu, 10 Dec 2026 14:39:11 +0100
Message-ID: <20261210134044.431734158@linuxfoundation.org>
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
[ sashal: Adjusted the debugfs hunk context because the function uses __acquires(&hba->host_sem) on its declaration instead of an inline __acquire(ufs_debugfs). ]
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



