Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438989;
	b=zgDURggo0YtErpai/GbNFiW4TTSkcLgxSIlcx4jCKDBr/EpPSHIB8LL5veH+H14mOspN
	 jMwA0c5XBQJmwMpsFLEFLbqjItFRsoo3Wk21yMtqJPsAv1w9K1dmAMWE1SA9MM7jB4G9c
	 Dt9aCGzLnoqImJPWAgE4YjeslLbWLHAvJDwvt+DfAJh3LEQzjToZOGjEhGANomqk9+wBV
	 EZSIjKroKe9BNptGoLHmOdOF9dFxAzVht7nxkoritqslJh06WqWPrCK9qj/kABbhPu5rl
	 z1cW0veECQxLftph6zfupa2Lq1FGuV+oR7ei+YzliX6KAbXaVltjE8FCgmg/RSIMIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kxGm6/D1N2jmuAT6ze0NW13xmgaIkjq9iHJtCXfJwZ4=;
	b=pyjAQoLzg1JLXseqmgUMsvgSpnvzJPK1/tEJ4ei23J7c5IhBzh0V4RlzF+smKiywA+WL
	 /0NhwU5ev0fpQsQkqExp1Yk10s9Yln4NEtvmdl0f/6jiK2nIlETm12S06uFSCpOjyR9qK
	 +KmVTI+n32pD4B9bQq/BxP5urg5H6q3zk+VBNmxxWNe1QxKn03j2XcL0Qc6kYjdWDh5Ny
	 jq8SUEJhpzzWtIYNMDiVhtogRUZqQ46qWObe0Sn/Q4dOkExMPe2YtdrWw04eLCE7ZzIl7
	 K5cU4EHTkjX8f6f/3uX5xj0dUNUDfL9ZuOQehGNO4VFAk3myMebQII3jJn8gzyl6xcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uix9ASBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AC1606A31D;
	Wed, 16 Dec 2026 16:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uix9ASBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6921F00936;
	Wed, 16 Dec 2026 16:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438989;
	bh=kxGm6/D1N2jmuAT6ze0NW13xmgaIkjq9iHJtCXfJwZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uix9ASBH/zOS2DxGBGf/7ILm6ba3nEdz1nblihkJfLLTny8GLpUlV3zgisGr6vrS4
	 SrjMTXPEEQKDYxycfMbOPEqjv1vOsVPaqP8nPSaiOtRH3+BsGdbmcdGCHqmb4Fuaif
	 uiGijezIZ0yzbJidM2uBB92KqjXXPYPw7tiuwWgU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 6.18 538/986] drm/amd: Apply the suspend state guard to dGPUs
Date: Wed, 16 Dec 2026 15:46:37 +0100
Message-ID: <20261216145341.852833349@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

commit e6d737e50a164183cfe899674eded9cd7cc28baf upstream.

Commit 2aabd44aa8a3 ("drm/amd: Forbid suspending into non-default
suspend states") refuses to suspend into a different state than the
previous one, so that a failed 'deep' suspend isn't followed by an
's2idle' fallback.  The check lives in the branch taken when neither
in_s0ix nor in_s3 is set.

amdgpu_acpi_is_s3_active() is always true for a dGPU, so in_s3 is
always set and the guard is never evaluated.  A dGPU whose S3 attempt
is aborted (e.g. "Wakeup pending. Abort CPU freeze" after the noirq
ASIC reset) is then allowed to suspend to s2idle, and fails to resume
with an unresponsive SMU and a failed GPU reset.

Evaluate the guard before in_s0ix/in_s3 are decided so it applies to
all devices, and so that a rejected suspend doesn't leave a stale flag
behind.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6202
Fixes: 2aabd44aa8a3 ("drm/amd: Forbid suspending into non-default suspend states")
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Link: https://patch.msgid.link/20261202233927.947719-1-mario.limonciello@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a43754c9f2c4dcf0a1168d517d67d36b4f78818f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2616,22 +2616,26 @@ static int amdgpu_pmops_suspend(struct d
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+#if IS_ENABLED(CONFIG_SUSPEND)
+	/*
+	 * Don't allow going deep first time followed by s2idle the next time.
+	 * This needs to be checked before in_s0ix/in_s3 are decided, as
+	 * amdgpu_acpi_is_s3_active() is always true for a dGPU.
+	 */
+	if (adev->last_suspend_state != PM_SUSPEND_ON &&
+	    adev->last_suspend_state != pm_suspend_target_state) {
+		drm_err_once(drm_dev, "Unsupported suspend state %d\n",
+			     pm_suspend_target_state);
+		return -EINVAL;
+	}
+#endif
+
 	if (amdgpu_acpi_is_s0ix_active(adev))
 		adev->in_s0ix = true;
 	else if (amdgpu_acpi_is_s3_active(adev))
 		adev->in_s3 = true;
-	if (!adev->in_s0ix && !adev->in_s3) {
-#if IS_ENABLED(CONFIG_SUSPEND)
-		/* don't allow going deep first time followed by s2idle the next time */
-		if (adev->last_suspend_state != PM_SUSPEND_ON &&
-		    adev->last_suspend_state != pm_suspend_target_state) {
-			drm_err_once(drm_dev, "Unsupported suspend state %d\n",
-				     pm_suspend_target_state);
-			return -EINVAL;
-		}
-#endif
+	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
-	}
 
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/* cache the state last used for suspend */


