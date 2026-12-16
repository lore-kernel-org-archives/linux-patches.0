Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440094;
	b=AvLzJS9hTT+iXKgXYerLw3QWWyEUJIRjmAnPZfOndvuouF+t4cmcMMfcpyVz+IOaZYB4
	 fTTaLnvmv03xErlvMqu3vfukEkUio7FReU8OC3pFLAelon3VUZDZGlDSGRczUmFchwq+j
	 7pAtJS969KSpTAsGEV0ISOu/bfUz9LkecWRDwywHa5M1/K3APMkMIYc/hwPBnTf9wMkyC
	 ZeDnKL683TWq+LuoVmq2iAgrw+PB9jmQgoNaCxXcy5w+WFbIphMuIhu4F+ba6lt1AxwrZ
	 xk23mHYRqNepdaFWeKfcW2LWXfF8HsEu8WauW7oxa/VlbaOK1y0/6yvElbHd82QoCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omwBAiTKhzlQSnL5eKPcdxaDEpn6rgshtV7VfI71/ac=;
	b=oQqHrjhK/hG9a0vaaLf+VlhTSm51lCWUUwtfLoC48QCkOzmr8wo0dVnFrj/BEmLExAVE
	 tsVnhqoUFb5WENCz+vS2NcRfs59cWoAGB5LUMSa8EEEgEFZDA4glLtfhiOF0augV34fBl
	 bY9WKYP4GknftY69KFSmEY0VCxb5wzwa0kRxHp0Sbvslmh1lYu7uBqZDLpRy7XyeT+fF+
	 ruShhPpdM9lDvaIQTaPrK1JYDqpjqux5Dzcd5d+xbJHgI/SUlywxWNEh3QkrULphVt8NV
	 F+v6IHRoKGpNmFlavzBd84izOfKIr3Ptk6ssxNY4wjdR/yTuEcsU/Fw0tnoG4tElB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZZhZ92c3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625F6606A31D;
	Wed, 16 Dec 2026 16:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZZhZ92c3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47861F00936;
	Wed, 16 Dec 2026 16:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440094;
	bh=omwBAiTKhzlQSnL5eKPcdxaDEpn6rgshtV7VfI71/ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZhZ92c3bCIOs1SYd/y9J6omSsu8AWqruywsDZf2wKpKKC3FvEm8MTAKoRNjA9vN1
	 KmFk+Wf28mtgbPlZ4J1oHRDGkMuHyFBixgKkQgFw/rceGrNNyh7uQjHkm2WyOmCBHi
	 1uUS8E6rvhuG76AfuqDDESMZKRiAKgemYDIO3B2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 931/986] drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
Date: Wed, 16 Dec 2026 15:53:10 +0100
Message-ID: <20261216145351.296483927@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 62279a76302ad4a16b277037b09be12eb6a1f867 ]

A userspace mapping of a BO can outlive the device, e.g. across unbind
or a PCI slot reset. After drm_dev_unplug() the fault handler only
installs a dummy page, but ptrace, /proc/<pid>/mem and
process_vm_readv() can't use get_user_pages() on these VM_PFNMAP vmas
and fall back to vm_ops->access(), i.e. xe_bo_vm_access().

xe_bo_vm_access() doesn't check whether the device is still there. For
a BO in VRAM, xe_ttm_access_memory() then either goes through the VRAM
iomap, which is unmapped on remove, or submits a migrate job after the
GT has been torn down. This applies to GEM mmaps and to the OA buffer
mmap of an OA stream that outlives the device.

Enter a drm_dev_enter() section in xe_bo_vm_access() and fail with
-ENODEV once the device is unplugged, like xe_bo_cpu_fault() does.

Fixes: f85dc3c5abdd ("drm/xe: Add xe_bo_vm_access")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-12-umesh.nerlige.ramappa@intel.com
(cherry picked from commit d9723dafc5897ccfbc8a91aafded34c06d151792)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bo.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2102,9 +2102,20 @@ static int xe_bo_vm_access(struct vm_are
 	struct ttm_buffer_object *ttm_bo = vma->vm_private_data;
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = xe_bo_device(bo);
+	int idx, ret;
 
-	guard(xe_pm_runtime)(xe);
-	return ttm_bo_vm_access(vma, addr, buf, len, write);
+	/*
+	 * A mapping can outlive the device. Once it's unplugged, VRAM is unmapped and the
+	 * migrate engines are gone, so refuse access, like the fault handler does.
+	 */
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	scoped_guard(xe_pm_runtime, xe)
+		ret = ttm_bo_vm_access(vma, addr, buf, len, write);
+
+	drm_dev_exit(idx);
+	return ret;
 }
 
 /**


