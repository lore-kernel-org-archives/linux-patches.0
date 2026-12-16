Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439000;
	b=3PGIETO4gxhKMFLQBW84AofkziiNc01IAIzPa0CCgDLe7hDU+83ZoUzoHPWJNFRbV1Hm
	 GrIICfPev+vJL+CLSPf3YIt9foII1feL9MhSFrKdtUxIqnw8pcIshCV3CbhmFdvaXPYfz
	 lDqkveaRTzEy36RcXO6S0qrppLbYkBJvZPPleIliKYELNPIti2naiVcFck2qsOKICmKdS
	 dhsKxpUDiIXMUA0MIlWIXj0pQrInnj/Pa5F9+DnyIZgnLcxo/LKpOFUyqMnTzUoi/pL/j
	 fOuZ721haikcjOyFReQY+4ps+QgWv1yWXhhpPZkuOCzIDKrs40I8lLTosth5lQGct8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1+9RzZVdNMOEZOjx8ShPv+FuwjzKINH1Yh+tD/KAPzM=;
	b=OzVU/QGAzffS2lX7b8+TEgUjRx9Tqsa9AdGJgqFHUFEVfQR4uwv74+ohRqfp7LDKi4GT
	 mpfJy8Dyj44peRjA7Rb3e5iSUU/tJrfyPn3LXE/k3+tdC+tdJBFqx8S5vLRoQyoW1zJ2S
	 T+8Zj2Z+NpHNWWKOixGwZ+QMR91mMnp0TZpxu8+TCtmfhKHSkn52d5M3EOQS14m6+rhHC
	 rUW5bh7ZUoD7j3T4KXC2yLozCPh56SYA1pMnnyX1a/Ea6969/ECEO/W1T7hSy5V+0QzGR
	 UO6j+z9zS+x3cKvr1AwIxNzxNJtGBu8AYbr29JT6FYalEuEEDMJszcTLTz7/bzPJX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J64E+Cem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C66606A31D;
	Wed, 16 Dec 2026 16:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J64E+Cem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832D41F00936;
	Wed, 16 Dec 2026 16:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439000;
	bh=1+9RzZVdNMOEZOjx8ShPv+FuwjzKINH1Yh+tD/KAPzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J64E+CemgauR0LI58Hs4/FB5AWgdWUUMUHxLAY/tFPc01o6oE5j0VGMey2rRnkb3p
	 SMraVNwpKwdtNz26QWcol/axTMKy/jFelVA65Xz7cPDANq2QtaPdX9A37pQ3ayoD5N
	 SSW4JU9OV9YSz8QRllmz5Zjy7vSeDxrI2XdgmvVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
	George Zhang <george.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 541/986] drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()
Date: Wed, 16 Dec 2026 15:46:40 +0100
Message-ID: <20261216145341.925848084@linuxfoundation.org>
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

From: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>

commit ff37a7367d76adb77db543009fd1a39a80ab649b upstream.

resource_find_free_secondary_pipe_legacy() returns NULL when no free
pipe is available, but the result is only passed to ASSERT() (a
WARN_ON_ONCE() that does not stop execution) and then dereferenced in
split_stream_across_pipes() and dcn_bw_calc_rq_dlg_ttu().

The sibling resource callers (dcn10/dcn20/dcn201) already NULL-check
this function's result. Do the same here and skip the split when no
free pipe is available.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 74c49c7ac14f ("drm/amdgpu/display: Add calcs code for DCN")
Signed-off-by: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
Reviewed-by: George Zhang <george.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2d6b1c33f0353b8a9112cf2362c6db8972d97838)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
+++ b/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
@@ -1260,10 +1260,12 @@ bool dcn_validate_bandwidth(
 						/* pipe not split previously needs split */
 						hsplit_pipe = resource_find_free_secondary_pipe_legacy(&context->res_ctx, pool, pipe);
 						ASSERT(hsplit_pipe);
-						split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
+						if (hsplit_pipe)
+							split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
 					}
 
-					dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
+					if (hsplit_pipe)
+						dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
 				} else if (hsplit_pipe && hsplit_pipe->plane_state == pipe->plane_state) {
 					/* merge previously split pipe */
 					pipe->bottom_pipe = hsplit_pipe->bottom_pipe;


