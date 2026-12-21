Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869006;
	b=2lSwOH7UZ0XIxO2bjc6J1WEllz5nVcmiev8Lw82cvvsTvABcRO7EF29udPFy0Ag2eBm0
	 RGj5/wwcbG0WqDswTlnhMU4b7u6XHNptyGKpwCi3kUZH1OMkOKSa2ulVUF0+e+QYfkl8W
	 FBXE3zs6EcyiqC/DmDTIrDzJoNN6V51namtRHopoW7Lg1nBNhyXBkx/IzlalAzcAeDctp
	 E0znvykJBQOhAcNPa3/B92WvNlXUgBlV1+5T8MzYnxj4TuXx+xfELi9zQ1+a+7T6aZo52
	 1VU7msDTgngSW4OauBHKZwnH+bQXlPQplKMFJ3xmjU47ncFpNMp0ph8kFSwvLJIyCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ma7ctgGzAdvBVEfiUOtX4IgrrOErjfROIWtwi6zrfUg=;
	b=AEKnN2TSKsCq+T+kD44UStv0ZBuJo5+lZR47n8QfopvyabH9kRCSQ+HsjGOEZoqBWz9u
	 tnjQH/Jr5V3R/NY60MrL78xvZJBBk5Fqs81UvWjfZ0gptTtilkISzfaKyluD7Pqz77RDs
	 /oR8zjWL7xSwA6bV2gmrcrN/cSxaBXo3fJDaF8DHq4+wuOSTTbmBlynzuKITgqEK2zq3P
	 oOSIwnUb3939Jb+Xudvn/Jh/qifsTDrnnFVoDtrdLH4g1Yj0/Y0TOaeNjgunYcFNybSPf
	 ptVdK6LDrOdYULiJc3YjSRZF7UABoS/cpU+hohjjGjvZsqvGTv8RMSFH/8vKEwB6U+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H6sYsnvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBBE606A31A;
	Mon, 21 Dec 2026 16:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H6sYsnvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33D21F000D9;
	Mon, 21 Dec 2026 16:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869006;
	bh=ma7ctgGzAdvBVEfiUOtX4IgrrOErjfROIWtwi6zrfUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H6sYsnviZ6ssJyIGdieUGpQYzTPsf+7it14vcPXaNMB4Ip2cZ6IbCeW84+6GqRslE
	 cUu9GUIc9V0WRa2fOkqiPNeIB7lg4umm60YzcWUzaWpCXh7o6M5BulGS97uL4GSyKe
	 adADk+8xx6mUDnXdfie/7dkFxPxNnjzqC0omAkhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 179/359] drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading
Date: Mon, 21 Dec 2026 16:51:19 +0100
Message-ID: <20261221155110.230018018@linuxfoundation.org>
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

commit 03e2edcf20c71a29a856c72a49f52442758527d0 upstream.

Reset the GRBM selection before dropping srbm_mutex.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ec54fef548ddd169fa1aba8b3b1d04e4a398ed37)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2316,8 +2316,8 @@ static int gfx_v12_1_xcc_cp_compute_load
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_CPC_IC_BASE_HI,
 				upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc_v1_0_grbm_select(adev, 0, 0, 0, 0, GET_INST(GC, xcc_id));
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_MEC_DC_OP_CNTL);


