Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441643;
	b=fmURGVpmlR7l/QkdR2sZ01xaRAwMwFs5rv0G15Rt2qZ1Jq8fzHlSr69du5XUdjbxCDwe
	 uQP8zg5n5twEWaMZtok7eMcflM4MHM6nbVrwUj993HD4kliU8ReAkZD50efj3OxJlRGGm
	 tv/3CT5lJRhLlx1JECUA3intFuMUoC31WRaTyRlb7u81x74mWF9vVUqxYLBVnXLxfGJaS
	 Hc+JyLBOcU00VCGR6bDb4Fc0GEhakgcIISQrDsiue5WintBXEQqIDhto286BrHWB0AKC7
	 i7tegjtmhwIOWn9CkFV9k3EQn1Z22t5AhrAUnS3xAcvMB7mBUjUoovHsjRAQy78GUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X1ncYzk8LkKuaK9hgNyyr68ZEQGElRlSxwoSLMMkjIM=;
	b=kHPhXTCGfbpIsZEmdkBCNWAjzMFIuK80xtau+f3sUWRGHnOTa6pNVY81YuoWFicl2nNa
	 12hD33k16V58fbNJtqdrfgbfc8qzZmJJSPVrVTtzzeXWOf+iXY+sIb8UPFW86/Z8Kg93x
	 W9kMP3N89sF1zCBZ/GimtbgsAsDjAz7b6d9sLtdmjBafmgLFohspTz/dnGyhpuBI4o69A
	 DO74U2PMyRdpyBZoLC6bjTd8tMx/ihnvHZMzTRd9Q7lATmHLanHZxm0qguKPKT4VIRFY+
	 oW7H2L1HGeJX/jEmaVnv9ecqEynSVeKf2Pv1Q26kg96fT5Y/UmdRtCWfgKBJIungkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUifqlyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B062606A31D;
	Wed, 16 Dec 2026 17:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUifqlyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21CA1F00936;
	Wed, 16 Dec 2026 17:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441643;
	bh=X1ncYzk8LkKuaK9hgNyyr68ZEQGElRlSxwoSLMMkjIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZUifqlyMVe32rf97W3wyENVuOGlk3T3LFzocdDRF99a0qJnqTLr0f3Vo4a5bBb5R1
	 vF2scV7kjOD+OJiEWKltUoEHq5C7lPGc/LjVCJCeY6avRtBQOhWTAywU7RQ/uzbIvB
	 VCfZ2FiWt3o3/8w8d4y8seromNu74LeVGJCiV/Qw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 496/747] drm/amdgpu: wait for queued user submissions at suspend
Date: Wed, 16 Dec 2026 15:49:26 +0100
Message-ID: <20261216145319.343327841@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>

commit 1d54c8ddb6669ffc9136e87ce03129f90df3cf9f upstream.

amdgpu_device_suspend() doesn't wait on user jobs that are still queued in
a scheduler entity. Those jobs can reach the rings after the fence wait,
while the device is already being put to sleep. This can lead to a GPU hang
or panic on S3 suspend.

Add amdgpu_vm_flush_entities(), which walks all open DRM
files and waits for each VM to become idle before suspend continues.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit cf687ae9c658a5f59ee883857e70136e93c5964b)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |   29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4948,6 +4948,33 @@ int amdgpu_device_prepare(struct drm_dev
 }
 
 /**
+ * amdgpu_vm_flush_entities()  - wait for queued user submissions
+ * @adev: amdgpu device object
+ *
+ * Wait for the VMs of all open files to become idle, so that nothing can slip
+ * into the rings after the hardware fences were waited on at suspend time.
+ *
+ * Every user submission adds its scheduler fence to the root PD reservation
+ * object when it is submitted, so waiting for it covers jobs which are still
+ * queued in an entity as well as jobs on the hardware.
+ */
+static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
+{
+	struct drm_device *ddev = adev_to_drm(adev);
+	struct drm_file *file;
+
+	guard(mutex)(&ddev->filelist_mutex);
+	list_for_each_entry(file, &ddev->filelist, lhead) {
+		struct amdgpu_fpriv *fpriv = file->driver_priv;
+		struct amdgpu_vm *vm = &fpriv->vm;
+
+		dma_resv_wait_timeout(vm->root.bo->tbo.base.resv,
+				      DMA_RESV_USAGE_READ, false,
+				      MAX_SCHEDULE_TIMEOUT);
+	}
+}
+
+/**
  * amdgpu_device_suspend - initiate device suspend
  *
  * @dev: drm dev pointer
@@ -4965,6 +4992,8 @@ int amdgpu_device_suspend(struct drm_dev
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	amdgpu_vm_flush_entities(adev);
+
 	adev->in_suspend = true;
 
 	if (amdgpu_sriov_vf(adev)) {


