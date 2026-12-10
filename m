Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916617;
	b=2y0SDv6ackTEe9SHovS/SKYCwvU7xdz8YH8ViaLX/Y+SxoQebfFEcpKx7dWIjrnIz8RT
	 S/gX+swVddnS4Mc/HXOPEbGW0ZmQQxuxvMs4s/m9c1FqczrpBwsDRSZKeYIC5+TIhmRTg
	 Hnj3V8nugxhIyLGJYeJNl8+8om1F8I3TLygKf5k51QXPyxRGcV8cTZRUj5Rij86dkiwhj
	 sc0ajOPCcBF6U9l5EWfUk6sjCRtuhD2T7vdQx2tv3vkzFWmLrZjcST+p2YHqEwtUK/mCQ
	 aPpF4/tHsaOIvFlpTDY9Pg0QB+RNcGK857ia+b2RhkSjIALv938fixyufbGwLFT8O1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svtBYk7NB27K1yG24gOZ9WbjHf4XJtGsuAtMa8bIHHk=;
	b=grXX1MUe0WjxEzy8SEne50xJBif+KCFwloI8ZEOIWl0Zdos55S5drGkf7b7qoqsZtFDS
	 MfAd5FTIqam6mAWe4SUVOU0kf7hSvW+0EiSIzn7cWIIhxtYuVPrHEViH3qm6PPgkoFkkB
	 7uvGL9TBOnbjSpAylKwGw31T/bhHCsqrLp2uOPLL3UQ2nWCvz4PxSylUxydgFA3E2L6sD
	 kvspwSQlO1sI8AIN+iMu/XLDGiZj8og3JqtStPVNatcsE9aZa3HV+46U0K0xZNWfLxO2q
	 2byp47YsByoWCwTdQO2uPZuSEp39XgbDpSPbgzuNS4Uu2rQOpXoxSivegWhC7BKLUig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0bVw5ZlE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2E7606A31A;
	Thu, 10 Dec 2026 15:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0bVw5ZlE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F181F00A04;
	Thu, 10 Dec 2026 15:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916617;
	bh=svtBYk7NB27K1yG24gOZ9WbjHf4XJtGsuAtMa8bIHHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0bVw5ZlE/jTyswdYeu83FxbxxWujP1/bMUeFqNcpP26BWsnvrrGuetJP+psDb0epc
	 jJf2fMkB6UwlwUV9LVgu195l15tPOuT5d0RwFf49f0vg5q0r19AQhsS5IYn7LKluwj
	 ZFlMZvzcG7ZlWKubhn9NB2HOr6O6fPdsE4SaJIAI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 391/502] drm/amdgpu: unwind module init on failure
Date: Thu, 10 Dec 2026 14:38:59 +0100
Message-ID: <20261210134033.526371273@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Scoped the new cleanup to pci_register_driver() failures because KFD initialization errors remain nonfatal. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 1f8171c148ee6..72170c279df3a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2932,8 +2932,17 @@ static int __init amdgpu_init(void)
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



