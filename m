Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436521;
	b=ZrMvK95AKY+F4I1W0Y2UKbPHqpYfww1cSwhO1v1YHRJkc8wpjAXwU9KRxBmvDcobAN56
	 xrpA14IGgTaOAyRNogp2RvLwQX6WbfEvztPqOemjlRGgEVJL84YFBqi2sQ2Y+r+Nro3cN
	 28inzGiHYXurgOZzUeilcWVgq980fiz8z65Yl/YkUM3kuZnL49EzeB+0UklLZqzuypqNp
	 XsxCyG6/7xmsDjwLdGD/aQxTRQRNuCkF2E1a6OcsMQdiU+ANSI9FQ79oQyHJPn7OzlG/B
	 sw9SHCG5WPwzoBdDUj6IN11g0F9JkyTeIk5XRqseaUz43eE8L2+jN2H9khyxa71IrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KwyoJRJKW0irF9U4Y1yVw4XbsdqDJ4I9v1fyK+dq8e8=;
	b=nqTrYokLnWpmNsxadm949PvBogkkiS/hGAatJU1skoQNhVOJwcWyXI5BL7tA4K/rPCMF
	 XfNXNe2B0QpOmNVj9ZDet6XPdGQHWNcZZvzouD+9HjhAG3GpF/5PJ+8fgl0ncJAR6KmWQ
	 v6CIpOGjFt/LRJJO1MSIGGJ4b2xUq+Mv5QlmJWTaj5KQ99QnRt6EPSIW8B/2JvYDjq1HT
	 r/fixwE1eGTahqC444YQ2R/uxRttAMMDeY2qkZDbhKlrToYPBLhNCZmgixFYZn1uAji5l
	 J5X2kpvsDmS59eQOkXTM3nh88EjtHUYSyL/vRRgGn1Kgaw6V1zImqu5PspRDZjKGcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="g8leT/cJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142CF606A333;
	Wed, 16 Dec 2026 15:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8leT/cJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0241F00936;
	Wed, 16 Dec 2026 15:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436520;
	bh=KwyoJRJKW0irF9U4Y1yVw4XbsdqDJ4I9v1fyK+dq8e8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8leT/cJjIoUYzVx2GpWN5JSckHGn3cOG32zmmYFYmY4YQ4BahbYkLfD0GZA3DtoM
	 QA2sYSSU39T856Y1+inzqHEiN0ovbfZDysjNfi9LWUgk9rVRqFZboLXTb3IddqPslq
	 nkiHKrlVoxW3E4cJV+5GD3l+v5xfB7deJCrnGQ4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Caden Chien <chih-wei.chien@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1085/1124] drm/amdgpu/vpe: align with reg read permission
Date: Wed, 16 Dec 2026 15:53:46 +0100
Message-ID: <20261216145409.997996658@linuxfoundation.org>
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

From: Caden Chien <chih-wei.chien@amd.com>

[ Upstream commit d305cb6d999161fd0f8058a48a7b727f9d8b5a58 ]

As register VPEC_F32_CNTL could be unreadable, we hardcode the default
value instead of reading it.

Signed-off-by: Caden Chien <chih-wei.chien@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 456b0ec278ff81333cbc5e7b207573df21843b01)
Cc: stable@vger.kernel.org
[ sashal: Omitted the VPE 3.0 changes because the driver is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c |    3 ++-
 drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c |    4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c
@@ -36,6 +36,7 @@ MODULE_FIRMWARE("amdgpu/vpe_2_0_0_p.bin"
 MODULE_FIRMWARE("amdgpu/vpe_2_2_0.bin");
 
 #define VPE_THREAD1_UCODE_OFFSET	0x8000
+#define regVPEC_F32_CNTL_DEFAULT	0x08084001
 
 static uint32_t vpe_v2_0_get_reg_offset(struct amdgpu_vpe *vpe, uint32_t inst, uint32_t offset)
 {
@@ -82,7 +83,7 @@ static int vpe_v2_0_load_microcode(struc
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP) {
 
 		f32_offset = vpe_get_reg_offset(vpe, 0, regVPEC_F32_CNTL);
-		f32_cntl = RREG32(f32_offset);
+		f32_cntl = regVPEC_F32_CNTL_DEFAULT;
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, HALT, 0);
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, TH1_RESET, 0);
 
--- a/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c
@@ -61,6 +61,8 @@ MODULE_FIRMWARE("amdgpu/vpe_6_1_3.bin");
 #define regVPEC_PUB_DUMMY2_6_1_1                                                0x004c
 #define regVPEC_PUB_DUMMY2_6_1_1_BASE_IDX                                       0
 
+#define regVPEC_F32_CNTL_DEFAULT                                                0x08084001
+
 static uint32_t vpe_v6_1_get_reg_offset(struct amdgpu_vpe *vpe, uint32_t inst, uint32_t offset)
 {
 	uint32_t base;
@@ -159,7 +161,7 @@ static int vpe_v6_1_load_microcode(struc
 		uint32_t f32_offset, f32_cntl;
 
 		f32_offset = vpe_get_reg_offset(vpe, 0, regVPEC_F32_CNTL);
-		f32_cntl = RREG32(f32_offset);
+		f32_cntl = regVPEC_F32_CNTL_DEFAULT;
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, HALT, 0);
 		f32_cntl = REG_SET_FIELD(f32_cntl, VPEC_F32_CNTL, TH1_RESET, 0);
 


