Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868913;
	b=jkMbmb1LwhADEPWmC7yL1qkXf2lWRgVK4vQF+LAIgmSEad9UUzL7/UVgFs1hczv4VbIm
	 c6vtzMKGQ6gtgZvqjQpizz4szKXkIiM59lWgkV1V8uW0ZDsB640Yo88QDuKDaLeFI3nvV
	 +m/U6meIp3voZI3WzoseRPdokSA7LPkUmnmqjKznaqHfGm6TPOpvAbSqmmwO2DOvWb6sH
	 mY1PCaAedufFHcSLN1wGgw+UHPsAHFrbXW87HrOd7BVm3zxupgcQVvtcR+9PMf2cQHzWp
	 F3JQzu/tU4A+GX4xYyWwjwyvgBYwboQdxCcfx2RR4sUIP2Xpee4OZ18wnPVZPYOz1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Eei6nienfWgzsiHovTK4KJjaPN/9cigWcEO9jWcJqYY=;
	b=yoSflZ1N7dmvJYCHKKiFgaQBx4Gv0XCG9idWVDyQnd43iYXwGy75hsulqeYZIvmf6xTD
	 hNtegJaiMSEjjnyiditJZodVFLtJAMECDz58tPgFikVnWthFH47zoWL6sSRoVjXi4w5u6
	 AvfybiHsaURK8uyLBm+uXRBI21etll9EcmP9eHAJOu49rwAjOEZzFvReVeXnC93Gwjslg
	 mlLJMo1LrAgZDCeKL+McutXYdy7w6vl2tXy74Os23tPrAbuy2ZCO9St0C+GoWimOVuGXt
	 QS4G/G0aUaEOZM6C/CinVPQvg3FB9PzdgGqdP1lEYWMvrWgfR3igxnElxZ/AjVR8FJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="d4ZLGm/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930F8606A31A;
	Mon, 21 Dec 2026 16:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d4ZLGm/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E8F1F000D9;
	Mon, 21 Dec 2026 16:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868913;
	bh=Eei6nienfWgzsiHovTK4KJjaPN/9cigWcEO9jWcJqYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d4ZLGm/QB2o9AndhTof/y3sQ33MP0S6yfQ0clxGo5hZGwKmGcBXXNPiGeHOkLgLAo
	 75CM0npz1Ikxig4tibRpSSUzd105xBRD5Rj85i/zT2BrjH2+PeExZOmP+MATUPgAJ8
	 urLxRdluUY3CjJlO69Q1b89QDyYkK5Mok9gnhrGA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko-bot <sashiko-bot@kernel.org>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 188/359] drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini
Date: Mon, 21 Dec 2026 16:51:28 +0100
Message-ID: <20261221155110.442168229@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit a4ceaff47cc753d1cba5ec6be2d870e312fc8142 upstream.

Even if the hardware is not available we should clear the pointer when
the owning context is destroyed, otherwise nobody will be able to
use this feature again.

Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261029152000.22001-1-pierre-eric.pelloux-prayer@amd.com?part=5
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 352c67a3ef800509c437b9a4ecec704c005bbddf)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -425,15 +425,15 @@ void amdgpu_ctx_fini(struct kref *ref)
 		}
 	}
 
-	if (drm_dev_enter(adev_to_drm(adev), &idx)) {
-		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
-		if (adev->pm.stable_pstate_ctx == ctx) {
+	mutex_lock(&adev->pm.stable_pstate_ctx_lock);
+	if (adev->pm.stable_pstate_ctx == ctx) {
+		if (drm_dev_enter(adev_to_drm(adev), &idx)) {
 			__amdgpu_ctx_set_stable_pstate(ctx, ctx->stable_pstate);
-			adev->pm.stable_pstate_ctx = NULL;
+			drm_dev_exit(idx);
 		}
-		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
-		drm_dev_exit(idx);
+		adev->pm.stable_pstate_ctx = NULL;
 	}
+	mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
 
 	kfree(ctx);
 }


