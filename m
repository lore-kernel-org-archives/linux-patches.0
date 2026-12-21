Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869912;
	b=q/vG96qNGU8KHvN8qZklTWRIlvN61ffhdISyIwJtCApyvl4wZB+jRDmPNax/81DRxuBD
	 lOjpjxxcvblkOwYRN/XNhXqtD29O2hGHrmzVRfYSNUXZM9c3aA97gE+yQqWBoleR8B4jI
	 2gokGS6kqDyMOCaNey/YJqV/eK3bBC/56JCe1dZ7P2mH7oQdqy1yhxS6nIveo7zHR/N7Q
	 qqYcO3xL2zen2WSIQO7GcXvyu6fqDiqZwXNcUnoqX1q2ZCIdAx7AYMdLWk3bqXZcrsCns
	 P5aWVjwIlYZcf4QPHDP5zAnA2mJnOUgWBZoM2E/tfRRd7Zf+oHhJnhHa9Nb9MCc9Exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEkz/yx7szE9xqKQB0IxJccGGKg4qVf560LPbjr2prA=;
	b=xbnY1qk62gvJrJdcZ7ShAiQR9rYV9oFJrnz3t3bFceBj53l2n/fKkttd3s3c+Kl5Csiy
	 LRRTvYEjzDeuHU717umqWi5YBAVTRn/GuJZDYKRJOexapjtHXvMHo5WmBU26/6pHNtPgZ
	 B24XCRhiYq8saLGm9OUiRqAd/1mIG+caULL3dF6qSRGcqmqVOX0+1ipnhqiMg5qeUgR8R
	 hNS0c3Be5xLfsZH0bZAamEIj5FqKYfpqDlsvPZe76tE6JgEgNmRsFrgY3roeUErJ7NoZf
	 WXKOL/cSA3e6gHefFvWSME6vo38ArjJBL5/q0kwj1kczn29XiZJjI04lkxsQ6fmKmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXMtCpPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8F9606A31A;
	Mon, 21 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXMtCpPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D201F000D9;
	Mon, 21 Dec 2026 16:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869912;
	bh=MEkz/yx7szE9xqKQB0IxJccGGKg4qVf560LPbjr2prA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wXMtCpPEue/AQ5mDAYPVX5o0p7KFB7NyQE7tJsafg8GeoI+5yBTSiaFWjkVNz86bq
	 StAsJKG/+AK8pKBizAlfqeGfxIBrSwDvsBgnDCcktFkuOQ+Cjg8A28wfssKrr5d7AP
	 JVr1Vq0R8fAwgKBmC91eVVoLnqgqOK2xqE9B2k8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 180/336] drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
Date: Mon, 21 Dec 2026 16:52:01 +0100
Message-ID: <20261221155107.521102739@linuxfoundation.org>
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

commit f9506fd6caf5712891fbb401f2a57186ca2d3543 upstream.

Reset the GRBM selection before dropping srbm_mutex.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 6c164f839a6984a2c578dfa9132758f2bc5d3c0f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -2894,8 +2894,8 @@ static int gfx_v12_0_cp_compute_load_mic
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 			     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc24_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);


