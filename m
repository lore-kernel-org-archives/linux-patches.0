Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915030;
	b=D/DeycqmUJwmcA823RfI0Ak16B/Z63kUCKeARQxQdMM5vI8eWDcnzdwlmPBPJpDLuwF8
	 DQ0irJDqb9zkirU5bMd1v85l5ysZ8AC54dVikX7/bCC1mMP0LW17xow1YQ9ZhXbKlmOpl
	 SPJ0AlxK03d8/pb+IFHtmodvsWH0Kx5c0bA61UzseODZU2WqJnkM1+NKTgEpq/Ro+Oy2E
	 m8Q+vjn4yOWLSFRiO/VFkfghYtplSEMqM+WSsqlVE0z7gCsK8rJjc37Y0rXH+lPyPHuc5
	 YMj2zxytXG4oYq9NL0ZZ/D6kkvOboFhj0ZfHpdqsUyHpFzFzW+1F08R96DKka2qz28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GPYiXjWjHtrlobqsvrRwNmJonTQUPFUxX597GG51nQY=;
	b=4rBCMFcFqGrt+s6hN4PpYNjoFplRdXvTn2FXseJrZchAu7PJ84FXA6g5lM+cHLBkFAa+
	 EVek4KPFrGbxf4rhj1jjYiLRlrkFIsdSl3ILUPWi1J1gg86MeZRuAj+YvsCdgQA7n8Q8m
	 6p4gvDbo+J1DvD18xbKRyswATmMTcEKzXqpzKvYgHI/+CZ4fQa0gIwBySMbkQ6g/GEgRy
	 fewGMR7PVxjaS2tnoFFoeWMzR2+tSCPS8rabWmGpXx35+C+tR41YGvrTooHfYn02xQZ8U
	 8EKrqbibIvnh91e934fSdgIprPH6pog7joYX/sXRwp20LC1E0rPYhncGk4kY/3Nr5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kN4CXPG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE4D606A31A;
	Thu, 10 Dec 2026 15:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kN4CXPG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093BC1F0092B;
	Thu, 10 Dec 2026 15:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915029;
	bh=GPYiXjWjHtrlobqsvrRwNmJonTQUPFUxX597GG51nQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kN4CXPG8PamPGyPzRXn55CycfP5j6Qn6Xdiz8saqb4qsKB+sWKb960NZw1GFkG8D+
	 JkY8T/qMAqCfuIjrv2DcjSXa9ts7CwQH/J6sbJDqae9HyAcR+Z3I1WIzQSagpHrgy2
	 96xOG2Vs9y2goHhAR9M1RMO7fL4rJpgKf4AUD7is=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 471/592] drm/amdgpu: unwind module init on failure
Date: Thu, 10 Dec 2026 14:39:02 +0100
Message-ID: <20261210134044.203120682@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Preserved nonfatal KFD initialization failures while adding fence slab cleanup on PCI registration failure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 7c9fee6a2edb5..a4ccb7d9c6aa1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3103,8 +3103,17 @@ static int __init amdgpu_init(void)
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
+	amdgpu_acpi_release();
+	amdgpu_unregister_atpx_handler();
+	amdgpu_fence_slab_fini();
 error_fence:
 	amdgpu_sync_fini();
 
-- 
2.53.0



