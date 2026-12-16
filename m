Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435282;
	b=4yyiAAJaR3jKzW4oWsm3Sc91K40ddcMgnuK/d5EAELxs1NlvpdgvwloQGQ2+BlSCHa/G
	 llolCCNU2w30cJyxBhEaQQ3h/CI//nkzzJC1l2D5vtl3Kpq/aeHxi6kSTe9ScYJODWPbk
	 RWoBJlYdxUlJRgxvbdb9on+X1CRUdLQId1YxoRDm/YvwYNXN0F0hAxCCV3tR4vdXi0mI9
	 Gj2Yn9e1xgvwRlGG/EjcWwfgELBD8CwQZAtd+t3XsGmjm8oK3dcrxNhSjxi85EUMCb0si
	 LzUPfoxyVU3hoQObLSjNxaucLEWr/C0Ft5eViyDB83TPlCan6U31kxaYLSpS/NQdJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=atCBGq0KbdDfG9yQ/440B+9Ox6lDclNuyOcg9JDAJ4c=;
	b=NQT2Inc8M09kamEjkEBUPoab8MfQunMQucCs64qSheqVy7//pWOgtKtNx211T6unuyAG
	 n158Dv8PsJ+snWWDvaW/nJWV1U1h6ASWmGQ38DdkZ9oJf+kOnb9oQY+o3K6dCS3Jcu2hC
	 oD+CkG/k3O3mQ0OD1Qu4rP80FvqWpJE+OGCOlNZECALvfUaKb89TbF6jyyIHYjdqhpElt
	 eyy1+ui62RsMpyPhzvL++9k6xl/9ih3+ikACWgF5FcJUPKLdbdzxBvoOe8iathlUHz5Ng
	 7/CAPB4bKMB3krLkiWPvlXpNzN5Pd+on7Fj6wk2FKo365CWCCcbZOqW+k02vjysiB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y65y74JG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0839606A31D;
	Wed, 16 Dec 2026 15:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y65y74JG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC511F00936;
	Wed, 16 Dec 2026 15:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435281;
	bh=atCBGq0KbdDfG9yQ/440B+9Ox6lDclNuyOcg9JDAJ4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y65y74JGUVHBdijpqN/zp1+YtmxNjo5E8QNc13x1S6uon23lcCxbIkf12QVhqRDkp
	 rgVsU8/+h19deL4dBXfFcZPJMAB5CK/ZnrWd9f5eGIwvBDDbnYiIWsmrPVmF6Y9jfv
	 X7FooonHsdtj98x1mk52xXiC+7ti8NPJhjcyK0uM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0643/1124] drm/amdgpu: wait for queued user submissions at suspend
Date: Wed, 16 Dec 2026 15:46:24 +0100
Message-ID: <20261216145358.756477784@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4542,6 +4542,33 @@ void amdgpu_device_complete(struct drm_d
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
@@ -4559,6 +4586,8 @@ int amdgpu_device_suspend(struct drm_dev
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	amdgpu_vm_flush_entities(adev);
+
 	adev->in_suspend = true;
 
 	if (amdgpu_sriov_vf(adev)) {


