Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432950;
	b=lMVp3oL6X3DZsTbpK1A+vQq49k2ijC7pujr/68dgWYXRXZwu1dHfxKOVJwKtnb1OIOsw
	 iQRNA4JmbEadDLM+5DhxFsV7vSfjaTFEgUq95Tj4n/bTgUybj4VQiPNecqKKqgaG5QgV8
	 VplIKoXXRd1bnm1yDP5n7bH0ojGnGE//+t0tA41ee1+h2Zh1do+k4jIBsEvxP7M03Z101
	 W0Fd7EXa9B03p7ohH3hBJbz5t62pOc44cFoZH7GwEcxO3HT6gMOq3ZELn0fkLx5VpALNC
	 /kf45mnsEhnnIj1JctdOlVIjFfX0Vh2VQ1BNEmOOsPgNJrZBHmnCLzHcHLCE3/8C5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p4ZXypdDmP1GtPR4ZuKpC2LB1xHp61UMW8XTDZ16zJA=;
	b=VRyVpp3/pSK/rklDZnhAW9RNApcqveFPJAMSayRWYoE9HopoBb8N7qG4zwGDBfhyPStb
	 pXK4NLV/6VYa/Wl7hiAz8d/gDnyN23PUDF8+ws8FFIbFXp7uAuOXI2D+ec9wFdKM61bxY
	 CHw7taBupE0z9Hd/fFOWoKx2cp2/NSWRhVNaqPI7/TrnPWpI7UEUuzNfZcPLqklCXyqci
	 umIeLAJE1l1Jjrjm0iVE89wOQ56CBAQeUtwWZKJtEviufnms0xoIrbQfVc98EAxVYwKM1
	 ECDJ1wBm1pDmx8lj1kL9wUfZZM0JU0kNILSfEJTDBit0tgPr+jqLyH3sLoDatzYy2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ObzJF/iH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AF7606A31D;
	Wed, 16 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObzJF/iH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6661F00936;
	Wed, 16 Dec 2026 14:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432949;
	bh=p4ZXypdDmP1GtPR4ZuKpC2LB1xHp61UMW8XTDZ16zJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ObzJF/iH4/TU3PIRdlU8Vwa0n+YB9NoDqBWX4rnygksAh68L9urmQx5HW+5BGgV0/
	 0AaISRk7II27QdqdhmTr+G1PeYIkMUpkNQCrV7myoBp/dc3c43XEPRzdzSRREHQpwJ
	 pjiQ3qM3m7H8Y56RAu0zZcSOHy1foE5OzlcxRKWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Suresh Guttula <suresh.guttula@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0006/1124] drm/amdgpu: bypass IMU ucode loading for GC 11 APU
Date: Wed, 16 Dec 2026 15:35:47 +0100
Message-ID: <20261216145342.875649791@linuxfoundation.org>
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

commit b99cc7665fc83c0418a5f0d4af59ea120de84e38 upstream.

For GC 11,IMU ucode is part of IFWI and ASP would load it by default.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org> # gfx1170, gfx1103
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 68107f081efeac9eaeaade028e55a5facef1c5b3)
(cherry picked from commit b99cc7665fc83c0418a5f0d4af59ea120de84e38)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
[ sashal: add the upstream commit tag ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
index 09dc01a425d13..e2b3f46bbc645 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v11_0.c
@@ -52,16 +52,25 @@ static int imu_v11_0_init_microcode(struct amdgpu_device *adev)
 	int err;
 	const struct imu_firmware_header_v1_0 *imu_hdr;
 	struct amdgpu_firmware_info *info = NULL;
+	bool imu_in_ifwi;
+	enum amdgpu_ucode_required required;
 
 	DRM_DEBUG("\n");
 
+	/* On GFX 11 APUs, ASP loads the IFWI IMU ucode by default. */
+	imu_in_ifwi = adev->firmware.load_type == AMDGPU_FW_LOAD_PSP &&
+		      (adev->flags & AMD_IS_APU);
+	required = imu_in_ifwi ? AMDGPU_UCODE_OPTIONAL : AMDGPU_UCODE_REQUIRED;
+
 	amdgpu_ucode_ip_version_decode(adev, GC_HWIP, ucode_prefix, sizeof(ucode_prefix));
 	if (amdgpu_is_kicker_fw(adev))
-		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, AMDGPU_UCODE_REQUIRED,
+		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu_kicker.bin", ucode_prefix);
 	else
-		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, AMDGPU_UCODE_REQUIRED,
+		err = amdgpu_ucode_request(adev, &adev->gfx.imu_fw, required,
 					   "amdgpu/%s_imu.bin", ucode_prefix);
+	if (err == -ENODEV && imu_in_ifwi)
+		return 0;
 	if (err)
 		goto out;
 
-- 
2.53.0



