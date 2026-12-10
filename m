Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914708;
	b=Crb6+X2bsb363+GNdiXezj4KLlmd1kc516ZuctvcSw7uIXQ6QsrHlbHUAJucfWJz2pwI
	 xO1AVUR63m7PiANP1Cwo+amK7PeCmJKCfdD7rhZLgT24BYixMEQwR0YNzlVsDpwBZCA90
	 impxVftg+Rk/EHmDAqyJocs5X2YimhOQE+RQ5Jd2qmxKDbw9oL+R051HniHiKkkKZEgSP
	 E1j9MaTXB22MyL28WZP812gTYYrnoTuEZgMxfxHg4+D/SsgJR8NOdvL/yKpfPhKbhynYe
	 w6qVNo4vesKpomq3AD3kLhv19+0LC4uJI1ZramMn3MruiFj7EB1H5acDD6THrd5+B2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P6Y3j+UTiT55I8Gahly9dEKhiCl900e1oyNoOWCL6PY=;
	b=H8JRiOv3ghJQxzLvhukG1ksUM6Ev6XIcQE2OkmsfHCKPsKYRv74+aesWOB9OIoOGauz2
	 hSkkK4Pi1k4c6r6o9l+WoD8NJSGg01p0G6ttm4tKSvkxxWzMtLSut0R5j/Hlsfxqxh1N/
	 XFH4+V0cEMgjpQh04dI9YtXutP8pPZN/oVPP5aQyOSmq1bUeS1N2q3ndW80jb1voQrb2w
	 XfbKMz/SNedAcGmoBWO0t5zd5LzxJY2SP2WPCLaHt8e3Ydb4JMwOoy6jE8AFrgV98pG1O
	 LsC5Rw9WB3aRkEqwxKjBxEqdUh/y7lM6Wr6+36NZ7yRh575UKbmm53boKClpitFQ8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KPcV13m1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200F8606A32D;
	Thu, 10 Dec 2026 14:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KPcV13m1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCDA1F00A12;
	Thu, 10 Dec 2026 14:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914708;
	bh=P6Y3j+UTiT55I8Gahly9dEKhiCl900e1oyNoOWCL6PY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KPcV13m1uAT9RZ835KOZSel0PRzgFbUIozUxm+swQtIRl2hjYM3MSqkhDGHUlwR3P
	 PMWIPt4RVsHA1CPBFSkwLulOYxk4/w4WC5suhq9kRI65HOHY+TVNRI8B0lKfhlGAyv
	 kEIBggCGdL19L2smSyGkmqweuAF74LBgcNLJiZRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 365/592] drm/xe/pat: Return error from xe_pat_init_early() on unknown platform
Date: Thu, 10 Dec 2026 14:37:16 +0100
Message-ID: <20261210134041.609357600@linuxfoundation.org>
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

From: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>

[ Upstream commit 7539edbca32d63ce309f5e29cb9d595b0959466a ]

xe_pat_init_early() currently only logs an error when the platform's
graphics version doesn't match any known PAT table, but continues
probing with an uninitialized pat.ops. This can lead to a NULL
pointer dereference later when pat.ops is used.

Change xe_pat_init_early() to return an int and propagate -ENODATA
to xe_device_probe() so the driver fails to load cleanly instead of
continuing in a broken state.

Fixes: 152d7f2db978 ("drm/xe/pat: Handle unicast vs MCR PAT registers")
Signed-off-by: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Link: https://patch.msgid.link/20261012122522.2307625-8-dnyaneshwar.bhadane@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
(cherry picked from commit e952337c3dbccf600ddae3bb1d38e996172ac8f8)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adjusted the probe context for the missing xe_uid_probe() call and placed the PAT assertion before VF handling clears xe->pat.ops. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c |  4 +++-
 drivers/gpu/drm/xe/xe_pat.c    | 12 +++++++++++-
 drivers/gpu/drm/xe/xe_pat.h    |  4 +++-
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index a5b15bf6f25af..a2d10450e27d0 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -623,7 +623,9 @@ int xe_device_probe(struct xe_device *xe)
 	u8 last_gt;
 	u8 id;
 
-	xe_pat_init_early(xe);
+	err = xe_pat_init_early(xe);
+	if (err)
+		return err;
 
 	err = xe_sriov_init(xe);
 	if (err)
diff --git a/drivers/gpu/drm/xe/xe_pat.c b/drivers/gpu/drm/xe/xe_pat.c
index f291a1730024a..5983ce33da288 100644
--- a/drivers/gpu/drm/xe/xe_pat.c
+++ b/drivers/gpu/drm/xe/xe_pat.c
@@ -380,7 +380,13 @@ static const struct xe_pat_ops xe2_pat_ops = {
 	.dump = xe2_dump,
 };
 
-void xe_pat_init_early(struct xe_device *xe)
+/**
+ * xe_pat_init_early() - Init early pat table operation.
+ * @xe: the &xe_device
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_pat_init_early(struct xe_device *xe)
 {
 	if (GRAPHICS_VER(xe) == 20) {
 		xe->pat.ops = &xe2_pat_ops;
@@ -440,8 +446,11 @@ void xe_pat_init_early(struct xe_device *xe)
 		 */
 		drm_err(&xe->drm, "Missing PAT table for platform with graphics version %d.%02d!\n",
 			GRAPHICS_VER(xe), GRAPHICS_VERx100(xe) % 100);
+		return -ENODATA;
 	}
 
+	xe_assert(xe, xe->pat.ops);
+
 	/* VFs can't program nor dump PAT settings */
 	if (IS_SRIOV_VF(xe))
 		xe->pat.ops = NULL;
@@ -449,6 +458,7 @@ void xe_pat_init_early(struct xe_device *xe)
 	xe_assert(xe, !xe->pat.ops || xe->pat.ops->dump);
 	xe_assert(xe, !xe->pat.ops || xe->pat.ops->program_graphics);
 	xe_assert(xe, !xe->pat.ops || MEDIA_VER(xe) < 13 || xe->pat.ops->program_media);
+	return 0;
 }
 
 void xe_pat_init(struct xe_gt *gt)
diff --git a/drivers/gpu/drm/xe/xe_pat.h b/drivers/gpu/drm/xe/xe_pat.h
index fa0dfbe525cd6..a1402e78fed65 100644
--- a/drivers/gpu/drm/xe/xe_pat.h
+++ b/drivers/gpu/drm/xe/xe_pat.h
@@ -34,8 +34,10 @@ struct xe_pat_table_entry {
 /**
  * xe_pat_init_early - SW initialization, setting up data based on device
  * @xe: xe device
+ *
+ * Return: 0 on success or a negative error code on failure.
  */
-void xe_pat_init_early(struct xe_device *xe);
+int xe_pat_init_early(struct xe_device *xe);
 
 /**
  * xe_pat_init - Program HW PAT table
-- 
2.53.0



