Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432953;
	b=PS26Qlgj070y+laGf4cODBOgtFncr1uN2pE6A9fr7v9jXYW22HMbVDJoGKzHzOoizttB
	 QuLSGPokG0GyOh1Q5KABtty2vR9uWtXM+qk+nhxBBzuIzfSRLjbOw3byImF2/fdbmI8wk
	 8YHjaZ8ic5SONdWdq7K71HDUBlJ868ejy6bCX3xe33KmiHU/4imKOXQkySdFQY1Zejm62
	 a0bGHAtqoz9M/Ygh49VN8wgVG6CvTB5pgqUMME98yjanQd0vKm48my2UfLZ5ImNykfLnG
	 JL/prjaps7h4GNGF/SJC3zUGjWQUA1d5sdZPg8rd0rB2rJl7ksQQp1KwrtwVY82HRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtDJxsiml8WLtLhlhoMEiZ7DD+scyLRb/b6QwK/jLUE=;
	b=aKscez3tWnZzhC8zfRcatceEVkNC4MsdLM3/RfDOnCdZDbc8Fp2dsX8UsquRBw23Mplv
	 6YmnBIxzjuq5nvVG9X55KtiA00bfVYQA8ASYxYLiCRB6CsUlCn0y9fcHkferbNNZ6uI4H
	 MEt1BXLms6f4bsTRXAsKKPb7PSUE/kcYSpqz0mRcZ1L9Ydyc0TK+wG9c/mRSiJKR+DA3D
	 fKFkHjQoTiEqlUpy/+Wft+IG6gO4qJlJrF2MXRe6YDAC7Ng5OOBlNziKWb+IqdrmcfylC
	 Nc1xG+Lbkf1qTgmQFGJBqXUrjyis1oenSv6fUPFuiAfKN4VTP+G2j6W+BR6AbiabJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hVYcosav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13789606A31D;
	Wed, 16 Dec 2026 14:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hVYcosav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FFFD1F00936;
	Wed, 16 Dec 2026 14:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432952;
	bh=YtDJxsiml8WLtLhlhoMEiZ7DD+scyLRb/b6QwK/jLUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hVYcosavaLRITnTBwg1r+mcGuOYGRIPLPaFxFUFN+RllxEQA1a+p/yuMWJoSAXT8n
	 /wTaiBMPysNVbG/5ahIILxXXp97OvayYwqOry1Rke+X6Lvo2XuanS5TV5Gtv+UIgoj
	 zt/clxUYdV9MLNV5hqzAzFErR/UqmoNesZm4rIcQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Suresh Guttula <suresh.guttula@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0007/1124] drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD
Date: Wed, 16 Dec 2026 15:35:48 +0100
Message-ID: <20261216145342.900982738@linuxfoundation.org>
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

From: Suresh Guttula <suresh.guttula@amd.com>

commit 267f25769532f475e56f9b63a914d66024119137 upstream.

For GC 11, Eventhough IMU ucode load from BIOS/IFWI, PSP exepct Load
command from GFX to load IMU ucode.

v2:
Updated fw_load_skip_check specific to GC11

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit db037de64e38d942fbad28529c15fd5628ed330c)
(cherry picked from commit 267f25769532f475e56f9b63a914d66024119137)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
[ sashal: add the upstream commit tag ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c | 10 ++++++++++
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c  | 14 +++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 42adc8e738d89..6a0bf6147480d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -3471,6 +3471,16 @@ static int psp_load_smu_fw(struct psp_context *psp)
 static bool fw_load_skip_check(struct psp_context *psp,
 			       struct amdgpu_firmware_info *ucode)
 {
+	struct amdgpu_device *adev = psp->adev;
+	/* Keep IMU firmware loading enabled for APUs with GC IP 11.0.0-11.7.1. */
+	if ((adev->flags & AMD_IS_APU) &&
+	    (amdgpu_ip_version(adev, GC_HWIP, 0) >= IP_VERSION(11, 0, 0)
+	    && amdgpu_ip_version(adev, GC_HWIP, 0) <= IP_VERSION(11, 7, 1))) {
+		if (!ucode->fw && (ucode->ucode_id == AMDGPU_UCODE_ID_IMU_I ||
+		    ucode->ucode_id == AMDGPU_UCODE_ID_IMU_D))
+			return false;
+	}
+
 	if (!ucode->fw || !ucode->ucode_size)
 		return true;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
index e2b3f46bbc645..11c31ef342f58 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
@@ -31,6 +31,8 @@
 #include "gc/gc_11_0_0_offset.h"
 #include "gc/gc_11_0_0_sh_mask.h"
 
+#define IMU_DATA_SIZE_BYTES	66304
+
 MODULE_FIRMWARE("amdgpu/gc_11_0_0_imu.bin");
 MODULE_FIRMWARE("amdgpu/gc_11_0_0_imu_kicker.bin");
 MODULE_FIRMWARE("amdgpu/gc_11_0_1_imu.bin");
@@ -69,8 +71,18 @@ static int imu_v11_0_init_microcode(struct amdgpu_device *adev)
 	else
 		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu.bin", ucode_prefix);
-	if (err == -ENODEV && imu_in_ifwi)
+	if (err == -ENODEV && imu_in_ifwi) {
+		info = &adev->firmware.ucode[AMDGPU_UCODE_ID_IMU_I];
+		info->ucode_id = AMDGPU_UCODE_ID_IMU_I;
+		info->fw = adev->gfx.imu_fw;
+		info->ucode_size = IMU_DATA_SIZE_BYTES;
+
+		info = &adev->firmware.ucode[AMDGPU_UCODE_ID_IMU_D];
+		info->ucode_id = AMDGPU_UCODE_ID_IMU_D;
+		info->fw = adev->gfx.imu_fw;
+		info->ucode_size = IMU_DATA_SIZE_BYTES;
 		return 0;
+	}
 	if (err)
 		goto out;
 
-- 
2.53.0



