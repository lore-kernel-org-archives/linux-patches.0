Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435329;
	b=NH14lq4zZ1NFcohPPkXDfQm9uYdD1O+2/a117Q58ZOprXsTWr4yFYfXOR3uQRQCdJROu
	 1Km9NqJ2r758QqVH2lNydlQBPkHhIMTkYSD8Gdx8uUy7jsu3ODNohxg+vZzst1P9bijqw
	 eNBQY330ImjVbyWauzPT1VZLM3+QZrkoYyfbOgUaHsaJdVcWIGcM0frzsoYsK366jvW/u
	 lTSkG4l9msp15iI2XjQp+ktKUKAxoQT6IO4zi27xqvk6da1/XBCgbyUHAGexv4pzdpONd
	 54YR57V9YNDYpBuj93YMJOf5Qglnf/DzK51nXmQsOLH8IvdkFIvpwGIdSbRXUV96bJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oBYPAbC41hksAp1N+7b7CYEOos8qCMe/yxq9Y0vl2mE=;
	b=rLsPXLXtTcefw0B8eN9pm6UWLKj0yWAcBVc40n7KskGhF0GvwgOm1vjC0AGop3GLL4zM
	 PHKlxKNMXPh+xI4q61FbOFLXCr5GAoX/nOcXdzzhCgrpWmuqiylmYvW2X4qF/3CkL1Ytw
	 0fh65yJ3f8qoeKIHzzhFIUHVVfS6sgkJR9XER1iaYw7PGJywABsvb7sp9GI/QA6hMxOmZ
	 //48u+LS44GXklnPs6VTV0Dux3i0FewpmBUjhQWpUiUbbZHgKIkAYk0aoyIXunVUoHZyu
	 gBTwd+mEgzrbxrRE25+6MAWKg4ObG1c89rTsRj/nMAusIFPKc3V3wfTed05k+LksZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PetJKvmi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D57606A31D;
	Wed, 16 Dec 2026 15:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PetJKvmi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F40B1F00936;
	Wed, 16 Dec 2026 15:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435329;
	bh=oBYPAbC41hksAp1N+7b7CYEOos8qCMe/yxq9Y0vl2mE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PetJKvmiRqra+gpwWa+Limcqj7gn1y3Dy4LTR6G2sT7HcPbSHzf1JMCswKa5EjJR4
	 +bRFsxzOrygM+KosyhcwLrNqe7rlYIqIO1iZOp8bg/50QZCZV9z3Q2+i86rNn2Es2B
	 /6pKQ9M+SJCzrqKg6HQ+YcU34j+utJ2nPvqX4Rjg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0613/1124] drm/amdgpu/gfx11: dont enable gfx on pipe1 with tmz
Date: Wed, 16 Dec 2026 15:45:54 +0100
Message-ID: <20261216145357.965764274@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alex Deucher <alexander.deucher@amd.com>

commit 485c30cfc1754eac35684ea8ff6ba9cdb7e22fd4 upstream.

FW doesn't support tmz on pipe one.  Only use pipe 0 if
tmz is enabled.

v2: add check for num_pipe as well

Fixes: fec62b5e1425 ("drm/amdgpu/gfx11: enable gfx pipe1 hardware support")
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a266308cf24ef8d2f35f911029ba356930d8fd9f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1644,7 +1644,8 @@ static int gfx_v11_0_sw_init(struct amdg
 	case IP_VERSION(11, 7, 0):
 	case IP_VERSION(11, 7, 1):
 		adev->gfx.me.num_me = 1;
-		if (adev->gfx.rs64_enable)
+		if (adev->gfx.rs64_enable ||
+		    adev->gmc.tmz_enabled)
 			adev->gfx.me.num_pipe_per_me = 1;
 		else
 			adev->gfx.me.num_pipe_per_me = 2;
@@ -5428,10 +5429,15 @@ static int gfx_v11_0_early_init(struct a
 		adev->gfx.num_compute_rings = 0;
 	} else {
 		/* rs64 only supports one gfx pipe */
-		if (adev->gfx.rs64_enable)
+		if (adev->gfx.rs64_enable) {
 			adev->gfx.num_gfx_rings = 1;
-		else
-			adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
+		} else {
+			/* FW doesn't support TMZ on gfx pipe1 */
+			if (adev->gmc.tmz_enabled)
+				adev->gfx.num_gfx_rings = 1;
+			else
+				adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
+		}
 		adev->gfx.num_compute_rings = min(amdgpu_gfx_get_num_kcq(adev),
 						  AMDGPU_MAX_COMPUTE_RINGS);
 	}


