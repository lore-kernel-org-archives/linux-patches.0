Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439051;
	b=wxAb800UP6kqByE0Mlu1K1dOxgOw7880VW37bLq4dU4EK/4q0VKseSgheuVlf5f6l5My
	 ocnN064kfN6mh4gqJn0CNCY45AwwKrq/ioxFnYJwIdKfNniTCmWGkKhqIXiKstQJhCnIu
	 BEkNxKQbDhjkuRTSCcx2vTsOa8XOB3JwfkNqEYaWDog+jtB8hvIXRH/NLJESV3zMJzwbX
	 +tu2P+w845qIgV5f2QN4AOdAU60FSjM02mFQAtKcy/Z4KcA3crCN7CsAG2Jpx7S1pJVsj
	 kh1ROcv8Co4PMPNQvCCdT2aQvk92QME6ZnH9kjzbW3vvNnbVUTkQKJhAo8o6K5N7Drg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nmlXthvCZbClMY8rsV8RrFL4UO5INB6IWvMEfAXDha0=;
	b=RP4iLFTQWNh3fEHSZY7OG/0Qb/1bumy/cRfjH9h+Iz4l1E22aFkQadnB53H9YgwqvzWV
	 9g0EZo67sLjUiw+YpxaZSTfv4bC+hwpyTN4dt+1ZAWtP7twkRqc9FDtQ/n/cEXM4WEVMA
	 v2dhU4JjceNF5j1RstCt/o6Lw0oiOQegj5DGzF5n9ITmWb7dUwyKgE/LlZ4lZ4fmfWTZg
	 xvYiMqUiOTaJMZbyLwn5QtS+ALxworpl1T8ETUbkSzXocBiqsouPbw+jS400K0WYLXa/S
	 zkUFdhwlS3dDghcDPTI9Fa92bewcNPBKufGB4/3ihqbLcaa56uejZNEUuPN6nUS6Taw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ngt9LHIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D09606A321;
	Wed, 16 Dec 2026 16:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ngt9LHIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E4C1F01562;
	Wed, 16 Dec 2026 16:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439051;
	bh=nmlXthvCZbClMY8rsV8RrFL4UO5INB6IWvMEfAXDha0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ngt9LHIRIdaOGCmfrXJq7PbS7cWeFJnXfdDfbzfp5fLZeWVBGgI4SlstfZT4DczKG
	 YwdP2HjaOYGcFi8wWM/6WoOX1oJsYswh81yHK617pTIcuSrfEvzc9+C6SFiVoUeD+G
	 Aj1/6lqG+L2nAJi9H4WowJPhPWQ6z3C24c1Hc7BI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 553/986] drm/amdgpu: wait for queued user submissions at suspend
Date: Wed, 16 Dec 2026 15:46:52 +0100
Message-ID: <20261216145342.192798467@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -5290,6 +5290,33 @@ void amdgpu_device_complete(struct drm_d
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
@@ -5307,6 +5334,8 @@ int amdgpu_device_suspend(struct drm_dev
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	amdgpu_vm_flush_entities(adev);
+
 	adev->in_suspend = true;
 
 	if (amdgpu_sriov_vf(adev)) {


