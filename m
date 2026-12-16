Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441790;
	b=nkC0/tq13eG863nzMbmvwTREzQ+tgxli6xRswKi7i0kFk8QQQ+iGaMzkdnAbH4Iu/feh
	 63g72kt4lxSoPw5gjYzICHCmyTyGjXCSpGKUFXkh4bcwZXeJfuKIr5EQk0Rlj4aBVmnPp
	 ojPqBBKc9R8l8hIZldSw7v4IMA7O5FUL76RR/4fDCtcBTs+n4TZL+j4eQ69KpF+jWGYXf
	 tJR/JF7gT7wkdUiUDDRZ9TerALV5kOyD5fQo4fzKGITvJjw+i/rlUJoaIiWRlIasrz09b
	 pofsvq6kfGPDPLevgt1TORaQxvdM9nDDQ+nrHwybosgJRN/Yhv72THJSqzjBXP+IFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vm0KKx8ySO8WOupNP9Mdk4zgR4beBOjgXVWs+2omRJU=;
	b=Pzp3wG6+SHIpcVozWudY7zsFlkZ09kuD8ws1HWTgU0xig9IutDcuSaL0WaiJtzVPY50Z
	 puJRH3v/jZnOv4OkqebixBe7z8uN+7j4Z0OkZ49l1PUH2aW3OMNyByKMd20uVDNyAU5kJ
	 kDHWQlm731ul3OkS4GKa05YqCXmTbZjyC/h8pMGavN5wXeNXjHorsbfMh01zL8j2jcQ+X
	 L5nJVwWQD0jLf5jrp9AyhllhWWpsFBH3B0WlsphKeYTMTOANB85meJQKB2VLkFdTCitdI
	 Y3+nSkxMM7MdA+GyW1r4T0S9LWgdagB+//C5OFkU5poIHJYn+z42W5f9u98m3XMoAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxxHNRsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75941606A31D;
	Wed, 16 Dec 2026 17:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxxHNRsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9CF11F01562;
	Wed, 16 Dec 2026 17:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441790;
	bh=vm0KKx8ySO8WOupNP9Mdk4zgR4beBOjgXVWs+2omRJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jxxHNRsUpQMqoL83NWXXTTfKr31zddyyT4kIQWUcJ7MUiP2SdaZYex6h3WFF2sPdI
	 hebuQB193TDli6N78z3cIX6rn9ToNcdmXeQMc0oEPs4myqw3Jip52nbTKg9+p7OKGU
	 dZBR0M6WqF3TeJlNostaW8ULriSGG+XYsS6EKofo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.12 512/747] drm/msm/a6xx: Fix GMU shutdown idle check
Date: Wed, 16 Dec 2026 15:49:42 +0100
Message-ID: <20261216145319.719966897@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -1164,8 +1164,8 @@ static void a6xx_gmu_shutdown(struct a6x
 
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
@@ -187,6 +187,7 @@ xsi:schemaLocation="https://gitlab.freed
 	<reg32 offset="0x930b" name="GPU_GMU_AO_GMU_CGC_HYST_CNTL"/>
 	<reg32 offset="0x930c" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS">
 		<bitfield name = "GPUBUSYIGNAHB" pos="23" type="boolean"/>
+		<bitfield name = "CXGXCPUBUSYIGNAHB" pos="30" type="boolean"/>
 	</reg32>
 	<reg32 offset="0x930d" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS2"/>
 	<reg32 offset="0x930e" name="GPU_GMU_AO_GPU_CX_BUSY_MASK"/>


