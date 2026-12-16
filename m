Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435251;
	b=uJ+ujSE1HJvXqJN5Hgk3cEdIFRrJxMT3Vuly2286IFbchnLNX7udothUDZcq2B6ZKI1j
	 P0bOU8O6sR3SRw+Ri5+o77zXIhemGGf3RuhL2PrYEGKovY32RoX8Ba1Do5Hbmeo8o0knb
	 CgBePvdSq005NGcsPkWkQPd9f+d5vfX1rLmGOmCTknyTy5PWzd0KvGjLPyHXMoJ1JEYcR
	 ZlXxKwbLY4n9ar4pfXdqA43pI/35YQ+gMQVJpLxREpSS9iR8x5augs9vaE9CLzeRV6x7K
	 IALYSLiKk7dbA2az98TzmIhlYdpn/MI/HlmUbzh+o+MPtGnvFFwwWTzqe2fPFU4Kvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mjKKUOqgOZ02ZP8Mei5eS3otNIq9bXSoYtomN+FlY8E=;
	b=ot9acJWYLpOB2EvdvBim9zmuY3YCPjk+m/KJQn/GTKPE5GLTG0m0/UzLZD+yc19Mot9d
	 2afFytfSgIL16szs2aKNAxI9Jk5CsSqDsMomlD9k/1iD6NYQTZ2ALI4XVKRlKsorrc8Qw
	 8wlM3sgBFru+F4fmGl+A8eZp8UwWoLu+TZ/z5C5dzh+fO5abpwIf2eJ50H+xsHlkcw51P
	 vLsRiI+BEz+lLXXlyU3OpchHCp7nzl/nSEayFViOkmkqin6zoYm9xgOs9mgVVUBe6LBES
	 DXWvOAylgnUi/yDW4fne0mTpMZmPM/EOcJnN6YaF1xBIBlBNAqh+p8tBL4gimSyiEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=par8tbf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F05606A31D;
	Wed, 16 Dec 2026 15:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=par8tbf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A7E1F00936;
	Wed, 16 Dec 2026 15:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435251;
	bh=mjKKUOqgOZ02ZP8Mei5eS3otNIq9bXSoYtomN+FlY8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=par8tbf+X1XVQ8rvAWXQ470PbscUKE2y0/hlGQGuV54BS9O4FKsUohG6OiNPZ4aNG
	 SF4NlmF35Bs/pj/SExvIl9kkNqWlGyA3gqUitY1rslTL8HhRVcFn8XPEsut9ZVtohK
	 Q+a1+9QW+N4jn4t1qfnge6YwkHrPUeeG4ON4GeJ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prike Liang <Prike.Liang@amd.com>,
	=?UTF-8?q?Jakub=20Oko=C5=84ski?= <jakub@okonski.org>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0633/1124] drm/amdgpu: allow dispatch tunneling on GFX12
Date: Wed, 16 Dec 2026 15:46:14 +0100
Message-ID: <20261216145358.485453715@linuxfoundation.org>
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

commit 12ea70c744ec2a415dc1201ddfc2f92f34ba8905 upstream.

Was implemented for older gfx generations, but got missed
on gfx12.

Reviewed-by: Prike Liang <Prike.Liang@amd.com>
Suggested-by: Jakub Okoński <jakub@okonski.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 97415bca345d1eff5c683ed4fcbefb0bb8355d17)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3248,7 +3248,8 @@ static int gfx_v12_0_compute_mqd_init(st
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, RPTR_BLOCK_SIZE,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 1);
-	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH,
+			    prop->allow_tunneling);
 	if (prop->kernel_queue) {
 		tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 		tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);


