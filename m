Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445222;
	b=sKZhRs8VXymGv3cBdwvCsYUQgkaTsv/ieAWbyAaslgaWUSRVOxdjb4SABPPxx7W3OGda
	 +9SwKVsJfdvJ6R45xNzMy9Hg3+1qelBKQBCiCtjDD4/a62hYQm3Kd6VVc97n2NsLl4yXb
	 BYNzZygDYgEuuWaplUG+uvQ3LLLst8kGkgttG3vqtDraJCdq8FpvExW/mLari2F6vm83d
	 yHY8OvdIbNYcnfmYPP63fOBg75bxMeysMoMh+EyNRm+ruQT5OJUPP9olbLdD9TCDFbzZC
	 bEIDk9Ex2LdlAP2hLOtwYW/h6k2H4s4Y1VRmhnNrXSd5b92s9Mbcn8wGXtPFoFeZA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ufXLE+gYk+uR7sLXRxwvZ0LJokvXLSoMuFfpM0RmoNg=;
	b=hJsfC0rwbO6EewQCNIlx0eKQKn56tZFmYgkd+lxVc3oT2gjOvO4powQJnSfYF0oH7FWW
	 sqaPnsDhlHKZfv/IAzGUGVDfExogcWA+3bR+RkiTBC7/YI2I+rYDmdVn/XhdhFmnRHZwN
	 S9wZ9O3Pg2sFFVeZnHnMLxF18zaGaonRFBaLx6ag4hEdZsVW/qcae6tA7ycS0tcow0NVb
	 O91XQFsLMyHcyl8VxWofoBQyU9PryeysSL1NutF4Vv/u/d7x8VdFMb8LXoct5zWeI/yvR
	 gHHw+leVpQXQ5Pv3F93h7pGL0hREyiFgi1AsCq+CBtoakQUaxrjzD0LkesW09l5rmpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEPq1aKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7AD606A31D;
	Wed, 16 Dec 2026 18:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEPq1aKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1BA1F00936;
	Wed, 16 Dec 2026 18:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445222;
	bh=ufXLE+gYk+uR7sLXRxwvZ0LJokvXLSoMuFfpM0RmoNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEPq1aKN8mmHmvocCYPperPAtbUERvdVf5Vdn95c7rZ7nQ5DJpR6szonmCaZeK26t
	 v+OQ8YRm0jVfvDrO9YMFd7VqgWbpTiHfR40dvLcsUgZPwNTG5Wx4M01sh9rgeaecfk
	 KzwtBC8X5y0ZWH9o7Eotl+KJDoYmnKG7yhcR/gEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 383/540] drm/amdgpu: wait for queued user submissions at suspend
Date: Wed, 16 Dec 2026 15:50:40 +0100
Message-ID: <20261216145256.888382482@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4333,6 +4333,33 @@ int amdgpu_device_prepare(struct drm_dev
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
@@ -4350,6 +4377,8 @@ int amdgpu_device_suspend(struct drm_dev
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	amdgpu_vm_flush_entities(adev);
+
 	adev->in_suspend = true;
 
 	if (amdgpu_sriov_vf(adev)) {


