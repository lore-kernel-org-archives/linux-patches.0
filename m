Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385727;
	b=eG6xdM8HRJXXoqNvEmBzwpuhYu/4R7Qh+U6PI+l2GgAiNKCDOZKwMpMmOBBeRSMtpuWA
	 sl+9og/0C2q5zCIcARpesmjBSxCuxJIQdXrLg1Wii1TwKsBMxqJKhb00/kHqbZyrYskWU
	 x6Npr5+Whgc1vKQr0xUheCD/eIWIwf3neFL9XwJEEfYqZ8/mJzZ8tjkx+jXWlm5A38BKk
	 w8d/f0hIWLfXDU+wRoShf1hDPoH/MHgeQmuprtao4yBqJw6K5K/0RgnNKKbvh2DIcP1m2
	 z5h6JP8nk4QvsqCeaZbv085fFzZti0l8kFXtFijppb+9QqpsESNZAtpLkqotA8A65iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bqamjx1Aq6ZAdIDfFXdtAH5JNnxcQHP02k2G2V8vESw=;
	b=NDBXwZgGglaVK4qYSGvVQy5+EDH7bFgxBpN9IPt/RcuMXASgPs3qi7rQqN484c1uYZ5i
	 wY0sPaHg5Ak6whtNe4L+7zol+H0d+u3qIz77bzyqwurD21JRQXz6tVOvxB3xh6gFOPWa7
	 f5SeA4G1BXxRRRLYegpq5haWaCJDTQn17W1j7WKLW3uHjJVfdH02o7SZBsjABqqpNW/qb
	 LVyRUYzL/RrPz/etmfgYz1cXMpvngtC8u/iwZdkVgOGEfZyGnJsHLSzk3b6PmgQ+6sZQ1
	 5wHFgW8C+26/H8RXfDTx7BuzMhsALQJdR37gR3rwvVgZHDCbIj0dgEKTdT07G45ucrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ao3KBteu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F13E606A322;
	Fri,  4 Dec 2026 12:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ao3KBteu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1AE1F000CE;
	Fri,  4 Dec 2026 12:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385727;
	bh=bqamjx1Aq6ZAdIDfFXdtAH5JNnxcQHP02k2G2V8vESw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ao3KBteuXftatF9ISGVaje1seZqj37QhW29jfW0dxn5HIUQaL4BsXSEnegbh04nSU
	 atXFJ2llLvYOiUNozUmPyP2bTjIfNWdop1F0iKRYS2ex+MTbsrUA5OwwyDzFPeo8kh
	 39QUVhoSJ/Xy1NnNXsQEexlCVWkNW1Fzp9z6816U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 0668/1167] drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()
Date: Fri,  4 Dec 2026 19:01:35 +0900
Message-ID: <20261204100719.453804756@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit de0f2a6eabd019a3129025862bffca934a5d7180 upstream.

When initializing the immediate entity fails, amdgpu_vm_init_entities()
destroys that entity which was never set up, and when initializing the
delayed entity fails, it returns without destroying the immediate one.

On navi48, with the allocation of the immediate entity's scheduler list
failing through failslab while opening the render node:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000001: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:do_raw_spin_lock+0x7b/0x280
   _raw_spin_lock+0x3c/0x50
   drm_sched_rq_remove_entity+0x90/0x2a0 [gpu_sched]
   drm_sched_entity_kill+0x86/0x5a0 [gpu_sched]
   drm_sched_entity_fini+0x23/0x270 [gpu_sched]
   drm_sched_entity_destroy+0x24/0x30 [gpu_sched]
   amdgpu_vm_init_entities+0xc7/0x100 [amdgpu]
   amdgpu_vm_init+0x5d1/0x1480 [amdgpu]
   amdgpu_driver_open_kms+0x2b1/0xd10 [amdgpu]

Only destroy the immediate entity once it exists and the delayed one
failed.

Fixes: 55bf196f60df ("drm/amdgpu: reset VM when an error is detected")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2f538f57501a71baeb7116ff7485f9a7025e4fb9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -384,11 +384,15 @@ static int amdgpu_vm_init_entities(struc
 				  adev->vm_manager.vm_pte_scheds,
 				  adev->vm_manager.vm_pte_num_scheds, NULL);
 	if (r)
+		return r;
+
+	r = drm_sched_entity_init(&vm->delayed, DRM_SCHED_PRIORITY_NORMAL,
+				  adev->vm_manager.vm_pte_scheds,
+				  adev->vm_manager.vm_pte_num_scheds, NULL);
+	if (r)
 		goto error;
 
-	return drm_sched_entity_init(&vm->delayed, DRM_SCHED_PRIORITY_NORMAL,
-				     adev->vm_manager.vm_pte_scheds,
-				     adev->vm_manager.vm_pte_num_scheds, NULL);
+	return 0;
 
 error:
 	drm_sched_entity_destroy(&vm->immediate);


