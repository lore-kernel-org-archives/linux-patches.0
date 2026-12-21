Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869004;
	b=y6C2Kn9a5EO20vjhR2YJmLRriAAcNFJeEZmgaBj8EpUX76MdLXAuMEW9/DaOXfuTiLOH
	 VHjn5PmpFHfdPIt2nva/dYmPBGoWXZGLsR6o3BFWJXwNM+o/ncuHINp1yH7n7azhbQiQK
	 RS6nG2yrVZmcrLeFyOYc5UOTX31BvwFNB27S4eNVl5iXBuNjKBUL2I/qOq5QymLdzyt6P
	 ADa8rQDdpbSJu7B0ExfHAMvUf2YlOriLv1h0he1j/8W21NkXTASBia/VnDN5fe+Toogt6
	 kp9idpwJwk3GCbWJWYxWKrcmvDpf/+aJzqd4OJvuWdoODXsKRCVnGPfIWyJWdFkGhug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WtvvGERdrS3WKzURKtvtEImmkA1A/O9qR1N9vVip40w=;
	b=fy5Jg0zKQflWamF7gPlXpQ9BJNeagyf1iBWdAHfD2d5bHSYUmUKNu30pPkIaDhT+11Pq
	 ffzXQxxWvUDUNsWsboxRYEIwuCuqC71kMKWzINfKrZCG1gBZIl09ZJGDD96oxjMwZJpdF
	 XJu2VJwrJtlVbCPs0WA9GZhWjw6b5cl17JbPuBJTvdm5Jvc8j4OuAegRTFLy4onhYeOXd
	 cX/HzHZegI09SC/WBiIYkSRcRHGp19mUkLmhHMOlZX/tDDRp8FVM6a0/pVLIXzF6dmgbx
	 7JGz7dUrLFbW4lheQnXVl626gpnzwA94NTNvWnNdckYRrKNA6vbLxER+6hXaf6x93hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MfdyZYMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFC9606A333;
	Mon, 21 Dec 2026 16:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MfdyZYMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E11F1F000D9;
	Mon, 21 Dec 2026 16:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869003;
	bh=WtvvGERdrS3WKzURKtvtEImmkA1A/O9qR1N9vVip40w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MfdyZYMcy7SIAvaydgEdnIHnMELetXB1RV6EvT6PCtkEbxwGgxL4bigA4CsLTT8FZ
	 ZI+rtXcCF4/k8HXOzhm8rYU7RHALVmve/6Ulsj2Wu86Yf1+RFz03t9WMMPjSwxzsZG
	 IGceWT39Q4ck976wGeNhhFQA2JTElI58G7uVMNqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 178/359] drm/amdgpu/gfx11: disable gfx pipe1 support
Date: Mon, 21 Dec 2026 16:51:18 +0100
Message-ID: <20261221155110.206675502@linuxfoundation.org>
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

From: Alex Deucher <alexander.deucher@amd.com>

commit 8125240b6d69c975c3112c56f1c4704215c4f19b upstream.

Several users have reported problems with pipe1. Since
other OSes don't use pipe1, best to align with them as well.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6107
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6241
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6220
Fixes: fec62b5e1425 ("drm/amdgpu/gfx11: enable gfx pipe1 hardware support")
Reviewed-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 643b8e3b5b45eaef5487cc9fb4b9c6224edf51af)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |   19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -51,7 +51,7 @@
 #include "mes_userqueue.h"
 #include "amdgpu_userq_fence.h"
 
-#define GFX11_NUM_GFX_RINGS		2
+#define GFX11_NUM_GFX_RINGS		1
 #define GFX11_MEC_HPD_SIZE	2048
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
@@ -1644,11 +1644,7 @@ static int gfx_v11_0_sw_init(struct amdg
 	case IP_VERSION(11, 7, 0):
 	case IP_VERSION(11, 7, 1):
 		adev->gfx.me.num_me = 1;
-		if (adev->gfx.rs64_enable ||
-		    adev->gmc.tmz_enabled)
-			adev->gfx.me.num_pipe_per_me = 1;
-		else
-			adev->gfx.me.num_pipe_per_me = 2;
+		adev->gfx.me.num_pipe_per_me = 1;
 		adev->gfx.me.num_queue_per_pipe = 2;
 		adev->gfx.mec.num_mec = 1;
 		adev->gfx.mec.num_pipe_per_mec = 4;
@@ -5428,16 +5424,7 @@ static int gfx_v11_0_early_init(struct a
 		adev->gfx.num_gfx_rings = 1;
 		adev->gfx.num_compute_rings = 0;
 	} else {
-		/* rs64 only supports one gfx pipe */
-		if (adev->gfx.rs64_enable) {
-			adev->gfx.num_gfx_rings = 1;
-		} else {
-			/* FW doesn't support TMZ on gfx pipe1 */
-			if (adev->gmc.tmz_enabled)
-				adev->gfx.num_gfx_rings = 1;
-			else
-				adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
-		}
+		adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
 		adev->gfx.num_compute_rings = min(amdgpu_gfx_get_num_kcq(adev),
 						  AMDGPU_MAX_COMPUTE_RINGS);
 	}


