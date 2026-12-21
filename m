Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869001;
	b=NgfZmGde+wgbpFKG7ugLLuwSkT0uTc5LBqxQeQmFOcW5fKLfMDj7RScNvAMdXB5LC7vv
	 2YQ/OjJbZsAcK2VCzPqX0BIBEAu3uAZ2fYhy9ojyyyvNmq7NJei/0xD3/aDlef+pSbZ9V
	 qafWygas8fCOv/XMU6XwTwFURYgCzq4RKAuughAtewc1rvd6lJGCLABUk/n5OSDa6ufjh
	 mOOCV9MbNVcQZ2zsPLgWCM3yNqPRnDQS4lYN5rI4lP/eSTlwzXEreFh4fw/VnGsH2ph8T
	 lSwGLiVMqQOYAO2xrzOPoYfEbVqk9ftbtPy6aVyf2BaG7n8lH7mxmbVLTD9lYJjJCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NLdVd9yykU3jSzNADudvPLaQS5D1Qjack6NIep1sGlY=;
	b=0fZ7tdr3KD114Wl7c0vBHIZP5CYAjf0dox05DPIyusLOT3ZzwwJTL25sATxBdD5ApkFX
	 XDvMIPKkF+/+sAHULTruKujDF5o/Jr+4Z/fZ3/mdyVJ+TfO0J/xexb2Oe3OgyWXzrQkbO
	 52ApFS8oVLWHhsffPS/mzetET3nUZhvGSzNXEtzRlMHzyWTBEflLeHRr7PR7rhliyP0aP
	 b1KQMpm1w2zA91Ro94O30I3kZkdKq/l982+l9bvUB1hI8+2h1bYq9IbTMn9DoCQ9uT0YN
	 0YVT5gpazugD+B1pDRPXBl86jCy+CGdVXYcH99kKY51mojEUQyblB22UwKqp83N61eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPwGiXlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F95B606A33B;
	Mon, 21 Dec 2026 16:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPwGiXlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6E51F000D9;
	Mon, 21 Dec 2026 16:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869001;
	bh=NLdVd9yykU3jSzNADudvPLaQS5D1Qjack6NIep1sGlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yPwGiXlwdnw86VWPsw2DQkZmo8i5E8+itLIUjjsr2qZl45Cil0rv/lUfJ5QePeJXB
	 /lRdqy1y7zfcPs/7S3NF9qj4UMdLs5LjRWvog9d7fzNoKjK8i7ReqAHnt+ARoR0x41
	 NPLX0DrU+W2RHLepO1UprIKHNhQvpiLyTwaYERAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 177/359] drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
Date: Mon, 21 Dec 2026 16:51:17 +0100
Message-ID: <20261221155110.182955619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -2990,8 +2990,8 @@ static int gfx_v11_0_config_mec_cache_rs
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
@@ -4089,8 +4089,8 @@ static int gfx_v11_0_cp_compute_load_mic
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);


