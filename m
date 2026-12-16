Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436534;
	b=fdVaK3mPZK2r2a6d8NDSI4c1s0ESAHgaTWVaOPN1nGsr+tu7qp7No/7eawoGj0d4Jf6i
	 G/zbrL3WR7N2IoSWt2m4qGrNqo+qNYJ2B+NnISHaeIn3yMT/s1/kiHkPAmzfO0ZZtlNmz
	 H98AH5jLw/w6Vn0qO+Tcv3idtOjEWkdCap1defJEAvF4QR/ySFc+ljbehka1x+z9JBUZN
	 WRXtECCJaI7U6GPfENBvbP6a8tm6InF72OFQnH1mMx3uEHjVvl6D0+kz4W95vwIVJ8tYW
	 B1mvol8arkAlv5bgSuCuWrBqPwD3GBJgK0GcX7qZ5er6pV+EEtAVikSzf1sK45+fYDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=li1EWBdI5a25gUpM9B1Pl0TgfBvm7XdP4XQ9UyLZ4P0=;
	b=jsNc5ydwyYH8/OsxaSS4Q4N4n5cKqs4usp3gjOcRYP2PnY+kCHn2l8TnFOpa9iUH1iTe
	 Z2vEI5fdve9LS0NcbyixxJqPTNyDhQZG2J+/gIDtQ50S3i25lajgrS/EwxXRkw+cDheDE
	 x3N6jbddeCETQnbGyDZFnitjwn49+T5Az317R44EwISEN/2BmJq/KrFX9ACEQMdayT/PW
	 CoY6AHdqlIn0KHD9qWFVZuXUvEmYPNMuRnHggVVo8u1/BA5yf5KgXDA8A2JA3t0UWyzqf
	 MjGToFH4Kf4xzwwhkzk/kkaGJwoHXNKenk/2pkJ7p9pqZC66IZSC4UKhX7MIgJJfr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxrR1K1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C53606A682;
	Wed, 16 Dec 2026 15:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxrR1K1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1191F00936;
	Wed, 16 Dec 2026 15:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436534;
	bh=li1EWBdI5a25gUpM9B1Pl0TgfBvm7XdP4XQ9UyLZ4P0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxrR1K1c6pSNw5EJHpcbX2qSuHr9e88Me5XlofGAlwSWdR8zdB3ACvoh6c4iMOU/u
	 GnJbYzOKob1E8XEJqIA4vwBEBiciUTl9wvDjfx+R8GPxdhkSKdLE/p3+VDopwhOpk7
	 9oAwSfuHqz1K17Ss6Y4m3MBlrN9Lu0wwqv2O4x54=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shiwu Zhang <shiwu.zhang@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1090/1124] drm/amdgpu: retire rb settings from gfx v12.1.0
Date: Wed, 16 Dec 2026 15:53:51 +0100
Message-ID: <20261216145410.134725780@linuxfoundation.org>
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

From: Shiwu Zhang <shiwu.zhang@amd.com>

[ Upstream commit 188edb8a6243f47fbdd4caae7fb80b0457ebaaa1 ]

Use the default all zero settings.

Signed-off-by: Shiwu Zhang <shiwu.zhang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c |   56 ---------------------------------
 1 file changed, 56 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1649,61 +1649,6 @@ static u32 gfx_v12_1_get_sa_active_bitma
 	return sa_mask & (~(gc_disabled_sa_mask | gc_user_disabled_sa_mask));
 }
 
-static u32 gfx_v12_1_get_rb_active_bitmap(struct amdgpu_device *adev,
-					  int xcc_id)
-{
-	u32 gc_disabled_rb_mask, gc_user_disabled_rb_mask;
-	u32 rb_mask;
-
-	gc_disabled_rb_mask = RREG32_SOC15(GC, GET_INST(GC, xcc_id),
-					   regCC_RB_BACKEND_DISABLE);
-	gc_disabled_rb_mask = REG_GET_FIELD(gc_disabled_rb_mask,
-					    CC_RB_BACKEND_DISABLE,
-					    BACKEND_DISABLE);
-	gc_user_disabled_rb_mask = RREG32_SOC15(GC, GET_INST(GC, xcc_id),
-						regGC_USER_RB_BACKEND_DISABLE);
-	gc_user_disabled_rb_mask = REG_GET_FIELD(gc_user_disabled_rb_mask,
-						 GC_USER_RB_BACKEND_DISABLE,
-						 BACKEND_DISABLE);
-	rb_mask = amdgpu_gfx_create_bitmask(adev->gfx.config.max_backends_per_se *
-					    adev->gfx.config.max_shader_engines);
-
-	return rb_mask & (~(gc_disabled_rb_mask | gc_user_disabled_rb_mask));
-}
-
-static void gfx_v12_1_setup_rb(struct amdgpu_device *adev)
-{
-	u32 rb_bitmap_width_per_sa;
-	u32 max_sa;
-	u32 active_sa_bitmap;
-	u32 global_active_rb_bitmap;
-	u32 active_rb_bitmap = 0;
-	u32 i;
-	int xcc_id;
-
-	for (xcc_id = 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++) {
-		/* query sa bitmap from SA_UNIT_DISABLE registers */
-		active_sa_bitmap = gfx_v12_1_get_sa_active_bitmap(adev, xcc_id);
-		/* query rb bitmap from RB_BACKEND_DISABLE registers */
-		global_active_rb_bitmap = gfx_v12_1_get_rb_active_bitmap(adev, xcc_id);
-
-		/* generate active rb bitmap according to active sa bitmap */
-		max_sa = adev->gfx.config.max_shader_engines *
-			 adev->gfx.config.max_sh_per_se;
-		rb_bitmap_width_per_sa = adev->gfx.config.max_backends_per_se /
-					 adev->gfx.config.max_sh_per_se;
-		for (i = 0; i < max_sa; i++) {
-			if (active_sa_bitmap & (1 << i))
-				active_rb_bitmap |= (0x3 << (i * rb_bitmap_width_per_sa));
-		}
-
-		active_rb_bitmap |= global_active_rb_bitmap;
-	}
-
-	adev->gfx.config.backend_enable_mask = active_rb_bitmap;
-	adev->gfx.config.num_rbs = hweight32(active_rb_bitmap);
-}
-
 static void gfx_v12_1_xcc_init_compute_vmid(struct amdgpu_device *adev,
 					    int xcc_id)
 {
@@ -1801,7 +1746,6 @@ static void gfx_v12_1_constants_init(str
 
 	num_xcc = NUM_XCC(adev->gfx.xcc_mask);
 
-	gfx_v12_1_setup_rb(adev);
 	gfx_v12_1_get_cu_info(adev, &adev->gfx.cu_info);
 	gfx_v12_1_get_tcc_info(adev);
 	adev->gfx.config.pa_sc_tile_steering_override = 0;


