Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869802;
	b=RqpmW/V7ZvAXvPUOF4+355IAAvfRJtT8GCaqKmyYpIlLUdIgiys8FizPt8kfn3d/apd6
	 WZ9yfZ80Jzub+BWH0onOkQz8szlLMkJN+FG1ZHxPtCiH90H5xI1wo1MKW1/6aBRaOeJGy
	 g/ogm4HAeit8TCt0ztm/0i+KVIcOui4ZC3+8TSB26mYRIGBKXcleEpotllp2OPD5rs/P7
	 QLUpyAOHjow4SK0LdXjMYSSuVgqc5kQ73/b0UZii3ClFCB8hAKEhWqAMdeSflcNs0ydF0
	 d9esUU6QftSuy8qbd5qvP3ww9SvFJw947ZTTkb44yptYN0Qjh32GjODdCysyLneHAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3htKAABUfcqg2Coomnlc5D9IWG8bEivuk32gvEfof9U=;
	b=lW6eB0Uj/zES+Hj+TZrnMkGjeC0IZH50CoVyBwqpsi6q/AFqsoS3/qT6CGLkY7gO3IsU
	 GLdoVfMlFPrwwFhe7uV9aNQaynKrQwPEMaFDW+srHB1yUQf6O4xuc4eaqc0jljp5jpQOr
	 JUrsBQeKGItNi4HQRPTyF6KH0pxyMq1/YrJpvUf12ENOC8GnMql+qLS/A6C506FMwk350
	 y0BLlGYL/7x6cjOGCnXs4p7nzGBI4jWeNWo9M0v8iOnHZW79wYzKnBgvVd2MTRJnFuAV4
	 vmZOw61Z/hQ1X+0Pu6RDmPWYFge9tLlU+fchxlgkeF3TLoNMz1d1KLNjkILv2Sw1XCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObxLuSNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAB0606A681;
	Mon, 21 Dec 2026 16:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObxLuSNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553DB1F000E8;
	Mon, 21 Dec 2026 16:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869802;
	bh=3htKAABUfcqg2Coomnlc5D9IWG8bEivuk32gvEfof9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ObxLuSNUXDbzDilBCqT0JWJO5oLn6a51bElx/dpdk/Al663CkE/mVnD6eANlKEW1s
	 FDLKWWfmUr9ptKK2u2rbBVO9V44zi7Q153LbQApbRldvo0fQSAnf1Pp1NkPZ+4vpzb
	 QL1XBRPopUAFoLsoX+cgi3GFCEVHm9q4HP3CvkoU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ray Wu <ray.wu@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 183/336] drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
Date: Mon, 21 Dec 2026 16:52:04 +0100
Message-ID: <20261221155107.590056457@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit c160f95c134d6919728229aa97a485746a6e1a19 upstream.

[why]
increase_dsc_bpp() counts the time slots in use with a truncated PBN
per slot and subtracts them from a hard-coded 63. DRM rounds against
the exact fractional divider, and a 128b/132b link has 64 slots, so on
a full or nearly full link the free count goes negative. The stream
PBN is then reduced below the policy minimum, dc_dsc_compute_config()
fails, and the stream is programmed with DSC enabled at 0 bits per
pixel.

[how]
Count the slots with the rounding drm_dp_atomic_find_time_slots() uses
and take the total from mst_state->total_avail_slots.

Found by CodeQL (CERT-C INT31-C).

Fixes: 41724ea273cd ("drm/amd/display: Add DP 2.0 MST DM Support")
Fixes: 12cdfb61b32a ("drm/amd/display: Fix pbn_div Calculation Error")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2f441a825dd0b19f8dfc3a250178074028578b21)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1035,10 +1035,12 @@ static int increase_dsc_bpp(struct drm_a
 		link_timeslots_used = 0;
 
 		for (i = 0; i < count; i++)
-			link_timeslots_used += DIV_ROUND_UP(vars[i + k].pbn, dfixed_trunc(mst_state->pbn_div));
+			link_timeslots_used += DIV_ROUND_UP(dfixed_const(vars[i + k].pbn),
+							    mst_state->pbn_div.full);
 
 		fair_pbn_alloc =
-			(63 - link_timeslots_used) / remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
+			(mst_state->total_avail_slots - link_timeslots_used) /
+			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
 			vars[next_index].pbn += fair_pbn_alloc;


