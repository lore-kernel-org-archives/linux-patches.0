Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437939;
	b=DYNgJX07lRQyFeSdKvg/t+wQYQHo0dRn+OjuVJWtBcCmirXxHnS5AxHyVZI19IrLVxrh
	 Bi41yjzDQ9rsdq+IfUnhwflmDB3dfl9I5JwKirvdHtKeAwrJk5td0dBLequmEBU6l19uH
	 QpO+yRPLcNuXjIGANVXSMbQuGc4qJrFol1dGPTaSzc0G5I6PTQx6Y/yI7PYr15UEGCLA4
	 vqul013kcHMLtO8SaDOply88QbMiHiI8udaMrl7oK16TKYpwHnHd9s05GpGLAbjA6FYae
	 SER4vzxwJdPXQzbBi9DPIH6MwdP7jAtgruqOcnsRHac1AU1qSAXIF0kb12hb2YeZkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5BC60FWMKUX6KqHhUjoAmxiddkEonWjPUQpAdiK5dLQ=;
	b=22LoAkDrOuqfDTZLYGLrfoQ6hqe9oVGsYQKnjdMqmvNfphZeVQmLSqA1ZtRsUQxDsAPw
	 w705vjd3gxufWDTCo/Kifb9g177k5NdjvA4m7Y0fDhq0OY5OJ3oEuqlyMSbt12lAEDha6
	 mMBOl5I7unVEZUj6aPIyEu19MQoTVWKX8Qc3fP3o3RL4oKKi/93+W6nTow1xylKAc6dQm
	 dkMqpf51wu5ZqGZpjRXBNTXBL+C2E3qH19X0bbjaXQas1/Wo4H2UaynTXjNApYMmtdzfr
	 Oudu35qsTSrzq1n4S1ki30qdBfsAu28u7vKoHuIyTDBVhtyaVbf58J9Uemc32urMKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ZyFfkLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5715E606A684;
	Wed, 16 Dec 2026 16:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ZyFfkLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6971F00936;
	Wed, 16 Dec 2026 16:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437939;
	bh=5BC60FWMKUX6KqHhUjoAmxiddkEonWjPUQpAdiK5dLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2ZyFfkLiWdAAQrYLrTkMeED+6Cq2y8aoAakPkMGlHrpGwN3xxrFCDMPxx5yWRg4cg
	 6r75xn6VvzOTOLffruguZtQ/O4oszMPmX592cVGc6NHkan6yDX1FBD49WxnCA49c93
	 tbMqzyY93u2mfTF2mghjcHc1WN9PeOW9UQ0+KtpQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Petr Oros <poros@redhat.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 164/986] ice: skip the SW pin description on boards with generic DPLL pins
Date: Wed, 16 Dec 2026 15:40:23 +0100
Message-ID: <20261216145333.471397438@linuxfoundation.org>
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

From: Petr Oros <poros@redhat.com>

[ Upstream commit 5173a63cb747b8fdfa4f546583e234f02b402c88 ]

ice_dpll_init_info_sw_pins() describes the SMA and U.FL wrappers by
pointing them at fixed positions of the input and output arrays, inputs
4 and 5 and outputs 0 and 1 on an E810-C SFP, and reads the ref-sync
partner of the input it picked. The arrays are sized by the pin counts
firmware reports. On a board that does not match the Intel reference
layout the driver has already fallen back to generic pins, and when
such a board reports fewer pins than the reference the reads run past
the end of the arrays.

The wrappers are never registered on a generic board, but
ice_dpll_init_pins() still calls ice_dpll_pin_ref_sync_register() on
them, so a stray nonzero partner from the out of bounds read would pair
NULL pins.

Describe the wrappers only when the static pin table is in use and keep
their ref-sync registration under the same condition. The default
programming of the PCA9575 clock mux stays on the generic path, a board
that has the mux still needs its SMA connectors switched to inputs.

Fixes: 2dd5d03c77e2 ("ice: redesign dpll sma/u.fl pins control")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
Link: https://patch.msgid.link/20261202211046.3007751-3-poros@redhat.com
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_dpll.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 133f135595ecc..38787dbde9cfb 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -3310,15 +3310,15 @@ static int ice_dpll_init_pins(struct ice_pf *pf, bool cgu)
 			if (ret)
 				goto deinit_sma;
 			count += ICE_DPLL_PIN_SW_NUM;
+			ret = ice_dpll_pin_ref_sync_register(pf->dplls.sma,
+							     ICE_DPLL_PIN_SW_NUM);
+			if (ret)
+				goto deinit_ufl;
 		}
 		ret = ice_dpll_pin_ref_sync_register(pf->dplls.inputs,
 						     pf->dplls.num_inputs);
 		if (ret)
 			goto deinit_ufl;
-		ret = ice_dpll_pin_ref_sync_register(pf->dplls.sma,
-						     ICE_DPLL_PIN_SW_NUM);
-		if (ret)
-			goto deinit_ufl;
 	} else {
 		count += pf->dplls.num_outputs + 2 * ICE_DPLL_PIN_SW_NUM;
 	}
@@ -3649,7 +3649,9 @@ static int ice_dpll_init_info_rclk_pin(struct ice_pf *pf)
  * @pf: board private structure
  *
  * Init information for software controlled pins, cache them in
- * pf->dplls.sma and pf->dplls.ufl.
+ * pf->dplls.sma and pf->dplls.ufl. The wrappers are only described when
+ * the board matches the static pin table, a board with generic DPLL pins
+ * keeps the arrays undescribed and only runs the SMA control setup.
  *
  * Return:
  * * 0 - success
@@ -3664,6 +3666,8 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	int i, ret;
 	u8 data;
 
+	if (d->generic)
+		goto init_sma_ctrl;
 	if (pf->hw.device_id == ICE_DEV_ID_E810C_QSFP)
 		input_idx_offset = ICE_E810_RCLK_PINS_NUM;
 	phase_adj_max = max(d->input_phase_adj_max, d->output_phase_adj_max);
@@ -3729,6 +3733,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 		ice_dpll_phase_range_set(&pin->prop.phase_range, phase_adj_max);
 	}
 
+init_sma_ctrl:
 	if (!ice_is_feature_supported(pf, ICE_F_SMA_CTRL))
 		return 0;
 
@@ -3747,7 +3752,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	if (ret)
 		return ret;
 
-	ret = ice_dpll_pin_state_update(pf, pin, ICE_DPLL_PIN_TYPE_SOFTWARE,
+	ret = ice_dpll_pin_state_update(pf, d->sma, ICE_DPLL_PIN_TYPE_SOFTWARE,
 					NULL);
 	if (ret)
 		return ret;
-- 
2.53.0



