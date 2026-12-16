Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445208;
	b=Rzx9Lpo+bCZQM6rsRt8wZOQyVtSrwkcSSq5yILbF3/Ojo2z89233GzO96Pz4QeD9joM7
	 FFu6SSVjKQ4mZk996jjiD47I4EUnbkvldy4mfQm6ngVHtXl48C7M8EHfh+E+Ho59LtFEw
	 H4WLJIAbj+Y7B4dszrQ5qsROH1jxzi97QHTihVT1ZcDBCJkGNCQKMsEn2RqkykWCrptmh
	 gReHYTiB6GENL1YFcT1ioXUQdNl2Ok38anUajY6AwNf+qLbttzx9SV+3RHNdRlDMsthFm
	 L2GChgk6qd+j7PrY9P3Xn9L4c2Ww1cu3+himyE3tWQyn+zDUrig9tXvYgzlmsDSrohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IiMxO2s3Bs7r8YkLK3BIuaewysncSrcBHZLi7qkDZgM=;
	b=5VLe3A4mbgy6O4i8aD2S+2TayVSfKYz3YlzPNq0NcioKrOs/gu8wlSr9ILbJxSXbjzRM
	 NyBxbjBJ228r6rcVAnKTGhS0HyJD2ZIKBq9wTtPJzwTBrZPIITB6isAMshI+FOwVPLayK
	 CPRcTXS61DydXkfz+h6EQw88h4KxVXQOY3LrRou6pWsFkzcis2d2j1eLbmVDCBnPNeMgU
	 21nFdsjupbYyTVb3K+ACh2vQi+FMJfk0ErbjXQgmp6LqqjvUcTKnM938UBXMapwqEVDTY
	 l4uakvzblbxoqXVw7GMA0FaKvMYgQ9aFQExfGTuY6Ft8hK8mZsR8wvVCo143Mp0hHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="FbNxcb/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6369E606A31D;
	Wed, 16 Dec 2026 18:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbNxcb/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7BD11F00936;
	Wed, 16 Dec 2026 18:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445208;
	bh=IiMxO2s3Bs7r8YkLK3BIuaewysncSrcBHZLi7qkDZgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbNxcb/TQbJeWbCWvatd/65PPZL8k7r0l2mrMsjgB8Tas7tiCfI3hgp43CMPJDy3V
	 K113mLCWl+UM6O1BUrXi+Qm2Gd9S0TjKlNk+gBp+QyV4vRROSccOyHXpd0jYv5xCk1
	 yEYQ1HZ7co2rw2SIiY5Qiaqk9bDUUG3vINFuwIiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
	George Zhang <george.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 379/540] drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()
Date: Wed, 16 Dec 2026 15:50:36 +0100
Message-ID: <20261216145256.786625194@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 						hsplit_pipe = find_idle_secondary_pipe(&context->res_ctx, pool, pipe);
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


