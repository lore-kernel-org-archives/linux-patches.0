Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915146;
	b=dzqhukIaKQtAWnysefs4rUlRpHccxUuD2yCPMNz5kVaM0g/zfEl7HOVdCyFuSnmQNGVx
	 Jc6h9ZMGZGyKEkSlFEfUsSOJEz/GoegG2pqzoVczuGYD+ruSGVIGxuRRPGxRFMfQcTcYc
	 +eo1wW3nEMoSW8IRf57cguhGkdY246P9kqSSWGrEbtKK+LTDu5I+3G/wDr7eHijjwU3DX
	 61jb3ZIvK6jFRaRckhisA72QPy8pFE/y+fFDuq0h2cg6NbiD7rJ48Q759hkvwIaulch+T
	 CFat4oPCBGvScdtWsNJ14Ag195lr8spfW8ilhvyupBVs8bAKYhRYUu4PWSUAxEbVijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sgp6x/+DEJnHU0r70Rg6arQ3dep0N9vMrreJUhDlAms=;
	b=NaEM0TqB1Z87WIAjhTSaI9llX/6IlrMIR78UYSQtRA63SVh1e+oC2DbKhtLbu+2p4voa
	 P0ydgT1F9zEDTW0Kg5bjaqgKM+45PR6pru9nS7oTF9EjelaFOg8rlyCr3FRAl2mPF5OlS
	 SQX7AwCzI5DrvuvgBxX9MB35eGg/WNNo7IBxoTiJ/T4o1JKtqj8EOSjZ2PTj/FTaDCZ3F
	 sxAXvzzkDSJ2FEdJSPK//+RNBfYjgjdU02TLbSA2gFeUlduETElhFMZK2Xycknooc0hae
	 ldbpVT59d+ZUbzNMLsvy881GB7brjRGfJ+lS7SXnXHXiZRN0i5XzpccS5GAwVJkSGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jzfo2mAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE61B606A31A;
	Thu, 10 Dec 2026 15:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jzfo2mAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2AE1F00936;
	Thu, 10 Dec 2026 15:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915145;
	bh=sgp6x/+DEJnHU0r70Rg6arQ3dep0N9vMrreJUhDlAms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jzfo2mAqsQPFeaq5rqaZZy197NNi6HM+nZVXV8V5E3Akv5f1T4ER5mTHX7m7FjwDx
	 nmo81uG5fEkBkT/yLM/jeMAuXhVCQKXD7XqQO5iVdiSandR9pbWS0IECwta1bN/qCf
	 H+vXw+/z0iTqrlTvlnkJZVf6+9XhCgnEQuljXbFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 470/592] drm/amdgpu: release the IMU firmware with the other GFX microcode
Date: Thu, 10 Dec 2026 14:39:01 +0100
Message-ID: <20261210134044.178776614@linuxfoundation.org>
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
[ sashal: Omitted the GFX 12.1 hunk because the driver is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index d530dc183c76b..319ebfb4baed5 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -648,6 +648,7 @@ static void gfx_v11_0_free_microcode(struct amdgpu_device *adev)
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 5282c2de1ec83..476d9f31d11f9 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -544,6 +544,7 @@ static void gfx_v12_0_free_microcode(struct amdgpu_device *adev)
 	amdgpu_ucode_release(&adev->gfx.me_fw);
 	amdgpu_ucode_release(&adev->gfx.rlc_fw);
 	amdgpu_ucode_release(&adev->gfx.mec_fw);
+	amdgpu_ucode_release(&adev->gfx.imu_fw);
 
 	kfree(adev->gfx.rlc.register_list_format);
 }
-- 
2.53.0



