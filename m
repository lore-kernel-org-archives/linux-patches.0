Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380349;
	b=eSeukTt4wOJ2/m+YeZb5iByzVpJU4WOhEW9N5XXHk5dO/HejwofIA5XzM/fsAnfEehDv
	 0FOsiOklEnAvBSowMh+7Fl/17K+6PyAUwAOBQ3+UqGFaTGn0Knox+pYQkiMrTU7n2BRLO
	 EOib9xMlNmyl0GNhSuR+dceeikPf3zL/LOOHWxeAfPYqOed1xJrdA+mXXEpvBPSzjO37a
	 uYOxnAyvwf4ywhDQ8pxXOkz7mOoR078GBqpPBZHka4yOHoyB5z0ispznWkpxweWZ46gd6
	 ClUU+KKNDfDyRzwJ3FziyKu/30wvsLftYe4Lixufh4+RUfba7qq6yp29ketF5pZB6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWs+1SnBWXYUSyFBKSagQSjdPjq5wW7xnTcR4+oN6BU=;
	b=ZxOapv+2WxO1/dcA8d4MpFv9jPyhLCSFIUhKVGiKUKPoDXqSkZzV4p8hLcI+h580iNHO
	 j/5s446OAm3qVXcunnqVDxK9sxlz+OyZ1mhFCMUfTJ/vkMv+/tCu6CRD3K2dK2S6JRAb/
	 bNfYMivELViY54uc6R52mN4q+HmcCqFY/Kn99RnQ6NwpUI6FactKcG5h8HlnFTLq3K7+h
	 rt5Drog3pi7S5WhIzTbryiRWoxgIz0AfcWN73xIX/pGGqwRmPo4McTv0sycE4BRlEb3DL
	 5M8Zs+R1dqB22QK8swHATI62ik8sEOB61sfCgWodRyoJ+esY8QgqLqS9RKPWVZGH3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRYL7uzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E75B606A338;
	Fri,  4 Dec 2026 10:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRYL7uzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDA21F00A17;
	Fri,  4 Dec 2026 10:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380349;
	bh=gWs+1SnBWXYUSyFBKSagQSjdPjq5wW7xnTcR4+oN6BU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DRYL7uzw2qtAGP84ct0D42ZuNQ4m90NqPgG7FAiBk6ziK0mstFjoHYocZbXbBE1k1
	 UuOI3Mx7rkunFcPG+DkfkMsn3CGvO5YgLMn4JhYiPu3KRQ9Jo1WAq1w2YZxnXqCnH6
	 u03AYatD8uhtgXBJoHcJx76+nv8rc4YvZZi7ASpw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 236/742] drm/xe/hwmon: Unregister hwmon before the device is unplugged
Date: Fri,  4 Dec 2026 19:01:40 +0900
Message-ID: <20261204100641.339699091@linuxfoundation.org>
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

From: Rodrigo Vivi <rodrigo.vivi@intel.com>

[ Upstream commit 72296e02b46a34e52c8b97c5ebf95c2a970373fd ]

hwmon was registered with devm, so its sysfs attributes stayed
reachable after drm_dev_unplug() until devres teardown. A reader in
that window accesses an unplugged device, e.g. the PMT energy read
on BMG.

Unregister it explicitly in xe_device_remove() and in the probe error
path, before the device is unplugged. Removing the attributes waits
for in-flight reads, so none can run afterwards.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Fixes: fb1b70607f73 ("drm/xe/hwmon: Expose power attributes")
Link: https://patch.msgid.link/20261120152753.1346010-2-rodrigo.vivi@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 6bae3d8f569445db5e3385b61efa5f9ba9eed3d3)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c |  9 ++++++---
 drivers/gpu/drm/xe/xe_hwmon.c  | 22 +++++++++++++++++++---
 drivers/gpu/drm/xe/xe_hwmon.h  |  2 ++
 3 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 7ec5d301f9995..4e661fbf54228 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1141,7 +1141,7 @@ int xe_device_probe(struct xe_device *xe)
 
 	err = xe_i2c_probe(xe);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_hwmon;
 
 	for_each_gt(gt, xe, id)
 		xe_gt_sanitize_freq(gt);
@@ -1150,7 +1150,7 @@ int xe_device_probe(struct xe_device *xe)
 
 	err = xe_sriov_init_late(xe);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_hwmon;
 
 	detect_preproduction_hw(xe);
 
@@ -1163,10 +1163,12 @@ int xe_device_probe(struct xe_device *xe)
 
 	err = devm_add_action_or_reset(xe->drm.dev, xe_device_sanitize, xe);
 	if (err)
-		goto err_unregister_display;
+		goto err_unregister_hwmon;
 
 	return 0;
 
+err_unregister_hwmon:
+	xe_hwmon_unregister(xe);
 err_unregister_display:
 	xe_display_unregister(xe);
 	drm_dev_unregister(&xe->drm);
@@ -1176,6 +1178,7 @@ int xe_device_probe(struct xe_device *xe)
 
 void xe_device_remove(struct xe_device *xe)
 {
+	xe_hwmon_unregister(xe);
 	xe_display_unregister(xe);
 
 	drm_dev_unplug(&xe->drm);
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index b47c083e52b6c..1997fd6be1746 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -1652,9 +1652,9 @@ int xe_hwmon_register(struct xe_device *xe)
 	drm_dbg(&xe->drm, "Register xe hwmon interface\n");
 
 	/*  hwmon_dev points to device hwmon<i> */
-	hwmon->hwmon_dev = devm_hwmon_device_register_with_info(dev, "xe", hwmon,
-								&hwmon_chip_info,
-								hwmon_groups);
+	hwmon->hwmon_dev = hwmon_device_register_with_info(dev, "xe", hwmon,
+							   &hwmon_chip_info,
+							   hwmon_groups);
 	if (IS_ERR(hwmon->hwmon_dev)) {
 		drm_err(&xe->drm, "Failed to register xe hwmon (%pe)\n", hwmon->hwmon_dev);
 		xe->hwmon = NULL;
@@ -1663,4 +1663,20 @@ int xe_hwmon_register(struct xe_device *xe)
 
 	return 0;
 }
+
+/**
+ * xe_hwmon_unregister - Remove the hwmon interface
+ * @xe: xe device
+ *
+ * Called before the device is unplugged, so that no hwmon attribute can
+ * be accessed afterwards.
+ */
+void xe_hwmon_unregister(struct xe_device *xe)
+{
+	if (!xe->hwmon)
+		return;
+
+	hwmon_device_unregister(xe->hwmon->hwmon_dev);
+	xe->hwmon = NULL;
+}
 MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
index d02c1bfe8c0a0..e67e0134f02a5 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.h
+++ b/drivers/gpu/drm/xe/xe_hwmon.h
@@ -12,8 +12,10 @@ struct xe_device;
 
 #if IS_REACHABLE(CONFIG_HWMON)
 int xe_hwmon_register(struct xe_device *xe);
+void xe_hwmon_unregister(struct xe_device *xe);
 #else
 static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
+static inline void xe_hwmon_unregister(struct xe_device *xe) { }
 #endif
 
 #endif /* _XE_HWMON_H_ */
-- 
2.53.0



