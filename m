Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380706;
	b=rrpm+3yrYcop5Zz1rSG9COA1IXy7VIqzrN8v/4wwCoWP2xhdIbMRql0Jac8orM9DJgDQ
	 n2iIdfHZ9zc1V8Ezq0F/7NZV29esyAS/T8owgDQ1ze1E7J3CNY35i2Wj8CEkbd+jCkUOH
	 v+hLr6gU/l6eGGEEQewypl+DpDNvzu72PFGREgXYbtMLNpnAL6KRy0mv2Ud9W+ToN2Nmo
	 O5Ug+2M84IN/zSu+pf/odI3KQ8W+rtfhw7A6c11Y04Gawu5nARJ5Qt9+B+vBVQTESOuaB
	 9Xt21dstUePuJyWzwRFsDNJWE/ggTXr5i4ro6DXh091RJudKKtwZ6d1dTCqXCF2pLRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNfDQBi6ZJxiXMCCz8mXSOTHU1CQ00+Zv4k2DAYq59g=;
	b=silO3dsBartNpxbYDo/vS7ZmZ2GJ47tHCJfrF+orRI9nXkmi0Pq5mcMhhyHNsQasDq+c
	 mRtS+n/9pV8+MCM9uHPU+tH/SZW26MhZboAyzLYmz5qI7VejvxTJtH3pEdDOY/9zoMfV5
	 E05cUITOXEWIfYLfsx0biWBXQjSmL8IpM8q+ePECoD+w87V1HBrheXk6zTXVkBMKCbuu+
	 HYjhZFV8QDKmMTBa8SxXtu9dXxtI/u2Z6tT5QmTZPYPEfEqJULmbyFcBWZAn2vDIPhQiM
	 1pQIjnOORQsiNOJzLApaLtBLKaD3fOX9iR/9uukp+QdTX+1pqxOOMFOed1Hv31/dNUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CX1zeg0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB441606A322;
	Fri,  4 Dec 2026 10:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CX1zeg0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641DC1F000C2;
	Fri,  4 Dec 2026 10:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380705;
	bh=QNfDQBi6ZJxiXMCCz8mXSOTHU1CQ00+Zv4k2DAYq59g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CX1zeg0cYnXQtgKSBUqDrvSt/xdiI/AqUyIqb0zapfPFUgKd2u2Q7gpbGvY2siIy4
	 9Sp2ptvAeHjjjFta99YjQLwd+5Bo42A/Py0bJFvB5LWu/smo2/1i8f3Ky9harNd+me
	 JxwOxeaf0rubsiCgSYoC/nJwgY1kbrAOp2ENq6lo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 7.3 388/742] drm/amdgpu: release the IMU firmware with the other GFX microcode
Date: Fri,  4 Dec 2026 19:04:12 +0900
Message-ID: <20261204100645.394888449@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 85bea8c788852be6fd262381006dabd90946bda4 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |    1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c |    1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |    1 +
 3 files changed, 3 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -687,6 +687,7 @@ static void gfx_v11_0_free_microcode(str
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -559,6 +559,7 @@ static void gfx_v12_0_free_microcode(str
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -494,6 +494,7 @@ static void gfx_v12_1_free_microcode(str
 {
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }


