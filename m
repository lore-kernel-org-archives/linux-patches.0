Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439096;
	b=MI/yCBwJtQrNqbY8a4j6c2qgI5RhDrjLLeqi16Ry14fKQflrGDHnTL5UmWI5T22KB4SL
	 mr4BZeTspRsbH6csn51VsT7J6rLoE5ArQ8HjTnaPIeIws0bFLPBwzz3ChDw3mM41D8CaK
	 O0x98ipt1B28UggJijHhpsb76frlRG8v7CHMnww8Q+p/irQo6Ig4jg1z/1nLGtmEvRYhP
	 eEFq6u8jg1bFDeKQt4pP3RYLZNlIgAX7VMI1wH2EGVUjuUeViUrc/fyi3U5vzXteXvz2e
	 UYFbZjjOjh1dN1eeI5sYpKwrkK598aC55r2GhEF0fuqFXfmkSVrOHNXr2FeWS4zezQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/3wqcO9GZSoQMQJJ9eLDnzAPZ9gzOqtc2Qx/bD27TRc=;
	b=Wn6vIr2gqUlEwz1AsTeCGmQTjmn+iLQJQEDz4qBbuiM8PHBC8g0a7UjMYEpUP6KwRZm+
	 LGczoMG0k8qGd6wxhOaIDg9lOZhvHv64lWrLa/KYjHA3kEA+J6hFWQgqeMSFAkwHFUIC4
	 nBsm5pfCvzGD2MIqqtHLjHj3zOVwfPjfhiJEiKw7DcxJlYDQIJS7mNgXuVntQpeHZgmn2
	 MOdjseS0p6JQ600jbPb1rN9mzYuA2DCyS0moqoA4yhZ9oakDnbZ56LAK51QTOCGV1iaG6
	 nRv/rcup85VdF+hiaVya4pwfiYaIOuwmECCq8GFCnokjmxX/U8rHt2X6vS3hXBTPQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYA6NIzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B443606A31D;
	Wed, 16 Dec 2026 16:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYA6NIzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7B91F00936;
	Wed, 16 Dec 2026 16:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439095;
	bh=/3wqcO9GZSoQMQJJ9eLDnzAPZ9gzOqtc2Qx/bD27TRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYA6NIzt2GBVpzLfyNZpHKuQ+Sr1tqDyGQ/Wbc9LU/w3d69JhMNbfWwzNpklqGunO
	 5gDa7r214bf8yin6j+nCZJNZdDwVquVQ0xqmOZppj3hll/aQeSITq9e8n7WhZ2LV/0
	 h2WGWzb+Pev36sobH5WvTvzkbkSO/EYRPnaNmiwc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.18 576/986] drm/msm/a6xx: Fix GMU shutdown idle check
Date: Wed, 16 Dec 2026 15:47:15 +0100
Message-ID: <20261216145342.709039655@linuxfoundation.org>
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

commit 575c09d24b6b3759c4a15e6130788ac3dd7ca509 upstream.

GPUBUSYIGNAHB only indicates GPU hardware busy status and does not cover
the whole GPU subsystem. Use CXGXCPUBUSYIGNAHB instead so GMU shutdown
waits until CX/GX/CPU busy activity is cleared.

Also, increase the timeout to 100ms to match the downstream driver.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762793/
Message-ID: <20261024-assorted-fixes-oct-v1-2-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c             |    4 ++--
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml |    1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1237,8 +1237,8 @@ static void a6xx_gmu_shutdown(struct a6x
 
 	ret = gmu_poll_timeout(gmu,
 		REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS, val,
-		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB),
-		100, 10000);
+		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB),
+		100, 100000);
 
 	/*
 	 * Let the user know we failed to slumber but don't worry too
--- a/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
+++ b/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
@@ -197,6 +197,7 @@ xsi:schemaLocation="https://gitlab.freed
 	<reg32 offset="0x23b0b" name="GPU_GMU_AO_GMU_CGC_HYST_CNTL"/>
 	<reg32 offset="0x23b0c" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS">
 		<bitfield name = "GPUBUSYIGNAHB" pos="23" type="boolean"/>
+		<bitfield name = "CXGXCPUBUSYIGNAHB" pos="30" type="boolean"/>
 	</reg32>
 	<reg32 offset="0x23b0d" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS2"/>
 	<reg32 offset="0x23b0e" name="GPU_GMU_AO_GPU_CX_BUSY_MASK"/>


