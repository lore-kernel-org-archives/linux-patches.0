Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433423;
	b=hVRbOJt6e/7VwwfQNsHRtdvmVSas89k5var8lA60jvwY1gxmpyyKfS7/Eo9wG8SWtu53
	 Od7tTJNQnw7Tqod004Wb9D99WlJtfq2PK5d4vCZcQJFqSxYlFXpY74cZfsahYjOWHqczu
	 9mlhrl0yFclLyW8hx5UwMipegxTRPd/zMQUc35VujnuYJoEsaOwS2W6UMRTzGuvgDWIco
	 dkrkWGJ2DJurQ5tt2l5LHBjzKVBfUqWmjnWEcKKRMsoIsNE0OgM+ZEkaEwft32TifqRw9
	 cdKTjj2VO2nMGJvRgURGBsdSZur0S36U3dy2BcfLUcMcXhSWGNlyYYKObhUEzKc782g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16eX0+/xTAFVA1NaywJ2nts92JIErn+aoEoIpS8eb8M=;
	b=oRGUfgjACS5NsGkGvnOH5Bo6zaxWiFnLgATrqLy2HxQJofExxI8w5Uz1glPM8KhTnQC3
	 5G3Ei10SO4CzgIxoIWEs6UJltsb28zvHuCY+Iv4+/qEVVtAeOpMKXfzaNrR/o1WPfVexd
	 Dxt7OVI9j1xbeBDBE5ASwkxqMR0xJ4Qdm33eRBoqhRLukQdUoFalmGMYxXnig3nILw01Q
	 jziqzwtlBmjBib4WzljMy1b4RWsrCtYWlxZP623FoBeaJAe694DejtHd45LrGprnj3ULx
	 IwCL6/vswLZlv7V/Os3al4Yw27NgVmd4TuvxpZjQ8Sb8t4GOdhAsenFZARvOD/muvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOw+pjmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B787D606A32C;
	Wed, 16 Dec 2026 15:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOw+pjmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0F11F01566;
	Wed, 16 Dec 2026 15:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433423;
	bh=16eX0+/xTAFVA1NaywJ2nts92JIErn+aoEoIpS8eb8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rOw+pjmcpRH+3atp7XZNKDVLmXG0FouuQ94/7XKQeBOJYtDxrU5AUs+Tjv9UIgTCB
	 R9CT9X3JT7T9RH4X4mSn0BLNR8DewpKm1c9HK0J75fc/lUvb+lYJkpyxytay+MG4dZ
	 V9f2gIZi0ujmV1uuh1g4dCRjJo4iM0wa7R4/Pczo=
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
Subject: [PATCH 7.3 0161/1124] ice: skip the SW pin description on boards with generic DPLL pins
Date: Wed, 16 Dec 2026 15:38:22 +0100
Message-ID: <20261216145346.605139383@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 8705da46f9e93..887cee304452c 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4125,15 +4125,15 @@ static int ice_dpll_init_pins(struct ice_pf *pf, bool cgu)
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
@@ -4487,7 +4487,9 @@ static int ice_dpll_init_info_rclk_pin(struct ice_pf *pf)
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
@@ -4502,6 +4504,8 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	int i, ret;
 	u8 data;
 
+	if (d->generic)
+		goto init_sma_ctrl;
 	if (pf->hw.device_id == ICE_DEV_ID_E810C_QSFP)
 		input_idx_offset = ICE_E810_RCLK_PINS_NUM;
 	phase_adj_max = max(d->input_phase_adj_max, d->output_phase_adj_max);
@@ -4567,6 +4571,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 		ice_dpll_phase_range_set(&pin->prop.phase_range, phase_adj_max);
 	}
 
+init_sma_ctrl:
 	if (!ice_is_feature_supported(pf, ICE_F_SMA_CTRL))
 		return 0;
 
@@ -4585,7 +4590,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 	if (ret)
 		return ret;
 
-	ret = ice_dpll_pin_state_update(pf, pin, ICE_DPLL_PIN_TYPE_SOFTWARE,
+	ret = ice_dpll_pin_state_update(pf, d->sma, ICE_DPLL_PIN_TYPE_SOFTWARE,
 					NULL);
 	if (ret)
 		return ret;
-- 
2.53.0



