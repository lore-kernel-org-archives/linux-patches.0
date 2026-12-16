Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443566;
	b=nLjaYgA8kGvon63VkBmYSdGm7lY3eAop8+O9jsngqjlYzfv/PcO3PxJPKNqYVxdteIQ9
	 lN2piMq4JoBJ1oBTp99WYV8ZmDB37gDajNquc1kmrl4+/19tZ0UQrxPp5VYzfMRmrG3t5
	 Iswa5YrmGtuwyDlvE/3amG5PryKQpORXZNZlFHo7Zq1hYSv/+S0FUyoqMdc3/g8SyhwF8
	 b1dptPbmV9hbPZIOkSZOP+RLHa4cWOYwMZRYUF+z/eWbeD48Qe0thBIYYseGxsFOx5S+7
	 lnRFpyNOJ69zlJ4Pl6/5sIe2PNYF4cIVSKibAuNxY4DpBknSDLzVn6VoRcZA3PsXnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bddqfhx5zR+1VG9vIYIXYQlVaWI2vH2TOMM7wCO3/dk=;
	b=t3kox6SPBr7dw5dM1OSvNgONADj9zg7jme4NhdEylTblPevwK+V1c8oHxECRQtF5Gv7p
	 hCo8saTvMzyMzF6pGQZ2oS5omnwzUYVZSb6wv7zFIoajVa3uOsnEaoWk+WK8A6O0uoCHe
	 bvNk0aP/9JildEoZgyq7QII82qAKwBNE6jUpAHqDcAkKjZdufvXU3IXk8aRglVi45Y3dc
	 PE3fQ8K14BhQjVyDQB1929o7ElWewtAf4aNjAeoZ2/VaYhlUWenmocr2831trcVyMfO05
	 PgbH8MykeiBw+t8a80VrbGQyvfCcyO8QmrIV28NJp5UOEoRwH2HN/07kDtMgAXrp0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="neG4/gg0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7478606A332;
	Wed, 16 Dec 2026 17:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=neG4/gg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DDD1F00936;
	Wed, 16 Dec 2026 17:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443565;
	bh=bddqfhx5zR+1VG9vIYIXYQlVaWI2vH2TOMM7wCO3/dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=neG4/gg0aYdip0K46M4uwbssej5ydK7R523+mbDOhhTP3wDHrgVyWAQDlP/2U6OsI
	 BKnDGP9fw9k3kw5MmAygTwMVeQfljpYBtQaJjsO6w5RNBuVsyCKZq+R2Gk4VXRcC3P
	 nt5D9AXtjpw6aJhTK4E/PP/4kyh83HxPnP2sTafQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 431/631] drm/amdgpu: wait for queued user submissions at suspend
Date: Wed, 16 Dec 2026 15:50:07 +0100
Message-ID: <20261216145305.451397224@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4301,6 +4301,33 @@ int amdgpu_device_prepare(struct drm_dev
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
@@ -4318,6 +4345,8 @@ int amdgpu_device_suspend(struct drm_dev
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	amdgpu_vm_flush_entities(adev);
+
 	adev->in_suspend = true;
 
 	if (amdgpu_sriov_vf(adev)) {


