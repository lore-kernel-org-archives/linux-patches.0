Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382221;
	b=GtyzzY4tXkRClnQSsHBZVynIiL5sWjVcMF4pohm+/vIfFcnT3KnGMYgRPWgljZbM8R0y
	 JPKI8MD8Wjvr/EAkZCe3KFadZBeU0tMZkHDf7dC3WR0q/D+cv8pf+7wQ5WUKj5bAt6KKu
	 DFBcsxLSp3VkWqi4KWdPthTjeWdTyuQzFQLl4isMt2YQFe4RNM34p7gdIuVSuJki8j9kX
	 QPOmtiCKEX8E67aWDB8g15/ssCMphAlmlkz6aMid5YeT0KaMlz5HWrA/L6jWYvzz2SRbr
	 /Sdfp/T7jKSZ7jzq5uoluiptmnDUb+KVKJ2k0U/P2ZB5ciVZQ0LZlLU/crp1x38ceLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=veDGeJ8uoIyjuuUiqV6SEIa0evseHwr3swWnJfwAwEo=;
	b=3R/3pTugQ6JIkzkH9T4KU+nv14KG2kOcngV/0rSnJ4K521B48VWiE882TdqHRR4l9S3m
	 FvimSS/tJr86SM6P48PxAkplxV+R4OfImvmuCw8iFaU4Neucanmk/ZFkyXZq2MTVGQhzq
	 O+sz1FMnVNjNTBjsEaGjSG9H8HRGEgQ70EXHhl3rSQNcYtxBAHHVhlvg+xBQKGWa6itQL
	 nkvwUWQW+U3OI0p1KD7CtybXFYUE9FvNZmZ/1SqODdOtgaeleIGZ7O1UlyT+DFMbBp1Zi
	 Ft/mbSk0XrxMoDnYuLKlVolpL7i0ohVHAilWlH6WQBzdCFHy7L01bavzPES5mIpfmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CLKW4pKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2255D606A322;
	Fri,  4 Dec 2026 11:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CLKW4pKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90CCB1F000CE;
	Fri,  4 Dec 2026 11:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382221;
	bh=veDGeJ8uoIyjuuUiqV6SEIa0evseHwr3swWnJfwAwEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CLKW4pKk55GHP1MYX76a3R2+BNkhoEqBVsmjFTwyEAeygC/WoXpJOAxNrmtN6i9xY
	 oOiZeGuabcBZUOTiFGjFl/ds1pXFGfPZ+T4Haq0s6L/Xf41mk15S7QvkD2ykoiJWIW
	 OZ0kPyqiRkwFY/c4s55w5E5qCzVtEEVQssV60V+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Erhan Bilgili <erhan.bilgili@gmail.com>
Subject: [PATCH 6.18 358/703] drm/amdgpu: Fix UserQ slot availability checks
Date: Fri,  4 Dec 2026 19:04:17 +0900
Message-ID: <20261204100637.334844434@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Erhan Bilgili <erhan.bilgili@gmail.com>

commit cfb11282e0fbf5bd06e3f329f56dddc93e749679 upstream.

The compute and DMA queries check each other's disable_uq flags.
When the flags differ, this can hide available slots or report slots
for disabled UserQs.

Check gfx.disable_uq for compute and sdma.disable_uq for DMA.

Fixes: 78d0a27ae0e2 ("drm/amdgpu: Add user queue instance count in HW IP info")
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Erhan Bilgili <erhan.bilgili@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ed4f6b1f8848ad8890fd188da6b2ddfdd538a036)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -432,7 +432,7 @@ static int amdgpu_hw_ip_info(struct amdg
 			    !adev->gfx.compute_ring[i].no_user_submission)
 				++num_rings;
 
-		if (!adev->sdma.disable_uq) {
+		if (!adev->gfx.disable_uq) {
 			for (i = 0; i < AMDGPU_MES_MAX_COMPUTE_PIPES; i++)
 				num_slots += hweight32(adev->mes.compute_hqd_mask[i]);
 		}
@@ -447,7 +447,7 @@ static int amdgpu_hw_ip_info(struct amdg
 			    !adev->sdma.instance[i].ring.no_user_submission)
 				++num_rings;
 
-		if (!adev->gfx.disable_uq) {
+		if (!adev->sdma.disable_uq) {
 			for (i = 0; i < AMDGPU_MES_MAX_SDMA_PIPES; i++)
 				num_slots += hweight32(adev->mes.sdma_hqd_mask[i]);
 		}


