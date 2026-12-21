Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868908;
	b=H0t/w7doCUSr0Ob8DQ2Ear33bhE3mhsq3rQZ9cCKn3Wg8dqYT0TK8XLLOBjkITuk9wrM
	 OUFCh0w+fXtWi0bev1KX00eTr5O1sIgENsfJNUQNcQofhdl11VvTSG4Zr6DQC1TGNveOj
	 I3tKS7goxANBA6B5b+YzBhc59fZDybv2CIc18ObKpdcYua2BgVKXru1ejImdvBRk5UWcq
	 x3oBXzptemX09Kuf5QMHbhSkmsXl86JJvlzOfmcwUBIaT3E7QkuvBRfiU12JyXd8vbOy2
	 xXbvgyvXKLnOoeelvMcltGJWqYxoGDYPrASoWcvkKn7T2qebomGACFNsSXL/JIFiaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gIEH86ctnj6T0+FO2EF+TdbITDxjmEddMrbkBKbSL64=;
	b=FY/oVWUSnHEwfyN56v8rIOcFdI9QhGdT6t3R/6pHdLGYLdy/uns04XBi+tJoppaaV7Eb
	 qtJdCPT5OkWH79A9yq766irJrfr/E0GpDqPwTxSo/u6iqdgZbV3PWoaRW4ThIhzPEUx+/
	 RtP76vuEKlASX3miJjhSfpDWA67gXacWlrvDx3ATPEV8w6WfQSSd2q2fJYKDaR4envIZ7
	 6C4bkbmOD3rINcyBtgLHtxn9FysllhIpkSPD+4h9IIbOCtGGGfY+k/5YEQgaDq/jdxjNu
	 sRL9wV0d7rOhZmgu9jcLLDvzzx+U9zmdytjDfILsAOnBnbFKAfOakpkzkO5v9Ifvesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W6tpanZx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A45606A31A;
	Mon, 21 Dec 2026 16:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W6tpanZx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187721F000D9;
	Mon, 21 Dec 2026 16:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868908;
	bh=gIEH86ctnj6T0+FO2EF+TdbITDxjmEddMrbkBKbSL64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W6tpanZxPgHjtB7oNgM0CcTtp035pAEUPqlGMs8vNeYab9EUqG/XdUE9NNkNAXnpx
	 AXeBIJ4tcFIHxyKNjL8wQbPwFj8ODTpTIJUqIF1cpabHKiP1vGeVFoLLsqPnySrb22
	 n0KnYafjiSJ209ieZhLgK8Qm34dOE6sgiyPZm+gc=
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
Subject: [PATCH 7.3 186/359] drm/amd/display: Offset the DSC fairness vars by link in the MST loops
Date: Mon, 21 Dec 2026 16:51:26 +0100
Message-ID: <20261221155110.396564699@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit ba46ec1a74acdaea693b210c768660558f7fc1e2 upstream.

[why]
compute_mst_dsc_configs_for_link() shares one vars array across MST
links, with each link's streams starting at index k. increase_dsc_bpp()
and try_disable_dsc() read vars[i + k] but update the picked stream
through vars[next_index], without the offset. For any link after the
first, the loops change the PBN, bpp and DSC state of the first link's
streams, which then get payloads computed for another link.

[how]
Index the picked stream as vars[next_index + k], as the rest of both
functions already does.

Found by CodeQL (CERT-C INT32-C and INT31-C).

Fixes: a550bb165b3f ("drm/amd/display: dsc engine not disabled after unplug dsc mst hub")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4d3b5bdaf0a02bd15e9bf7064fed45e217ee2e77)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c |   40 ++++++------
 1 file changed, 22 insertions(+), 18 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1093,44 +1093,47 @@ static int increase_dsc_bpp(struct drm_a
 			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
-			vars[next_index].pbn += fair_pbn_alloc;
+			vars[next_index + k].pbn += fair_pbn_alloc;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = bpp_x16_from_pbn(params[next_index], vars[next_index].pbn);
+				vars[next_index + k].bpp_x16 =
+					bpp_x16_from_pbn(params[next_index],
+							 vars[next_index + k].pbn);
 			} else {
-				vars[next_index].pbn -= fair_pbn_alloc;
+				vars[next_index + k].pbn -= fair_pbn_alloc;
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
 		} else {
-			vars[next_index].pbn += initial_slack[next_index];
+			vars[next_index + k].pbn += initial_slack[next_index];
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = params[next_index].bw_range.max_target_bpp_x16;
+				vars[next_index + k].bpp_x16 =
+					params[next_index].bw_range.max_target_bpp_x16;
 			} else {
-				vars[next_index].pbn -= initial_slack[next_index];
+				vars[next_index + k].pbn -= initial_slack[next_index];
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
@@ -1188,31 +1191,32 @@ static int try_disable_dsc(struct drm_at
 			break;
 
 		DRM_DEBUG_DRIVER("MST_DSC index #%d, try no compression\n", next_index);
-		var_pbn = vars[next_index].pbn;
-		vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps, fec_overhead_multiplier_x1000);
+		var_pbn = vars[next_index + k].pbn;
+		vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps,
+							    fec_overhead_multiplier_x1000);
 		ret = drm_dp_atomic_find_time_slots(state,
 						    params[next_index].port->mgr,
 						    params[next_index].port,
-						    vars[next_index].pbn);
+						    vars[next_index + k].pbn);
 		if (ret < 0) {
 			DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 						__func__, __LINE__, next_index, ret);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			return ret;
 		}
 
 		ret = drm_dp_mst_atomic_check(state);
 		if (ret == 0) {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, greedily disable dsc\n", next_index);
-			vars[next_index].dsc_enabled = false;
-			vars[next_index].bpp_x16 = 0;
+			vars[next_index + k].dsc_enabled = false;
+			vars[next_index + k].bpp_x16 = 0;
 		} else {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, restore optimized pbn value\n", next_index);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0) {
 				DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 							__func__, __LINE__, next_index, ret);


