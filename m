Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435362;
	b=SiNNyaqZvepdq9OSEZWxsNJDhbucQF6VS89AQgVKg/RwZpdOZBNUTtZnnIsTZpv1G/Oh
	 KuEf0g5CZ7Apt/4fEfwDy3UCrm3WJ4ygAVZbhiZIUH7hBlU49sdbjiBSBN06GvRERLnSt
	 Jg9Bpvmh8e1rLdtl5sa+P3oC4xpweBHjk1MJh0f7ORZYQz5q6bOuu+Zq5DtjpDUNJOrwA
	 V4N74vdLvseEEnf9yBwitng0bNv3c4PbupnjCn18KuZIZFGA7SNWs5ldhIEt+MFst6VLN
	 Zq3+FE1BVsPqrNiv3BXs0VnMhO/342r193cC+rjzu9N7Vi2JS2pKT4HN1ZJCxUf+mmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GW68ho1jm4Ex34mkTCQg7BpKcdaRwR0MHKtzCTcw7rM=;
	b=05vuQEWQoUuGJ+YBvJqvFQjcHdgE1su4SxLi8MxLdzmtGD8/gyYvnbjykCEkxscihm6S
	 dTkAsECp7bxTpgLDUViAMcKf66i8PUvJNCCFJZBBKElLfLSeMPNr+HpjAx5/gOWD60LO1
	 zEPqiz2aLGp/V5908C4KQqjk3AHmn6BKeDPSX6pXY3/3Tgyr5zYLd49SEZzILCBSc+8cD
	 xH0ShLXjvfualvq6solU8iBoyITp30Xb1pjDgudSxZh+v92xYDTusaXpu1ArSpMlS7lFw
	 zDf+I1qe244Ac1zhqtlNJuFaIQ2vWsNRNTkbI3FNvEFQ2+QekydXJthgi64+1jwtFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V0+SrU0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B076E606A320;
	Wed, 16 Dec 2026 15:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V0+SrU0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE3E1F01565;
	Wed, 16 Dec 2026 15:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435362;
	bh=GW68ho1jm4Ex34mkTCQg7BpKcdaRwR0MHKtzCTcw7rM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V0+SrU0cV1O7pRqSchX4F+/TeoDUZMlDn2W+v29j+adxOkmQo7LhPb/t/vsfeRYYU
	 ZL+o81XSH3Zu+KOBg4dN/cbg4yKxaQKUTxuZQBmsq+p8OtpSChOgVph3Q3svCk3pbX
	 Ms9oTQy0bmOcfnmeO94/RAp1ndZQCzpl91E4oZH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0656/1124] drm/amdkfd: Fix leaked PTL disable request on process exit
Date: Wed, 16 Dec 2026 15:46:37 +0100
Message-ID: <20261216145359.096064661@linuxfoundation.org>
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

From: Perry Yuan <perry.yuan@amd.com>

commit 0497f1aadf222e95fb82cd94cc5b874e044c5065 upstream.

When the last profiler releases its PTL disable request, KFD tries to
enable PTL. If that fails, KFD restores the request so the owner can
retry. At process teardown, however, kfd_process_destroy_pdds() frees
the owner immediately after the release. The restored request then has
no owner. Subsequent profiler sessions never drop the reference count
to zero, and the profiler bit blocks attempts to enable PTL via sysfs.

On the final release, report the enable error but do not restore the
request. The next profiler release or sysfs enable can then retry the
hardware operation. Keep the existing rollback for explicit releases.

Fixes: dd61e27535a6 ("drm/amdkfd: Add PTL control IOCTL Option and unify refcount logic")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit c6b44a21b36f398739e4f34b9a47db6d13160091)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |   16 +++++++++-------
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |    3 +--
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |    2 +-
 3 files changed, 11 insertions(+), 10 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -1882,8 +1882,7 @@ out:
 	return ret;
 }
 
-int kfd_ptl_disable_release(struct kfd_process_device *pdd,
-		struct kfd_process *p)
+int kfd_ptl_disable_release(struct kfd_process_device *pdd, bool final)
 {
 	struct amdgpu_device *adev = pdd->dev->adev;
 	struct amdgpu_ptl *ptl = &adev->psp.ptl;
@@ -1901,10 +1900,13 @@ int kfd_ptl_disable_release(struct kfd_p
 		clear_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->disable_bitmap);
 		ret = kfd_ptl_control(pdd, true);
 		if (ret) {
-			atomic_inc(&ptl->disable_ref);
-			set_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->disable_bitmap);
 			dev_warn(adev->dev, "Failed to enable PTL on release: %d\n", ret);
-			goto out;
+			/* Only a live pdd can retry the release. */
+			if (!final) {
+				atomic_inc(&ptl->disable_ref);
+				set_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->disable_bitmap);
+				goto out;
+			}
 		}
 	}
 	pdd->ptl_disable_req = false;
@@ -1930,7 +1932,7 @@ static int kfd_profiler_ptl_control(stru
 	if (args->enable == 0)
 		ret = kfd_ptl_disable_request(pdd, p);
 	else
-		ret = kfd_ptl_disable_release(pdd, p);
+		ret = kfd_ptl_disable_release(pdd, false);
 
 	return ret;
 }
@@ -3435,7 +3437,7 @@ static inline int profile_lock_device(st
 		mutex_unlock(&kfd->profiler_lock);
 
 		if (ptl->hw_supported_state == AMDGPU_PTL_HW_SUPPORTED) {
-			status = kfd_ptl_disable_release(pdd, p);
+			status = kfd_ptl_disable_release(pdd, false);
 			if (status)
 				dev_err(kfd_device,
 						"Failed to unlock device %d for profiling, error %d\n",
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1655,8 +1655,7 @@ static inline bool kfd_is_first_node(str
 /* PTL support */
 int kfd_ptl_disable_request(struct kfd_process_device *pdd,
 		struct kfd_process *p);
-int kfd_ptl_disable_release(struct kfd_process_device *pdd,
-		struct kfd_process *p);
+int kfd_ptl_disable_release(struct kfd_process_device *pdd, bool final);
 
 /* Debugfs */
 #if defined(CONFIG_DEBUG_FS)
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1199,7 +1199,7 @@ static void kfd_process_destroy_pdds(str
 		kfd_process_profiler_release(p, pdd);
 
 		if (pdd->ptl_disable_req)
-			kfd_ptl_disable_release(pdd, p);
+			kfd_ptl_disable_release(pdd, true);
 
 		kfd_process_device_destroy_cwsr_dgpu(pdd);
 		kfd_process_device_destroy_ib_mem(pdd);


