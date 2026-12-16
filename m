Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435379;
	b=oufZ0r8ku5eY+Nww73+kOzznr/1r40Rm6eFgY+TsEV3o10dnQOX/ByE+xIxd5zFCzKZ3
	 gsDoyeyyfZcf6/oG/75h1vvz15aLNbDLWKnd+KmlWX9BAOrYN3VkYcwvrsqEt4LigdrUx
	 51dAWTk8BENZOK5L/X5FDYqXkQzwaLXuUzr0mMpJqJtTOISBnf6sy7YQHknq10Uwl86cX
	 mEAVvnZ+6uwK2DHoZgIG0uAF0UMvVidM783rc/Pguolks3Xv7PhvMIIPFPFh4kmecN4mb
	 A+DXqKaRgNaVCVzYryTYaTDJfW4QsC4kgBZ+gdbyHPhiTm8ol/e22OJdX46O70glROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jZy1j5iugPguF5GRh0Pi9hmp6rV2xoxNvvGwR20sMmA=;
	b=haMZRUALnczPYyUuQhQNN3azplX6zjZdosJEyhUPqiphqN36AdPJz6UAwaws4K58AMn0
	 RFuQreaeCttYUyhs67Dq7GnbYrgABLIlJw0H4uwFBLTX4oH3a/02Hi4Vs+SWfz2g4RA1n
	 ezDVwRO9cWrtABtZZdCJHrCQz2iF6zflkspDHBkjqgHtO6RClRPUfJ8inlY0Kjjug5TYO
	 D1tsM2lIkn2NbWQ3XOFPl8jMyjX7Z4uUffPzP/KX6A6IeJgGhaBcNId6Kf0GnfhAv1mcr
	 vYkm4VxYQb1BGjSqChjbyc1EU0T5UWbZTsUptVe88veSQdH73kH/CpXkbb1SCdmCeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kf3iOM3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C652606A324;
	Wed, 16 Dec 2026 15:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kf3iOM3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5C61F01565;
	Wed, 16 Dec 2026 15:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435379;
	bh=jZy1j5iugPguF5GRh0Pi9hmp6rV2xoxNvvGwR20sMmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kf3iOM3FBsoElItZ9UtXEsk4GI7cldO5IdjxEsR78zHJ+5t7Bah3a/BjOeq/M537a
	 t9c1Zn6HHhhQs6LzR8Ikukio6ASKwPaIuU+GdMvw6scLjnXP1NgkqeBQ6s2LS0ALb+
	 O0qtK+jH81PBs4epMNFzLs38sR7s8eGd5xTVyhC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 7.3 0679/1124] drm/msm/a6xx: Fix GMU shutdown idle check
Date: Wed, 16 Dec 2026 15:47:00 +0100
Message-ID: <20261216145359.736081440@linuxfoundation.org>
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
@@ -1448,8 +1448,8 @@ static void a6xx_gmu_shutdown(struct a6x
 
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
@@ -224,6 +224,7 @@ xsi:schemaLocation="https://gitlab.freed
 	<reg32 offset="0x23b0b" name="GPU_GMU_AO_GMU_CGC_HYST_CNTL"/>
 	<reg32 offset="0x23b0c" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS">
 		<bitfield name = "GPUBUSYIGNAHB" pos="23" type="boolean"/>
+		<bitfield name = "CXGXCPUBUSYIGNAHB" pos="30" type="boolean"/>
 	</reg32>
 	<reg32 offset="0x23b0d" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS2"/>
 	<reg32 offset="0x23b0e" name="GPU_GMU_AO_GPU_CX_BUSY_MASK"/>


