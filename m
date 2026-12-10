Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917805;
	b=SyJ2CR6Nd9XH0nK0uQBhzsztxTHO9IVsLnGGscLdkQ3Kzm8cw5eQ4FK+ioTuKlXBmS+X
	 8mTL5ckQnfc44CV80+MudEG+4vQCCZcGUsq/LrAZ60uTvC10mntDww9NYd8mbDSi11s9Z
	 crvPqYzflj6RMAlLCED5Q95tiE9FWDS8tNfjBsPKEHFl1kEY0EVo8S9yKurcvsiqJTR+F
	 GZoyXA3RAkSZ+DOKxMqHv8x445/h0aGr+LfWYFRgpkT16AJB28BncQtMKsiz6LDzilI0c
	 JR2ONXw9Gp93/gWaez4jhxXpkJ5+9tCnvSjcqaEJQsAKuLQO86RUrR1bQfAAW6lG9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSzpKm2gxZQ1XQLrr64MLlc1WpbO3kXA6Uc8FOue1AE=;
	b=ybqKVmT5LBAH9dIxwMPqRSF0fZLEC+IVsixqK8WQau4M9w6iJw/CmIaR/xMG963EQyQ4
	 lMFy+SM05w7njp/lCByxaG5GHCaE9FTHm3kbeRUHFnxuoPzYzfFyL00+SAycFCUPGmemY
	 JpuH1dFNjUBRwDF3gHR3G5CRdOUvzjYhFm5dzRYWjK85YS2GC2voW4ADwiDq71BYgOrae
	 lx+ADnUiT2jDoPYa8AyV1xerg3BbQrQz8WR8MVqBxQAs7UC7h4EsShLZi22yFsbyhdbzk
	 3Fe9TNYHHz/s+ab9rgJWAblmr4PhmgQdk5OikUR6tBQV0gfoUV6SEU6X1ccUL6/VEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1frbxqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91478606A31D;
	Thu, 10 Dec 2026 15:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1frbxqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E022E1F00936;
	Thu, 10 Dec 2026 15:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917805;
	bh=DSzpKm2gxZQ1XQLrr64MLlc1WpbO3kXA6Uc8FOue1AE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1frbxqbrEaCJen367tWnP5SoTEJfTCFsHVDwU9P7A2JKJ+9CBia3RlUvqIz72XXA
	 4pJkPfHLcOfHmIG2oGWOPVhNtfc3J3DAOWqaSmyUBZQarOhxHYXNmc1UaHjSIpExtj
	 1DKSe686Zu87qJfDlQNOBMOisW16Urjxi/Xe89bs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 353/443] drm/amdgpu: unwind module init on failure
Date: Thu, 10 Dec 2026 14:39:16 +0100
Message-ID: <20261210134029.479146064@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted PCI registration failure cleanup to release the fence cache even after a nonfatal KFD initialization error. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 3b6688d6687b1..c2b2d554caca5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2910,8 +2910,16 @@ static int __init amdgpu_init(void)
 	amdgpu_amdkfd_init();
 
 	/* let modprobe override vga console setting */
-	return pci_register_driver(&amdgpu_kms_pci_driver);
+	r = pci_register_driver(&amdgpu_kms_pci_driver);
+	if (r)
+		goto error_fini_kfd;
+
+	return 0;
 
+error_fini_kfd:
+	amdgpu_amdkfd_fini();
+	amdgpu_unregister_atpx_handler();
+	amdgpu_fence_slab_fini();
 error_fence:
 	amdgpu_sync_fini();
 
-- 
2.53.0



