Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435198;
	b=Y9ChuGxRqynMypLC6xnWTQsuXcFBTVUJd+wy+OulXRtW//52mR6/pD0et/hRuNN06eP+
	 GF5iyx/DliYfZpbhWkeZYzLZVDZFf9cYSGh3RVMKdyZ+7ItCrC0SHqYfb2srMzaxQ1t83
	 uCN7zC8Pa46ZCAezvFlR+H0lKXo1nY2ZJFb9kyIJ3I9nBAGEPyl+5G6vLFUrj6aRZHVp0
	 7Dc7wzyYUWRg/Luan7hzq7iwN2Z/FqAJXkXEYxIQM6/+KaN25oVwDpW6MyR+jjmwPrw2i
	 7jDOPSYmq8j/9iYZpApMKrYSMOPmVJXrPxMLIrBGw/Txwsr7EqxBFzY419ZWXG1cyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYreH6BiPhUK9QTlmjSFjFR48wGL/EkI3gR54J7WW/Y=;
	b=R3pW6620mUhypPXW9sa+Vpnzt3TCYAdKVZazAo/2Od4HPB3myu3p/wD9GL5wcv3S1gNr
	 dFGqR6Gzn7aEV3B4nRZ0f68lA89HOKdg9FjvGl2N1WPvrH12OcE+b2HzsIIyQ15m0X65h
	 rA3Pqr3lL88wO954hUWzM0Bb1b0Xa0q7/p+fx7ZxYngZC5TnXq1FTXs7DX1pjGVJnel1R
	 5lmHLUTU8UfQqolvKG9+4cuZEWPBzCE/Tsq1PSTwmBu8wtVKmwrL4tb5MBBWX4BYWNLrt
	 XncXmPtNChiIdERrfq+1zFAPcdD5pakHkhby7uFQildqTy7ez5Ea71cbR4J2XCCILeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vyn1rpbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720C2606A321;
	Wed, 16 Dec 2026 15:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vyn1rpbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81821F00936;
	Wed, 16 Dec 2026 15:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435198;
	bh=nYreH6BiPhUK9QTlmjSFjFR48wGL/EkI3gR54J7WW/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vyn1rpbs+x/h6Mu7rM7EvWorncp1rn4NtJ9jkTTq4vRJ7x2H/b2bKSHJcq4KCVMEx
	 XsvqCZniIHyU6nwaA2y2azkPJvJI5w81PkUjVu0c/9rCveY2ajQfdHkHS52KAu2p7J
	 53K+f5Gc/BQmZX/3l5piglrzEkKCkdnvIbIp/ubw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 7.3 0612/1124] drm/amd: Apply the suspend state guard to dGPUs
Date: Wed, 16 Dec 2026 15:45:53 +0100
Message-ID: <20261216145357.940300661@linuxfoundation.org>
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
@@ -2633,22 +2633,26 @@ static int amdgpu_pmops_suspend(struct d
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


