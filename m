Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913189;
	b=aIoBl79Gmd3FfUrDWcKhC0fJGG1bvF2wZjt6o/fi0JlDM1x3QTEdWNotgIURytD5hZSn
	 4MLiOW3D+g74eWaa4/VqlhSqtmMbos1RUzeeBS7+C2NC23phS9J/bTrFO/b9NVfoHJarL
	 zyBo5gUJCJ50VdOEYuejasF4QhxVEEIf/eTKCMvko7lwwZOYQ2qu4DKJkXnu55WY8DbE0
	 GrDy88FUpKo2tIXSPOJXhldcMpf7OSK0qdpiGCGda38Qmar4v+lPtj2gHYJL3moFj5tH2
	 im9sKQQ2imtel9rGRCkwxxh01VcRGuwr2JiqWUj09pMZpMxbh6fGyQ9dgF57DZPbctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cioPkniB4rvCx2Rqz8HHesRv+Qvd62iWq9tfmBGcxZg=;
	b=EwdUigmILB7D1QKmR6J9OMoksf/mLWeT0gqRwcnGSteDaRB450gAPUPMvQK9cbK8spbo
	 P5G09idpkMpwl41a8aVeb0y9d5fsJIZ06NdvEPl4K4PHvp29xjFhFit6WXObEOFK7xSdy
	 DimJGfocBw3/cvTFiwIBoBuE8XXMp5CjSO9g+QQKWJw5KssaBSS4UncBxCt3VPKF87IhF
	 e+58DTaYuEfvkl2+JcPWQh5BF/vKFzFKTV2xhmO2vZKcwIDQ1awscjzDYCgelZzrCxa6G
	 wfAIemFEr8MqwlE4+AT35uHilqGdUQfQohGyOq7yrAp4USwrBg9OR3/p9lmkMCUPXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIyC2h6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8482E606A31D;
	Thu, 10 Dec 2026 14:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIyC2h6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1AC1F00936;
	Thu, 10 Dec 2026 14:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913189;
	bh=cioPkniB4rvCx2Rqz8HHesRv+Qvd62iWq9tfmBGcxZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIyC2h6wF6WuN8u9jLQpkBrtCpyizxvBY0Ps8VOF5rkoReEA5P8OGx5A7W6Z9U7M8
	 FpMGKsXPv67ju/v2cn+P3HHzxEOFPOkQ6g6dMlK1+IuDkLBpU45wNtdI8LqYFYF4ir
	 yqJdxYb9cq62+e2xUPNQqyCrSnlW77oBxBsPtLkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 424/588] drm/amdgpu: release the IMU firmware with the other GFX microcode
Date: Thu, 10 Dec 2026 14:38:16 +0100
Message-ID: <20261210134042.729096660@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 85bea8c788852be6fd262381006dabd90946bda4 ]

The IMU firmware of GFX11 and GFX12 is only released when loading the
microcode fails. Every unload or unbind of such a device leaks it. On
navi31, binding and unbinding the device leaves:

  unreferenced object 0xffff88810dd6cd80 (size 32):
    comm "modprobe", pid 2891, jiffies 4294943088
    backtrace:
      _request_firmware+0x207/0xad0
      request_firmware+0x3b/0x60
      amdgpu_ucode_request+0x150/0x330 [amdgpu]
      amdgpu_device_init+0x2d70/0xa650 [amdgpu]
      amdgpu_driver_load_kms+0x1e/0x140 [amdgpu]

a struct firmware of 132352 bytes, the size of gc_11_0_0_imu.bin.
Release it in the free_microcode() functions; with that it's gone.

Fixes: 289bcffb9d76 ("drm/amdgpu: support imu for gfx11")
Fixes: 32d163768989 ("drm/amd/amdgpu: imu fw loading support")
Fixes: a0f8297068cf ("drm/amdgpu: add imu support for gc 12_1")
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ae8aff53de906d98982e3dc3c691a72eb81c844b)
Cc: stable@vger.kernel.org
[ sashal: Dropped the gfx_v12_1.c hunk because that file doesn't exist in this tree; only the gfx_v11_0.c and gfx_v12_0.c one-line releases were applied. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 5ade48c8d43f8..0ab33f5158677 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -669,6 +669,7 @@ static void gfx_v11_0_free_microcode(struct amdgpu_device *adev)
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 69c9af88704cd..ef9c24a7b0ff2 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -557,6 +557,7 @@ static void gfx_v12_0_free_microcode(struct amdgpu_device *adev)
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
-- 
2.53.0



