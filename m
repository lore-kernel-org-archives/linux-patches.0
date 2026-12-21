Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869910;
	b=eYQab6w4wybGh7omZgkfhRrndDKgTYZCmMAJjsPo9XnF7i7Nkz5w96q0V9Cjw+CCfd2O
	 NuYHXDKfHBbBJvYpbpVm66thlBgt9/3zHN8UJkwmvKjYlA7cHs2bmt5EX5Yv0UlZFJ+O4
	 japVkJGWkNC3pVs3TYVbFrXBxbwn5oALt+Yhni7Bhnkxa2Z7AfQET/S9CBZquNJrr1n+i
	 CncsAeTiQX5w7ldckZouediBBs0pe6mg0aMlpPAXQWlMFfDFWB413Iitv0Tay7CJl9tz0
	 Bq5vq5fD1x6RcbOCUE9DPag4VkQWQGJEDeaq6OnFRtBVGLEG8W1XjsjTxIroEdptSJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jMA4411fbOncGvVgdbALSpkY2FK2Z6+g7lxEAYfC6e0=;
	b=PpxaxkPvDBT6hReRp9a3a6wtXWcf9aMEb47MYHkDSCgJBoCoyPKRTGqivY94mHNZ79NB
	 kwO0VZ2VqBHoXxjqGCpioPVNjO9A16vY+scNRVfFU5DbFokvehPlJbsGJBSBJU3jsrVyQ
	 H4eiF4I2UvfJYBDKFVlxChvcPaDNhLsU91V5HRe1GQ/w0Bgt3ik++3tcXo6Q0xOHUxDgd
	 BXCReCQPrPuzK0P++aPHQh+SS7dv53tk31ZOGrdc8HrboZy8uI4d9h/qa7TtUUovMrCou
	 O4zl7MdU1RpGRFJ5bMI3hQ9+n1M588JaQBnw0wsL5TACGD47lFQ1mndyQQSQdBHoGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dckhw0MC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07607606A31A;
	Mon, 21 Dec 2026 16:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dckhw0MC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E1E1F000D9;
	Mon, 21 Dec 2026 16:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869909;
	bh=jMA4411fbOncGvVgdbALSpkY2FK2Z6+g7lxEAYfC6e0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dckhw0MCVm2UQqFANe+MuVqtFFznNhrGX5hOvkhPfE1zTu75Ohfc1vwJDLyuqoBTg
	 EMEIGvtsxfSTVUzAqxWTHocbmfgDT52pCEf2KNvNcs5y23U/CgKy5TNUD0bG4LIFZ3
	 SpcrlInxearhgHDHOGEyEpIdruzVxvNRxvmv8chk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 179/336] drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
Date: Mon, 21 Dec 2026 16:52:00 +0100
Message-ID: <20261221155107.497899281@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Frank Min <Frank.Min@amd.com>

commit 67211eca7fffc9a2da78d2ba08a69ab2598c8423 upstream.

Reset the GRBM selection before dropping srbm_mutex.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9e74829a28b5ac603fa9376ddaab734c55910813)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -2906,8 +2906,8 @@ static int gfx_v11_0_config_mec_cache_rs
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
@@ -4001,8 +4001,8 @@ static int gfx_v11_0_cp_compute_load_mic
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);


