Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914923;
	b=4RZojxY+dBygKFAslz/2gBRKqsx6Ru41d3VZTXysBYLUu8JnUgfWFXH+jukPIRLt1ryK
	 ldRp5nQ1gMejQ8eptpIJ9j6yDltd1F7qKjFntgZwuRnsamxidPaKeZPMU4vWaZ654bzDR
	 mCIvga/Ik+vixzJIcgX/dFzZwrJfZgDKG0mzycc0RerxjiWRnikCgPCuRcKIgTgddQuMS
	 Uw2dcnWpSMeiBiQrOR74peMD0bDKEfsXLI7ptfdkwhe/elUj2xGQIbTiFAtP62YsWa9F9
	 0rms9iVVJ2OMdxBArVMbnM0P7ptIS6jJI5jd/QVz4tws2jixE+a2ZIC82/4GW4KX8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7G9YCBDZRcY3ZR1+RfGppuCGe6H5fIUvcRFt5SzQ/Gs=;
	b=ziKO0oS1WeDMTjRGWmiWRaYJcm254g6HsBcYoSREGNyhuEICHYYBjtb8uedFRR9W+WKa
	 XrC7hUyUY0T347/m4mi5WEXI0xushIldjryhYp0nNbdEKSClHdAZIcTOkxr2GAQ3qizS3
	 3t6xrbv7nkMLOcowVvQEn8XUao2R57GGTEEIJEq+r32kRSoOwqqes2NnnaJtlMO83cucz
	 ihPlch9HWEWIl6NKR9AUBDKw7WNdK1PD1c7l1I0B70pYQO5avwOehGBKKAPOb+aO+9mcH
	 3907bLJ6/Nx/EF+M/T/baaxZ3KWuJgQibuJQhH4NewkdYXs3NMAay0aJy6vNBubToaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Do/pYvIC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DF3606A33C;
	Thu, 10 Dec 2026 15:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Do/pYvIC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34D61F0092B;
	Thu, 10 Dec 2026 15:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914923;
	bh=7G9YCBDZRcY3ZR1+RfGppuCGe6H5fIUvcRFt5SzQ/Gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Do/pYvICbKi/4Wc7d8Teu2oh3Bm1byRf9WceE8l1itdIa/sIpgFfoGnpU6osJg+mL
	 kfDoEWZE+vYQgO4rvGwgiNaKhRa6/ZqSdVJ0NvTLPug7f+KX1DIXTGMAVz+j+5i6vm
	 T4MvNxT1XGXJQa2yoeYmkN0YnfBZjZAEpvKdPXaQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 441/592] drm/xe/hwmon: Unregister hwmon before the device is unplugged
Date: Thu, 10 Dec 2026 14:38:32 +0100
Message-ID: <20261210134043.438283300@linuxfoundation.org>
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
[ sashal: Adapted hwmon cleanup to the single probe failure path after registration and the DRM unplug in xe_device_remove_display(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c |  7 ++++++-
 drivers/gpu/drm/xe/xe_hwmon.c  | 24 +++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_hwmon.h  |  2 ++
 3 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index a2d10450e27d0..9b2420ae89fab 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -761,7 +761,11 @@ int xe_device_probe(struct xe_device *xe)
 	for_each_gt(gt, xe, id)
 		xe_gt_sanitize_freq(gt);
 
-	return devm_add_action_or_reset(xe->drm.dev, xe_device_sanitize, xe);
+	err = devm_add_action_or_reset(xe->drm.dev, xe_device_sanitize, xe);
+	if (err)
+		xe_hwmon_unregister(xe);
+
+	return err;
 
 err_fini_display:
 	xe_display_driver_remove(xe);
@@ -796,6 +800,7 @@ void xe_device_remove(struct xe_device *xe)
 	struct xe_gt *gt;
 	u8 id;
 
+	xe_hwmon_unregister(xe);
 	xe_oa_unregister(xe);
 
 	xe_device_remove_display(xe);
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index aa11728e7e796..f67337b63b324 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -833,23 +833,22 @@ void xe_hwmon_register(struct xe_device *xe)
 	if (!hwmon)
 		return;
 
-	xe->hwmon = hwmon;
-
 	mutex_init(&hwmon->hwmon_lock);
 	if (devm_add_action_or_reset(dev, xe_hwmon_mutex_destroy, hwmon))
 		return;
 
 	/* There's only one instance of hwmon per device */
 	hwmon->xe = xe;
+	xe->hwmon = hwmon;
 
 	xe_hwmon_get_preregistration_info(xe);
 
 	drm_dbg(&xe->drm, "Register xe hwmon interface\n");
 
 	/*  hwmon_dev points to device hwmon<i> */
-	hwmon->hwmon_dev = devm_hwmon_device_register_with_info(dev, "xe", hwmon,
-								&hwmon_chip_info,
-								hwmon_groups);
+	hwmon->hwmon_dev = hwmon_device_register_with_info(dev, "xe", hwmon,
+							   &hwmon_chip_info,
+							   hwmon_groups);
 
 	if (IS_ERR(hwmon->hwmon_dev)) {
 		drm_warn(&xe->drm, "Failed to register xe hwmon (%pe)\n", hwmon->hwmon_dev);
@@ -858,3 +857,18 @@ void xe_hwmon_register(struct xe_device *xe)
 	}
 }
 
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
diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
index c42a1de2cd7a2..46045f836ca60 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.h
+++ b/drivers/gpu/drm/xe/xe_hwmon.h
@@ -12,8 +12,10 @@ struct xe_device;
 
 #if IS_REACHABLE(CONFIG_HWMON)
 void xe_hwmon_register(struct xe_device *xe);
+void xe_hwmon_unregister(struct xe_device *xe);
 #else
 static inline void xe_hwmon_register(struct xe_device *xe) { };
+static inline void xe_hwmon_unregister(struct xe_device *xe) { }
 #endif
 
 #endif /* _XE_HWMON_H_ */
-- 
2.53.0



