Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913197;
	b=CVLHBGhOoMLIwx4PvtV1T5yVWkOKO62S1KocKsVdX+KEowF/aOmz9K0s1isjaBhZGtF2
	 lFJ3AI1yQhYtLwTt6Ky8PyCk/BR2eVQLX6vSzuhVw5/vtiuEsfFIepuENbXUfT8Wlr02n
	 wST3NCBblE8up5YVaNh+KVhRuNV5LaCad0MJMz3q75FjaKTadfPwbyjikWyUQn4dZ1LFG
	 MuKky33pLUmzSfMOweztNVMdOppSHWRpIwSOeYu4Aued/lIsM8Z/E0FeTkS62y7GwQt/j
	 rGUfJxgMzkvNcQ8x3pIlJXNyrcYZObGmVBrrNWQSRafaU8QYRplP/FqPp8C/RKCmoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwGfaRXtB/IOVAa7scAhsyY+SWyBi9+PZrYylutD1ec=;
	b=sEmDXnNhaZc16ScT3Gh5tP1UiY6byZim4+L3mWGgrmM5Lku1MUCuW/FsATrmacMdDyED
	 shBMJ54llK5DpIiVhOU3NFm8uElQIt/tgaEBfxivYxY1fGBLTbqSee2TQTyCNPqvb4JtC
	 DPCMbkDpqaPkx5DbSObAaKNjWXxRGNrGfFBJJLMpbKFnIaxYsM97NH7cYDgVkrWzVoKNq
	 L7QKFNOa/OKjb9rvRprB0p8flhjPG7YPUm6eDHE7nTfdyFHNk5aNFolliiZNcXsrU7btS
	 fdkTK+O9/xEo+xmziDg2QCC6Ss8YXMLMm0GyDncmpgaT23bFUU/DULlopJ/uThIp9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hF8I5RTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1813606A327;
	Thu, 10 Dec 2026 14:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hF8I5RTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B421F00936;
	Thu, 10 Dec 2026 14:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913197;
	bh=nwGfaRXtB/IOVAa7scAhsyY+SWyBi9+PZrYylutD1ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hF8I5RTR8jqEvhdRgE9yaRGZ79OUtRr6RV73oL+v3m8MMi22R/saAkQcaY9O48Yss
	 YlDTsehkMRS30skRO8H7Yu4IgyhPES4MBvh76n5b9CD0qtZQ/NKr5s2kyqbAA1tYFT
	 oPqgOzHKOk+kdx5TPOWTuyuu6AB75qz3GUJj/uVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 427/588] drm/amdgpu: unwind module init on failure
Date: Thu, 10 Dec 2026 14:38:19 +0100
Message-ID: <20261210134042.800874105@linuxfoundation.org>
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

From: Jiaming Fan <fan.jiaming@hotmail.com>

[ Upstream commit be94997dd5558a0e53bee97306d659e9327dcab9 ]

amdgpu_init() registers the ATPX handler with vga_switcheroo and
allocates the ACPI XCC/NUMA info before it initializes KFD, but its
error paths do not undo any of that:

- when amdgpu_amdkfd_init() fails, only amdgpu_sync_fini() is called;
- when pci_register_driver() fails, its result is returned as is, so
  KFD, the ATPX handler, the ACPI info and the sync slab cache are all
  left behind.

A failed module init frees the module, so vga_switcheroo keeps a
pointer to a handler in freed memory and /dev/kfd keeps file operations
that point into it. A later amdgpu load cannot register its own ATPX
handler, and vga_switcheroo_enable() calls into the stale one.

The KFD path is easy to reach since KFD init failures are no longer
ignored: kfd_init() returns -EINVAL for an out of range sched_policy or
max_num_of_queues_per_device module parameter.

Unwind in the reverse order of initialization, starting from the last
step that succeeded, with the same calls and in the same order as
amdgpu_exit().
amdgpu_amdkfd_fini() is a no-op when KFD was not initialized, which
covers the ignored -ENOENT case, and amdgpu_unregister_atpx_handler()
only removes a handler that amdgpu registered itself.

Fixes: 4259a25341ab ("amdkfd: Only ignore -ENOENT for KFD init failuires")
Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit c2c34905fb40d3bddae0d2539830975781715e25)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5276a4122c3f2..ac2769864cb01 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3186,7 +3186,7 @@ static int __init amdgpu_init(void)
 	/* Ignore KFD init failures when CONFIG_HSA_AMD is not set. */
 	r = amdgpu_amdkfd_init();
 	if (r && r != -ENOENT)
-		goto error_fini_sync;
+		goto error_release_acpi;
 
 	if (amdgpu_pp_feature_mask & PP_OVERDRIVE_MASK) {
 		add_taint(TAINT_CPU_OUT_OF_SPEC, LOCKDEP_STILL_OK);
@@ -3195,9 +3195,17 @@ static int __init amdgpu_init(void)
 	}
 
 	/* let modprobe override vga console setting */
-	return pci_register_driver(&amdgpu_kms_pci_driver);
+	r = pci_register_driver(&amdgpu_kms_pci_driver);
+	if (r)
+		goto error_fini_kfd;
+
+	return 0;
 
-error_fini_sync:
+error_fini_kfd:
+	amdgpu_amdkfd_fini();
+error_release_acpi:
+	amdgpu_acpi_release();
+	amdgpu_unregister_atpx_handler();
 	amdgpu_sync_fini();
 	return r;
 }
-- 
2.53.0



