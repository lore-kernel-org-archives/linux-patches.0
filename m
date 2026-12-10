Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916485;
	b=d6jLZ87g9XjOd3L6/mC/H581O81cgdA+wiEQFUB4KxFISgRbOGpG3oc88x3kreb5wW9N
	 0zdtmK+Ayzv82DoZL9SH5cA3uPfhmJ8DquEznoqZTgDDOI2CGARx7ld0entISi+Ib4p24
	 QDqgSd4A+SlZijVw7oCb4Y1ptls569eNoTplc8wa2QLUlODFDt+mzeD5SfESMxqHgRz7X
	 j7Ml+MLm4d/Qf0qXQx4itMYBMn8+wAch+XxKyKIPA6BXBzPaEOIVOtUHuUR9dPsVqLBt2
	 nRiflDRiyqkzDaMzN58rjD9JGaxXCFqUsd5JpOLGbffpe3WzJa0p+TlvMBno9Whd7Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yw3+CearAcIP/tCJ+h3BRMzjBp9sCXE3iLKaJEtR+Zc=;
	b=UHtncyqpAhnfRuEMFY81NfPHcQlm5kDR/nJUX5E0xoc9fV931px4MlZfxmA6OPNFBrtH
	 9OCGbOB6RaIJjXE2vniT+DVguPGyPrta03NWabfkMuUbN38w9jrawmdHOE8j5lBnXy8Do
	 EseIX28EmNTxkuKywx/mgYRyQV0ch8Snsp26priEytOupsD1pSkZAHIPBYnGDwzXhe5ip
	 BO8RqLz1py/zI5bx9pmo9IPw2BTKqgx8+17vQj7FL+WlMujq8IZfq4Pkh1F2ZKj/0tUBH
	 Ha50Q27zJMAELI4E2zO6Mvw1c67pNODN50Hn59FXUAll6qwoWooD6KMR2MTVDQQgcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMrrfHeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4944D606A327;
	Thu, 10 Dec 2026 15:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMrrfHeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C421F00A04;
	Thu, 10 Dec 2026 15:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916485;
	bh=Yw3+CearAcIP/tCJ+h3BRMzjBp9sCXE3iLKaJEtR+Zc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KMrrfHeBYa6Cl6jKXF7Q0fD521v4M/bA/SGwO0CzXW4JSWwrLVLFoN31gz6kwyBnL
	 pJvM8vYl69CU90HR0XGRrrXWFgKFJHsfSAe74m6S1KSz1UED2dv6AxY70nDvyzxlsJ
	 D+P2ALSLhLtc9Q8qeTCXfXW9dhbY73+/dj0QsvRM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 390/502] drm/amdgpu: release the IMU firmware with the other GFX microcode
Date: Thu, 10 Dec 2026 14:38:58 +0100
Message-ID: <20261210134033.501724767@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Omitted the two GFX12 hunks because their drivers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index c3b92ba3f8213..5698a7c08cc63 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -444,6 +444,7 @@ static void gfx_v11_0_free_microcode(struct amdgpu_device *adev)
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
-- 
2.53.0



