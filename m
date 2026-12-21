Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868896;
	b=MCn7VUbtsp7xFON0dHqB6o/77ddzVhqcK/UBcEI+WDuVjxZZlHQSYSvAkNog7Dn8RXB1
	 YH+zp0ga3yFvJhuM1Bl9cdeGPPrQxF2Bimsk3NCcPdue72FIl4bIjYDO2yAza0+NyyLCX
	 emqpg6MtbSokkBCAfdbmMY3drgZm2VxWnKd1vB84heeuPOA4urBy7jZfKDcsq0kXl8s37
	 ErOhWWXcpN+tma3hKq9E+GShpA+6IcAwEUuvEFs3TmpHlnWl++A8D1Z3+3D5dHeEH5l4L
	 Bh7m+0t5UZ3AwmvF/HrapmFtEfr4In+shCUQt+AthlYonByoN908o7hnfynr9YOWfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JNYDWGRzOzGPHn0JVZtLpFu9Rvl6Un1AG6d6zLNqkYs=;
	b=OEQ9bDNWy9pU2fOBi9o8n89TzLd/Vh6RniUcRs11oMlG8iBb1a5VQt7SDNtg18ouoj9h
	 VHCtsuI+aBcG7T/LDTH9vbxqq8fu1Wx2XJxpE6l/H33WCn7y9f7vp/o7mYRUBP28xFCYO
	 VMWgDH3J8Cxy8hbp5tzTmPrbam48M9GXKb/pQhKmI/BlrAMNqMQbnfxaOuGmg8OM+vlFI
	 hciDDNgr10tkQb8gSHhohPGktUcZtU+4B4Psog4+Y32juX8lh6vRSI38MIvwzzPIScOi2
	 93MBi83jLtcWBRuFPxmU2y8tGDYnnkUbJ6yEs0ki7/7dEGn8o/udVn3+FNhWjYN9iEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YY+/tODU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430F6606A31A;
	Mon, 21 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YY+/tODU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADEDE1F000D9;
	Mon, 21 Dec 2026 16:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868896;
	bh=JNYDWGRzOzGPHn0JVZtLpFu9Rvl6Un1AG6d6zLNqkYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YY+/tODURNb6VPsIXZqUaEv+lMEDZZSmCnF8/ZPDPY7UUdqR52FfasIhuL9iRFTq6
	 5u29X7BkkI4EwjHY9iT7F2SdkPNLcM6rsHBNY+iqd0BJkKwpI9jcgVRQhB9JzNM45g
	 RLd+C4/+x2t5gSJKCqqZPaL99ozK4AmrAYMluk+Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Charlene Liu <charlene.liu@amd.com>,
	Deshui Guo <deshui.guo@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 181/359] drm/amd/display: Add set_low_power_state for DCN315 clk_mgr
Date: Mon, 21 Dec 2026 16:51:21 +0100
Message-ID: <20261221155110.276676341@linuxfoundation.org>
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

From: Deshui Guo <deshui.guo@amd.com>

commit 75153a3579a0e9f24f8ea9bab0557803ece49808 upstream.

[WHY]
DCN315 clk_mgr does not implement set_low_power_state, while DCN31,
DCN35 and DCN42 do. When power_down_on_boot runs with no active
display (e.g. the 30s power down timeout when the iGPU drives no
display), the clk_mgr low power hook is skipped and PMFW is never
told that display is idle. The idle optimization is only sent from
update_clocks, which does not run without a commit.

[HOW]
Add dcn315_set_low_power_state, aligned with the DCN31 version and
the existing safe_to_lower path in dcn315_update_clocks: when there
is no active display and the state is not already low power, send
SetDisplayIdleOptimizations and mark pwr_state as low power. The
existing update_clocks path restores mission mode when a display
becomes active.

Cc: Charlene Liu <charlene.liu@amd.com>
Signed-off-by: Deshui Guo <deshui.guo@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit f1b5f6c7912c4396a57d5017731206b130f7037e)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |   26 +++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
@@ -599,6 +599,29 @@ static void dcn315_enable_pme_wa(struct
 	dcn315_smu_enable_pme_wa(clk_mgr);
 }
 
+static void dcn315_set_low_power_state(struct clk_mgr *clk_mgr_base)
+{
+	int display_count;
+	struct clk_mgr_internal *clk_mgr = TO_CLK_MGR_INTERNAL(clk_mgr_base);
+	struct dc *dc = clk_mgr_base->ctx->dc;
+	struct dc_state *context = dc->current_state;
+
+	if (clk_mgr_base->clks.pwr_state != DCN_PWR_STATE_LOW_POWER) {
+		display_count = dcn315_get_active_display_cnt_wa(dc, context);
+		/* if we can go lower, go lower */
+		if (display_count == 0) {
+			union display_idle_optimization_u idle_info = { 0 };
+
+			idle_info.idle_info.df_request_disabled = 1;
+			idle_info.idle_info.phy_ref_clk_off = 1;
+			idle_info.idle_info.s0i2_rdy = 1;
+			dcn315_smu_set_display_idle_optimization(clk_mgr, idle_info.data);
+			/* update power state */
+			clk_mgr_base->clks.pwr_state = DCN_PWR_STATE_LOW_POWER;
+		}
+	}
+}
+
 static struct clk_mgr_funcs dcn315_funcs = {
 	.get_dp_ref_clk_frequency = dce12_get_dp_ref_freq_khz,
 	.get_dtb_ref_clk_frequency = dcn31_get_dtb_ref_freq_khz,
@@ -606,7 +629,8 @@ static struct clk_mgr_funcs dcn315_funcs
 	.init_clocks = dcn31_init_clocks,
 	.enable_pme_wa = dcn315_enable_pme_wa,
 	.are_clock_states_equal = dcn31_are_clock_states_equal,
-	.notify_wm_ranges = dcn315_notify_wm_ranges
+	.notify_wm_ranges = dcn315_notify_wm_ranges,
+	.set_low_power_state = dcn315_set_low_power_state
 };
 extern struct clk_mgr_funcs dcn3_fpga_funcs;
 


