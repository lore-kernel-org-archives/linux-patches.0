Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435193;
	b=ckwpdd+Vd2AredMjqOK0xQEF0Jdw8UfdSOPyM+S5owOv+tzomBNd8VtuE00T3F7ScW2H
	 wZUN6rvtKPsABKiSIFxeDMKnEUwBOYADMB188JmCW/OfI9j5YPopOR9aS9SNyG8VUDIis
	 pDh5F7V/I4JYcmsbUrTj5OJednruKROzEmC7lZ/x0SJyeGzYSJFPGt+Nqha7pYt5kWq4B
	 UXkPzJeDdC4qkL4qdUuP+JR6tugyihGITLYiSKDyPje7RwaBvNmr3BCG4IIkIiyamcjTu
	 k8h5ZK4nmdp9Gxq+TmYEQROf7gscXdO7QrLd8hEJNyOUQ3bQB0L9Mrd8hS5fsvdOuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOv0oID0e+ymxFXKzYiPUUavnr4ZBTOZhnuuQnzaS9c=;
	b=enGDSst5tIqMNbtUAJcYdd1Vdd1nZly0dOAu1cfTdxUBj66wBCcgxZax8KInZaxY1BYj
	 xrkUl091wz9gr98SRBGcwc/tLaCHBZmA6KZgfeQIvy/3pRN5WWRVIeqEkgaRshpzHhm5Z
	 BMAUIVq1IqETPtOZpO6+nQYrtI//ikk/kjpjZpeW5ES3FXBik7XTZnaSOhQyOYilVsl8N
	 PSuh9NmdnAUg1jigNSyNcB6GirlOy3cSO6SVlHTMbH2Cp0BDeUQ80vYpJtTrGYB9Ciz2X
	 HMsiIE6grFUMJhTLl8SFhc/gpSyrMqv/SpGNB2UjdA/jm4MrzSG+9GKCyltxpexL59Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ia21ubX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5283606A32C;
	Wed, 16 Dec 2026 15:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ia21ubX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF111F0156E;
	Wed, 16 Dec 2026 15:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435192;
	bh=vOv0oID0e+ymxFXKzYiPUUavnr4ZBTOZhnuuQnzaS9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ia21ubX/Wjh8R6LXpMdawfywNPaHM2YQ9cVHaOw4rWAIaygmJnU6JmPvYM2X2Ilxb
	 OtFjQm9S5sTLznarYB643O/hpaJyJimaefyUa/S+NX+qTKYUfPp+9s8UXxaSTrj75T
	 8La7LKDGcMeMJcj1nB+U+/tL0UST/D/KsAGB6OOQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lijo Lazar <lijo.lazar@amd.com>,
	Priya Hosur <Priya.Hosur@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0611/1124] drm/amd/pm: restore the forced performance level after a reset
Date: Wed, 16 Dec 2026 15:45:52 +0100
Message-ID: <20261216145357.916476369@linuxfoundation.org>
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

From: Priya Hosur <Priya.Hosur@amd.com>

commit def748a82ab48c6d1f0f6eae10a9e8b4b01bdbf1 upstream.

After a GPU reset PMFW is reinitialised and comes back on its default
curve, while smu_dpm.dpm_level still holds the level the user forced. On
an SMU 14.0.1 APU with the level set to high, gfxclk drops from 2.8GHz to
600MHz while sysfs still reports high. Writing the same level again does
not help, as amdgpu_dpm_force_performance_level() returns early when the
requested level matches the cached one.

smu_late_init() does not re-program the level either, as the
AMD_PP_TASK_COMPLETE_INIT path compares the cached level against itself.

amdgpu_dpm_reapply_umd_profile() replays the retained level after reset
and resume, but only for the PROFILE_* levels, and returns early for any
other level.

Restore every level through this common path and rename it to
amdgpu_dpm_reapply_performance_level(). The PROFILE_* levels keep their
UMD pstate handling, other levels only replay the level itself. auto is
skipped, as PMFW comes back in auto, as it does at probe. If replaying a
non-profile level fails, the failure is logged and the level the user
asked for is kept.

smu_reapply_power_state_dynamic() duplicates
smu_adjust_power_state_dynamic() with the display settings skipped and
the level forced, so call that instead.

v2: restore the forced level instead of reporting the default after the
    reset (Lijo).

v3: use the force_performance_level argument of
    smu_adjust_power_state_dynamic() instead of switching the cached level
    to auto first.

v4: restore the level through the common reapply path instead of
    smu_handle_task(), rename amdgpu_dpm_reapply_umd_profile() to
    amdgpu_dpm_reapply_performance_level(), replay non-profile levels
    directly and replace the body of smu_reapply_power_state_dynamic()
    (Lijo). Add the Fixes tag (Kevin).

Fixes: 580ad7cbd4b7 ("drm/amdgpu/swsmu: Only force workload setup on init")
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Suggested-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Priya Hosur <Priya.Hosur@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3c3e17be85567d74d3ad0ed0b225afd956c395e9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    4 +-
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |   21 ++++++++++++---
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h    |    2 -
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c  |   39 ++++-------------------------
 4 files changed, 26 insertions(+), 40 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2774,9 +2774,9 @@ static int amdgpu_device_ip_late_init(st
 	amdgpu_device_set_cg_state(adev, AMD_CG_STATE_GATE);
 	amdgpu_device_set_pg_state(adev, AMD_PG_STATE_GATE);
 
-	r = amdgpu_dpm_reapply_umd_profile(adev);
+	r = amdgpu_dpm_reapply_performance_level(adev);
 	if (r) {
-		dev_err(adev->dev, "Failed to restore UMD profile state: %d\n", r);
+		dev_err(adev->dev, "Failed to restore performance level: %d\n", r);
 		return r;
 	}
 
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -1086,14 +1086,16 @@ static void amdgpu_dpm_exit_umd_state(st
 }
 
 /**
- * amdgpu_dpm_reapply_umd_profile - Restore the active UMD profile
+ * amdgpu_dpm_reapply_performance_level - Restore the retained DPM level
  * @adev: amdgpu device
  *
  * Resume and reset retain the selected DPM level in software, but the
- * underlying GFX and PMFW state is lost. Reapply a retained UMD profile
- * after the common resume path has restored its default CG and PG state.
+ * underlying GFX and PMFW state is lost. Reapply the retained level after
+ * the common resume path has restored its default CG and PG state. UMD
+ * profile levels also restore their GFX state, other levels only replay
+ * the level itself.
  */
-int amdgpu_dpm_reapply_umd_profile(struct amdgpu_device *adev)
+int amdgpu_dpm_reapply_performance_level(struct amdgpu_device *adev)
 {
 	const struct amd_pm_funcs *pp_funcs = adev->powerplay.pp_funcs;
 	enum amd_dpm_forced_level level;
@@ -1123,7 +1125,18 @@ int amdgpu_dpm_reapply_umd_profile(struc
 	case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_MCLK:
 	case AMD_DPM_FORCED_LEVEL_PROFILE_PEAK:
 		break;
+	case AMD_DPM_FORCED_LEVEL_AUTO:
+		/* PMFW comes back in auto, as it does at probe. */
+		ret = 0;
+		goto unlock;
 	default:
+		/* No UMD pstate state to restore, only the level itself. */
+		ret = pp_funcs->reapply_performance_level(adev->powerplay.pp_handle,
+							     level);
+		if (ret)
+			dev_warn(adev->dev,
+				 "Failed to restore performance level %d: %d\n",
+				 level, ret);
 		ret = 0;
 		goto unlock;
 	}
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
@@ -482,7 +482,7 @@ void amdgpu_dpm_set_power_state(struct a
 enum amd_dpm_forced_level amdgpu_dpm_get_performance_level(struct amdgpu_device *adev);
 int amdgpu_dpm_force_performance_level(struct amdgpu_device *adev,
 				       enum amd_dpm_forced_level level);
-int amdgpu_dpm_reapply_umd_profile(struct amdgpu_device *adev);
+int amdgpu_dpm_reapply_performance_level(struct amdgpu_device *adev);
 int amdgpu_dpm_get_pp_num_states(struct amdgpu_device *adev,
 				 struct pp_states_info *states);
 int amdgpu_dpm_dispatch_task(struct amdgpu_device *adev,
--- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
@@ -2492,33 +2492,7 @@ static int
 smu_reapply_power_state_dynamic(struct smu_context *smu,
 				enum amd_dpm_forced_level level)
 {
-	struct smu_dpm_context *smu_dpm_ctx = &smu->smu_dpm;
-	int ret;
-
-	ret = smu_apply_clocks_adjust_rules(smu);
-	if (ret) {
-		dev_err(smu->adev->dev, "Failed to apply clocks adjust rules!");
-		return ret;
-	}
-
-	ret = smu_asic_set_performance_level(smu, level);
-	if (ret) {
-		if (ret == -EOPNOTSUPP)
-			dev_info(smu->adev->dev, "set performance level %d not supported",
-				 level);
-		else
-			dev_err(smu->adev->dev, "Failed to set performance level %d",
-				level);
-		return ret;
-	}
-
-	smu_dpm_ctx->dpm_level = level;
-
-	if (smu_dpm_ctx->dpm_level == AMD_DPM_FORCED_LEVEL_MANUAL ||
-	    smu_dpm_ctx->dpm_level == AMD_DPM_FORCED_LEVEL_PERF_DETERMINISM)
-		return 0;
-
-	return smu_bump_power_profile_mode(smu, NULL, 0);
+	return smu_adjust_power_state_dynamic(smu, level, true, true);
 }
 
 static int smu_handle_task(struct smu_context *smu,
@@ -2683,21 +2657,20 @@ smu_reapply_performance_level(void *hand
 	if (!smu->is_apu && !smu_dpm_ctx->dpm_context)
 		return -EINVAL;
 
+	if (smu_dpm_ctx->dpm_level != level)
+		return -EINVAL;
+
 	switch (level) {
 	case AMD_DPM_FORCED_LEVEL_PROFILE_STANDARD:
 	case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_SCLK:
 	case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_MCLK:
 	case AMD_DPM_FORCED_LEVEL_PROFILE_PEAK:
+		smu_enter_umd_pstate(smu);
 		break;
 	default:
-		return -EINVAL;
+		break;
 	}
 
-	if (smu_dpm_ctx->dpm_level != level)
-		return -EINVAL;
-
-	smu_enter_umd_pstate(smu);
-
 	return smu_reapply_power_state_dynamic(smu, level);
 }
 


