Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436537;
	b=DhAr8MjoQzQjXH+2+/cIxL8iefY3AZhzVgGvoVQ9GxIw49R3i/yJuem264tdjPufs3Q+
	 V0I2EUTI1kmrn+io6V1i69OpobNvJUcQ63yaFf8dyEdQImUGDSQw1qPIqTKOYomeuNlDR
	 krpIYPCKS9vehJD8n6Q5AHUXM+gFAZdbfipPHtBMBjeZvWhWvo3LEC67iGa9vhOzO27NM
	 sINBr511pljKiBWkuPh8sr8o1DrW6JfKkAdVcBhTiBpEVhIGvI7Whnz1emnrS2NJRKrIb
	 Rcyty1997YFrt5pagAHw3nYgcYQoAHZ3aRnrPWLHx3UkbVc4nT9EGO8rmwo5kucGI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ilQV1MLSja0KBdGNCQO56miDRQDXd5G8NYkqfwWNkOY=;
	b=Dxi6r45OXRseYhaeK8lbXGYXum9ZdUE4OIysZZBLLJh3gCE2v21ekl6+F3eSrLkrRvkr
	 JH0+ZzKpBVe2B46VyuAZGlqrHmbV+QFiSpQZjuVADd7b0x92V20h4BfFXoBFcun+tfGjR
	 CI3zrLinC7H0d5KwbWg/tHUCTadCKRFp1tPV+NERtMdOFOkOGd1J1pVbTxkYYu96JFq4N
	 pdTK3e+kD7ZCyDGOCXfBHuwTKdqENRP/YfvWa6uYJw6OBK/t+uXbaxnlE3n/ylJ/VSNpt
	 0KNjdmBNhi3XUO9myAoNRPTmdrhXQTfwnbI8dPbHOU337hAfziRLuzxshyAbx/gtHpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6T4HHyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D02A606A31D;
	Wed, 16 Dec 2026 15:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6T4HHyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FD81F00936;
	Wed, 16 Dec 2026 15:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436537;
	bh=ilQV1MLSja0KBdGNCQO56miDRQDXd5G8NYkqfwWNkOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6T4HHyf3kXu05faQUBvkqlfPoJqQtFhl2Ss0Q6FNN1kTwztdmo3dZ5kqByRgzfsO
	 dBcQUpUxYX6mJ7Q3o/Q892kenw9EmouweZG84ycWu+0d+Tq/cIOHbEPVt7z8jyRXJd
	 gTMvUwxKQrN6PoRgYI2tcuRIqf9DctToBxWEvh/w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Sierra <alex.sierra@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1091/1124] drm/amdgpu: disable XNACK replay for all VMIDs on GC 12.1.0 A0
Date: Wed, 16 Dec 2026 15:53:52 +0100
Message-ID: <20261216145410.161727534@linuxfoundation.org>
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

From: Alex Sierra <alex.sierra@amd.com>

[ Upstream commit acef787228d7e8fd57cb6a2e8681e5be97b033b9 ]

XNACK is not supported on A0. Updating RETRY_DISABLE only for the VMID
in use gives unreliable control, so all VMIDs must be programmed
identically.

Set SH_MEM_CONFIG.RETRY_DISABLE = 1 on rev_id 0 for every VMID in both
constants init and compute VMID init, so XNACK replay is off from device
boot up.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |   20 ++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.h  |   22 ++++++++++++++++++++++
 2 files changed, 40 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1649,11 +1649,23 @@ static u32 gfx_v12_1_get_sa_active_bitma
 	return sa_mask & (~(gc_disabled_sa_mask | gc_user_disabled_sa_mask));
 }
 
+static u32 gfx_v12_1_get_sh_mem_config(struct amdgpu_device *adev)
+{
+	u32 sh_mem_config = DEFAULT_SH_MEM_CONFIG;
+
+	/* GC 12.1.0 A0 requires RETRY_DISABLE in SH_MEM_CONFIG. */
+	if (SOC_V1_0_DIE_REV_XCD(adev->rev_id) == 0)
+		sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
+
+	return sh_mem_config;
+}
+
 static void gfx_v12_1_xcc_init_compute_vmid(struct amdgpu_device *adev,
 					    int xcc_id)
 {
 	int i;
 	uint32_t sh_mem_bases;
+	uint32_t sh_mem_config;
 	uint32_t data;
 
 	/*
@@ -1665,12 +1677,13 @@ static void gfx_v12_1_xcc_init_compute_v
 				     (adev->gmc.private_aperture_start >> 58));
 	sh_mem_bases = REG_SET_FIELD(sh_mem_bases, SH_MEM_BASES, SHARED_BASE,
 				     (adev->gmc.shared_aperture_start >> 48));
+	sh_mem_config = gfx_v12_1_get_sh_mem_config(adev);
 
 	mutex_lock(&adev->srbm_mutex);
 	for (i = adev->vm_manager.first_kfd_vmid; i < AMDGPU_NUM_VMID; i++) {
 		soc_v1_0_grbm_select(adev, 0, 0, 0, i, GET_INST(GC, xcc_id));
 		/* CP and shaders */
-		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_CONFIG, DEFAULT_SH_MEM_CONFIG);
+		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_CONFIG, sh_mem_config);
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_BASES, sh_mem_bases);
 
 		/* Enable trap for each kfd vmid. */
@@ -1713,8 +1726,11 @@ static void gfx_v12_1_xcc_constants_init
 					 int xcc_id)
 {
 	u32 tmp;
+	u32 sh_mem_config;
 	int i;
 
+	sh_mem_config = gfx_v12_1_get_sh_mem_config(adev);
+
 	/* XXX SH_MEM regs */
 	/* where to put LDS, scratch, GPUVM in FSA64 space */
 	mutex_lock(&adev->srbm_mutex);
@@ -1722,7 +1738,7 @@ static void gfx_v12_1_xcc_constants_init
 		soc_v1_0_grbm_select(adev, 0, 0, 0, i, GET_INST(GC, xcc_id));
 		/* CP and shaders */
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id),
-			     regSH_MEM_CONFIG, DEFAULT_SH_MEM_CONFIG);
+			     regSH_MEM_CONFIG, sh_mem_config);
 		if (i != 0) {
 			tmp = REG_SET_FIELD(0, SH_MEM_BASES, PRIVATE_BASE,
 				(adev->gmc.private_aperture_start >> 58));
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
@@ -25,6 +25,28 @@
 
 extern const struct amdgpu_ip_block_version soc_v1_0_common_ip_block;
 
+/*
+ * die_info[0].die_id from IP discovery encodes the silicon revision:
+ *   bit[15:12] Reserved
+ *   bit[11:8] MID revision
+ *   bit[7:4]  AID revision
+ *   bit[3:0]  XCD revision
+ * The value is copied into adev->rev_id[15:0] (rev_id[31:16] are 0) and mapped
+ * to adev->external_rev_id in soc_v1_0_set_rev_id().
+ */
+#define SOC_V1_0_DIE_REV_XCD__SHIFT 0
+#define SOC_V1_0_DIE_REV_XCD__MASK  0x00f
+#define SOC_V1_0_DIE_REV_AID__SHIFT 4
+#define SOC_V1_0_DIE_REV_AID__MASK  0x0f0
+#define SOC_V1_0_DIE_REV_MID__SHIFT 8
+#define SOC_V1_0_DIE_REV_MID__MASK  0xf00
+#define SOC_V1_0_DIE_REV(mid, aid, xcd)           \
+	(((mid) << SOC_V1_0_DIE_REV_MID__SHIFT) | \
+	 ((aid) << SOC_V1_0_DIE_REV_AID__SHIFT) | \
+	 ((xcd) << SOC_V1_0_DIE_REV_XCD__SHIFT))
+#define SOC_V1_0_DIE_REV_XCD(rev_id)          \
+	(((rev_id) & SOC_V1_0_DIE_REV_XCD__MASK) >> SOC_V1_0_DIE_REV_XCD__SHIFT)
+
 void soc_v1_0_grbm_select(struct amdgpu_device *adev,
 			  u32 me, u32 pipe,
 			  u32 queue, u32 vmid,


