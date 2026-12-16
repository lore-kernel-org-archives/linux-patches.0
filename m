Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441621;
	b=hJ+3KS1rqRLwmHTUO3j6Bjounq1hTYOxdGvlm9RKglFhtIc6YcqMIA0JjW9baZQeeEhH
	 QWOLiV7Rbal01i3Z/MJYlujtZUDd9HSjTBPjCfINXsFy2yGUc+d+znkuYXncbb/b8C24m
	 JtyEoIccMe5lFwxMtGpbPeGAes3tJR/u5OnOro+yk9Cevya5P1MLlqhJbQ1hTKn64Amn2
	 D9jDfNlSsP82bE4dhydnecR1xWm8SmlO2pNQ4KxU/ty25MQofTi+TvCiR0z2t5qc9ak95
	 VSr7gGzkWWqcaTylsoJ1THAMTkTP3vH0go8mfMNYtExcFObNqGpFICVAU6jlk1+WxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CfErR+dbebly3VdrhfX5JcoIlewFieCXeLpkoAG8bXM=;
	b=WiRU/a5bo6Vtz8V06cdY7qDRBnri5wSLRZSwtSM1jeAKyoPaK+YmLZ4wJebN2MAX9aDQ
	 x44RKValiFHMLveX8UCidBo53nhkM3V/c7C5RaFb8vU0ELs9IPdipOmmcdl/2ruLGTmxM
	 gxxi0v89fmP578gLxVJfhyFQZFKfYvyXTMCbe2QXkENeSDuK4BRilMSKJFzworhjM9CA6
	 yUUskiBvwl9Sjif3PEnMDjyzF7DM6BJZcP5MOeBrjyIoJIwFnt7Gxv9m74wiAO/cvI2Kh
	 otQU1tZP0MyS4/fQP9Q+7SGbufGQUR+W9uvHKLrDGGQsbgoAQEF1gKVnWI1ipjnY0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ST3jww0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4598E606A31D;
	Wed, 16 Dec 2026 17:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ST3jww0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987571F01562;
	Wed, 16 Dec 2026 17:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441621;
	bh=CfErR+dbebly3VdrhfX5JcoIlewFieCXeLpkoAG8bXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ST3jww0QkM5XWFsh3YC6Vupha9eCYf3Y6CBvFWUN03SHVJulrh5kBtLIh+YT/cis+
	 XD1D4svUYtDTBm+Caay7wmPLW+9O8WfglIESEWhopg6VuKVN3QcDfidK3Gn32oyx/0
	 9q13sKeMqO8haIXnePTh5GOLkcJ7F9DF2mj/K6LQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
	George Zhang <george.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 489/747] drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()
Date: Wed, 16 Dec 2026 15:49:19 +0100
Message-ID: <20261216145319.181227471@linuxfoundation.org>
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


