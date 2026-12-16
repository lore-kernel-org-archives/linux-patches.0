Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440053;
	b=U/4SZVSOtloIs3GKPiARM9t/XDKuIFsejGGXjzalwmleOmw0fWsb1dnO63D2c5TJfCk3
	 4vhXly9T0/uFv0wSnVxDebqOSek0OYTaYqogseSrA501Y1UoSU6BwQd9Mb7NnEW8n9hfK
	 7dX8SXA316PyvUxKMW5pVC5mqVwhwJaxaSAtf2WGmICApViuJQl7AAkb+/KIlF+3PX5gA
	 RhNi2E0qShp1cfVSvtTaidMSgxNDvHM8gInSftuRDr7h1TCv+fCrGsG7YWdJ4ly2GkJWq
	 SFCbqliMGYLcdjcJXwaETyJ7z6WXLbuvRNiHQOuWFBj611CA9yWwi15KwlA+gHYVbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrH+3yORczWkjQOetJ3HSkQ9LrBbz3LnHUuT7aUp4es=;
	b=SSeX9J0dTNw4MQjY+ZDembzQLXcW6FLfAmo3Wk/vfcN5Pzt8v0koiOwtuXciMVi9oyPh
	 JEKGldPATlkZXnNQI3HD26PChgoQiZI8JvriEy5+XFDiKAZfMmESs7YNoYbk664jmO6ou
	 3pfFwVnPNv8Rt8BRgyWYVZ4ssrKNu0k3Xjgs023DhJHPnhjXF7I8O226KCzWYWc/88umL
	 GQu3B03+FbOlF8iD7OHECFgNZeMyhdLG8HS1lGmyopp10SSZV1qOgAkyMJ0IgyNJKzRzj
	 8g/OAFURLhlY6NN8M7S3g1wJslzeccCEf2+qERZ54Nvgf/VK9/5h4JwOdJ83pj453AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQRHCXgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A765D606A31D;
	Wed, 16 Dec 2026 16:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQRHCXgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F261F00936;
	Wed, 16 Dec 2026 16:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440053;
	bh=DrH+3yORczWkjQOetJ3HSkQ9LrBbz3LnHUuT7aUp4es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQRHCXgLHN6DxF0KYZ+o9vf9IMeqg8/TVC814w++z0H9q4K5qnn6bwG0OK0TubvF6
	 bHtsv6Q+LOtzi1dsNeMc50rZ9MDkfhpNRZRNuTztkNkbWsXLwq2KqX9nYW3tGPi1wQ
	 nr2BGlanS8qxT+NNP5TAeAJfTtKdgVcIQgQOMtRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	superm1@kernel.org,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 915/986] drm/amdgpu: add helper for determining removable devices (USB4, TB)
Date: Wed, 16 Dec 2026 15:52:54 +0100
Message-ID: <20261216145350.907085841@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Alex Deucher <alexander.deucher@amd.com>

[ Upstream commit 5ea445d4ac85931fc73a6f65a307a1de3cfd328b ]

Apparently some Intel TB ports don't set dev_is_removable() on attached
devices and thus the current check fails.  Add a helper to check both
dev_is_removable() and TB attached.

Cc: superm1@kernel.org
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6163
Fixes: d9b3a066dfcd ("drm/amd: Exclude dGPUs in eGPU enclosures from DPM quirks")
Fixes: 7b1c6263eaf4 ("drm/amdgpu: don't use pci_is_thunderbolt_attached()")
Fixes: 432e664e7c98 ("drm/amdgpu: don't use ATRM for external devices")
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit b11c2bd60f0bba17c14a91b208ccb3071dc07520)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |    2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c   |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |   24 ++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c     |    4 ++--
 4 files changed, 21 insertions(+), 11 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1437,6 +1437,8 @@ int amdgpu_do_asic_reset(struct list_hea
 
 int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context);
 
+bool amdgpu_device_is_removable(struct amdgpu_device *adev);
+
 int emu_soc_asic_init(struct amdgpu_device *adev);
 
 /*
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c
@@ -303,7 +303,7 @@ static bool amdgpu_atrm_get_bios(struct
 	bool found = false;
 
 	/* ATRM is for on-platform devices only */
-	if (dev_is_removable(&adev->pdev->dev))
+	if (amdgpu_device_is_removable(adev))
 		return false;
 
 	while ((pdev = pci_get_base_class(PCI_BASE_CLASS_DISPLAY, pdev))) {
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -466,8 +466,7 @@ void amdgpu_device_detect_runtime_pm_mod
 	int bamaco_support;
 
 	adev->pm.rpm_mode = AMDGPU_RUNPM_NONE;
-	if (pci_is_thunderbolt_attached(adev->pdev) ||
-	    dev_is_removable(&adev->pdev->dev)) {
+	if (amdgpu_device_is_removable(adev)) {
 		dev_info(adev->dev,
 			 "Runtime PM disabled for externally attached device\n");
 		return;
@@ -1864,6 +1863,16 @@ bool amdgpu_device_seamless_boot_support
 	return amdgpu_ip_version(adev, DCE_HWIP, 0) >= IP_VERSION(3, 0, 0);
 }
 
+bool amdgpu_device_is_removable(struct amdgpu_device *adev)
+{
+	/* older TB systems don't set dev_is_removable so check both here */
+	if (dev_is_removable(adev->dev) ||
+	    pci_is_thunderbolt_attached(adev->pdev))
+		return true;
+
+	return false;
+}
+
 #if IS_ENABLED(CONFIG_X86)
 static const struct x86_cpu_id amdgpu_pcie_dynamic_switching_quirks[] = {
 	/*
@@ -1886,8 +1895,8 @@ static const struct x86_cpu_id amdgpu_pc
 
 static bool amdgpu_device_pcie_dynamic_switching_supported(struct amdgpu_device *adev)
 {
-	/* eGPU change speeds based on USB4 fabric conditions */
-	if (dev_is_removable(adev->dev))
+	/* eGPU change speeds based on USB4/TB fabric conditions */
+	if (amdgpu_device_is_removable(adev))
 		return true;
 
 	/* Hosts have problems with dynamic speed switching */
@@ -2904,7 +2913,7 @@ static int amdgpu_device_ip_early_init(s
 	    (amdgpu_is_atpx_hybrid() ||
 	     amdgpu_has_atpx_dgpu_power_cntl()) &&
 	    ((adev->flags & AMD_IS_APU) == 0) &&
-	    !dev_is_removable(&adev->pdev->dev))
+	    !amdgpu_device_is_removable(adev))
 		adev->flags |= AMD_IS_PX;
 
 	if (!(adev->flags & AMD_IS_APU)) {
@@ -4484,9 +4493,8 @@ static void amdgpu_device_set_mcbp(struc
 static bool
 amdgpu_device_should_register_switcheroo(struct amdgpu_device *adev, bool px)
 {
-	return !pci_is_thunderbolt_attached(adev->pdev) &&
-	       (px || (!dev_is_removable(&adev->pdev->dev) &&
-		       apple_gmux_detect(NULL, NULL)));
+	return !amdgpu_device_is_removable(adev) &&
+		(px || apple_gmux_detect(NULL, NULL));
 }
 
 /**
--- a/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c
@@ -357,7 +357,7 @@ static void nbio_v2_3_enable_aspm(struct
 
 		data |= NAVI10_PCIE__LC_L0S_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L0S_INACTIVITY__SHIFT;
 
-		if (dev_is_removable(&adev->pdev->dev))
+		if (amdgpu_device_is_removable(adev))
 			data |= NAVI10_PCIE__LC_L1_INACTIVITY_TBT_DEFAULT  << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
 		else
 			data |= NAVI10_PCIE__LC_L1_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
@@ -476,7 +476,7 @@ static void nbio_v2_3_program_aspm(struc
 
 	def = data = RREG32_PCIE(smnPCIE_LC_CNTL);
 	data |= NAVI10_PCIE__LC_L0S_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L0S_INACTIVITY__SHIFT;
-	if (dev_is_removable(&adev->pdev->dev))
+	if (amdgpu_device_is_removable(adev))
 		data |= NAVI10_PCIE__LC_L1_INACTIVITY_TBT_DEFAULT  << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;
 	else
 		data |= NAVI10_PCIE__LC_L1_INACTIVITY_DEFAULT << PCIE_LC_CNTL__LC_L1_INACTIVITY__SHIFT;


