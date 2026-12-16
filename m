Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435259;
	b=TIByMxN4Jh9JSbzZo7IwI7K/UBBdy06zVnPTb7ldk8xSH1yQQxndPES4dopuxtpDuD93
	 FxGhFDBPGi9cKvNzbRi8tGpaJvs5zZqQ+/W5xjOGIDgr89VBeoZfAblRP//CEyV73dQZp
	 8l1jHPOCGD8A+wdRgc1VNz2EubzqUQhSFUs9Rs9Tk5Kumwaj5GaL7tvQ/JsqiNeGeo/yq
	 e85uukPcTf+NL4V1GZtYL2ylHwd4L6A/u8+vCC/bUoFCHUxSk9fRPK5Kn/25MEaC1PY7f
	 p1eJFF3K6Oc87VIhls9bYv7KP52wSGLsKn9rAoDwlpM6y1yVB95ysI8gA48D6WIAjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2kxQUM8LYEa+LBKXaXdCHHFSZs5yBOXcjKCdIJo6Qk=;
	b=MzcSEgRRzMbgGg5kGPIQjLo99dXVVoQdOsf4JgfRe3PFVr0g5wPYkj+lNtqGLmpzIxWd
	 F1JDZzEJ0R3JyxrjgbdCDQ7jOsEoKdMg0HNAjEqL+QbMomRuve09X/Gb8MvuN8aDPq/A5
	 WzxpVp1lg6x3LRRtEmHZHFG/H/jXyhBFH8b+nGrUhHCRDdvzcgcMplX7vbOnKP/aPZHKP
	 zBsNfkw13CE9LZr95FtdVbYF0HtAhTEoQ965Bw6M0OkVfT7eT5OgLcV/Wsk6M+hWdnfkb
	 uGsJW8YSaaXDxmMzimKxHc8r9nHv+DIOZ0XBAiDcwZvnbWF4W9kjJl+/ZDdv9QjiX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oQRufVgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16BE606A31D;
	Wed, 16 Dec 2026 15:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oQRufVgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028E61F00936;
	Wed, 16 Dec 2026 15:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435259;
	bh=L2kxQUM8LYEa+LBKXaXdCHHFSZs5yBOXcjKCdIJo6Qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oQRufVgspubuHTxN5l2tahNZ+5JjvGI6ARS0gaKVUCKQb2XusHL32W5HBqUyEzrCg
	 ry5/yJ/8fM8s+eMmBmSRuAb+ksh1UAfW9NW+nk4QtPA89y4ogZ20IaZhljGouuVvUF
	 0vQKihfQXFAOM8z5qUHozFaVbQbW+kn0LKUQ2P8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0636/1124] drm/amdgpu: keep PTL disable requests across GPU reset and resume
Date: Wed, 16 Dec 2026 15:46:17 +0100
Message-ID: <20261216145358.565443117@linuxfoundation.org>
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

commit 9b36136a0fedecb13219fad90c5023c8c62fec96 upstream.

gfx_v9_4_3_perf_monitor_ptl_init() sets ptl->disable_ref to 0 every
time it runs. Besides the first init, that is late_init after a GPU
reset and on resume, and hw_fini on suspend. The KFD processes holding
a PTL disable request survive all of these, and so do their
pdd->ptl_disable_req and the AMDGPU_PTL_DISABLE_PROFILER bit.

If a process holds the profiler lock across a GPU reset, its release
afterwards, by unlock, exit or kill, takes disable_ref from 0 to -1.
The 1 -> 0 transition that clears the PROFILER bit and enables PTL
never happens, neither for this process nor for later profilers, which
move the counter between -1 and 0. A write to ptl_enable is blocked by
the PROFILER bit. PTL stays disabled until amdgpu is reloaded.

disable_ref starts at 0 in the zeroed amdgpu_device and is balanced by
the request/release pairs, so there is nothing to reset. Drop the reset
so that the counter keeps matching the requests that are held.

Fixes: dd61e27535a6 ("drm/amdkfd: Add PTL control IOCTL Option and unify refcount logic")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit f8f5503c355e089564ae970514d7d57ad02829a9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
@@ -2426,7 +2426,11 @@ static int gfx_v9_4_3_perf_monitor_ptl_i
 
 	ptl->hw_supported_state = AMDGPU_PTL_HW_SUPPORTED;
 
-	atomic_set(&ptl->disable_ref, 0);
+	/*
+	 * disable_ref counts the KFD processes holding a PTL disable request.
+	 * They survive GPU reset and suspend/resume, so it must not be reset
+	 * here.
+	 */
 	if (!enable && !amdgpu_in_reset(adev) && !adev->in_suspend) {
 		dev_dbg(adev->dev,
 			"PTL disabled (amdgpu.ptl=%d)\


