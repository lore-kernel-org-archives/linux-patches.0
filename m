Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917922;
	b=jDblCCNTsqEwV9eove5mCUGLvSjmangaHT2kbN+ywoZNd/ACI7W9Uok64vEs8fbPEXdz
	 KX4jPHboI+ISPfHLS1kAGy1Ud4wrjrSyxMsBIPSWlzYy1vJ6GzWrYPXLJA1X9bezdScUi
	 EVtQWXcX2UYhA/RaDTiW3kGf5O6ygSeq6t70kpm0mXAFkT+Wqkw0365gJWCaYaNwQy0ey
	 fthiK3FX7QH83yOBArRQuI3AGkf3mbuYClI7dQaHKVdNQYbMAEt6Ddu1swwwLvpMYh5jz
	 OgAM9VcS5MVhOozt2lcJbHfNbpe2LqhErePou6ZWEaYBMnKODgQmYgjuGutzAdkBltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=px/cTb7usnS1Rfd7hl/iEKqgnrOiJ1y9MEuru1/i9LE=;
	b=p/qgNhrTcyJ4ijbVzPRBpe2OqoS9vyUapfAJyFmokVkLW/6KYYuDuykqdNsqmanfb9AF
	 ePXaC5Ppcb8kUU+k9+88UdBjKNZ6aOTF6b+9NKoGETCj83t/RQzMkTf3+cm7bHLItGqHu
	 t8iLRqfKuXgkvWTnhJXPhOHQ6KWH56ne7syALZojiFR6x8QHAYlre3sOsNMkkP8t8AsJV
	 K6eMbmpeVo5T9sUq/2UBOmMqmuklwohnAEPnTKlMHO06lZESTxQiZPBFOCfyl+ZPLbMbR
	 K68rYQn6MUygfqD18POss3JQLENL7HUYRDipjpxTgzgQv7ENc56XpaD+Y1iRG6Gz3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="J/ncFMTY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2691F606A31A;
	Thu, 10 Dec 2026 15:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J/ncFMTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795F21F0092B;
	Thu, 10 Dec 2026 15:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917922;
	bh=px/cTb7usnS1Rfd7hl/iEKqgnrOiJ1y9MEuru1/i9LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J/ncFMTYRX5qh9fiOJoaQwzs7P9zRc/64azoonb4QL5n1anX9t39aRXyv+E31r/zD
	 RCd/xKqZrj1WgyHImo3nEVmBgdDvB4YOnxJoLQd225rCh+zVU8ytm2Qm31BgaB1LP8
	 nko+O7NgwJl3PMISkSHM4PPxlRibuDijnYtZJ+nY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 352/443] drm/amdgpu: release the IMU firmware with the other GFX microcode
Date: Thu, 10 Dec 2026 14:39:15 +0100
Message-ID: <20261210134029.452290746@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Changed the GFX11 loader to use amdgpu_ucode_release() on validation failure so it clears imu_fw. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 1 +
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index b60f3b8a3ae5e..d19ba31f31552 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -447,6 +447,7 @@ static void gfx_v11_0_free_microcode(struct amdgpu_device *adev)
 	adev->gfx.rlc_fw = NULL;
 	release_firmware(adev->gfx.mec_fw);
 	adev->gfx.mec_fw = NULL;
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
index 3c21128fa1d82..5be3231c1b4f5 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
@@ -77,7 +77,7 @@ static int imu_v11_0_init_microcode(struct amdgpu_device *adev)
 		dev_err(adev->dev,
 			"gfx11: Failed to load firmware \"%s\"\n",
 			fw_name);
-		release_firmware(adev->gfx.imu_fw);
+		amdgpu_ucode_release(&adev->gfx.imu_fw);
 	}
 
 	return err;
-- 
2.53.0



