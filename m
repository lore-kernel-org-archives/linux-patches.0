Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868893;
	b=nRA4+bHWB2fYQH6o+Fzdr2dcugR0kjXe7vBHWexJieAlfKpROjrcke8NTcvN0HA77iuM
	 ZjiW3NB/BonVhWXwoEFgQJnMTNH0ZiVde0KR7FOg3jz3FsFTWxAGYLmErqz9DQasMt3Jl
	 sL/Q78e5F5X6BJ456YZ+6WXKjdOg8jOyvSdaTJB3x4ctCz6Uk4gA7TR9211yVpjJM80KB
	 eIkKAXxeYHEZpEaQTB6r8DuHHUjJU6EVa1nv62MDg9uqAd6eyqapdZ/oqNt5MuFOtxPHX
	 CrgvFhvFZIaT6PECmVvvPyYnqRVb8ARRrFbnwUPGNI57NI3wzuyz7yjkAq2XThJlY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7EIt3ES44HgTRHcPLb3fcxnuJbOfcxi7O/fHak/VOXo=;
	b=eZADEXzLd2qzidNO+7Q/UKpVL9u1uYQFmuaMrL4zGMCdSFL++mIVFzBaV6JIYul4Tedx
	 MKKGYKL8uQBk5QiMiuC+kBg1+jvXbpiKMXopajRh9lIGIK2TlkdIzZTxsNiGsvSgM10de
	 yAFYVqO7YvuQWGn52MVG+kT+AtRc4mSXl2iBzboHX4FcV8jvATmWU18K8bYOflsm7LEwt
	 bBF5T+RNkpE3HtG4sCtVJuDS0mhVNq/vBGzWmPGn4S/m1B+un1uAyqyU7lBuQ3fe+vGoe
	 gHaOMck3P254jL0jvMwmtN2AvIB0e+efy+AD5vSSv6YMlskKS4ZLrTH+y5fgyLDiU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OxpJQXCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7DC606A31A;
	Mon, 21 Dec 2026 16:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OxpJQXCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E651F000D9;
	Mon, 21 Dec 2026 16:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868893;
	bh=7EIt3ES44HgTRHcPLb3fcxnuJbOfcxi7O/fHak/VOXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OxpJQXCOeI8QpQeE7vLvg/Xp5huoe25yly6jnSy4we/OJ94nZC3O8wrHhLyRTcuND
	 WfP12l8seXBqG/g0SRpSn8EcUswEvML2lEAQfqrYDrRlNVX6IynVpOipKwZjLpPB2J
	 aBBCfLwF5UPGMs77zXbsb81EDWaOq320ohWuBeAo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Min <Frank.Min@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 180/359] drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
Date: Mon, 21 Dec 2026 16:51:20 +0100
Message-ID: <20261221155110.253158361@linuxfoundation.org>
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
@@ -2928,8 +2928,8 @@ static int gfx_v12_0_cp_compute_load_mic
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 			     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc24_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);


