Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437936;
	b=EzitW6XGrrf0evq7MP5T4H5APq1XNVN92erZXz6aQ9JcwPnxeO3z9a6hZnZc/F0c9u7X
	 witmE/7bzC3ig4BaquFrvINCrD5A226jHtN82GND4ArAnFe1CUGx+U3fyQIqaHFhX+aTf
	 /WektT4ccHemq0ZUB0RuKn6JCzG22HgkNDBow5C2TbJ3OblXNUGB74ETWjaj+BAWabgnJ
	 UxVOzU188uSwA5SDpEAa1EnBuT6ARmMBos5CdXsZZd0GWnGZzgQFMHdYrbI4ygEPOQAU2
	 U5GC9L9knxmwCYQE5C0sU3dPUeWLju0V/yEqI/obNPfftKokWoLHlXJCnBMZQeLJShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t+3eHScecUHzBNwnPU4ghh824cWn6/Luh2YLUXxoyyQ=;
	b=LJIH0Rn9hOMkPsR0H1T1Lq4lE43vjcXaNzdsuAbi9F2QMXWV4BkIR4QVyTG3d5X0xwT2
	 Rw2RNCSQwqp6oyHm28FrDWS1WCmJGmNGal7WoFiwWspT6JgnQHsN0AqOsi99ZdCu9Ab55
	 kw4+hv4WNF9wyS8PbXdnZiOgDocORFnWSF6Cjry3/YiMG+xX+cMhgJ0O6y3X+ju5MX3AW
	 lGK0HCEmo1D2+liGGv/UxpPtqW76N2PjQXJxWXPvvVeP5Pme6ZScCuTX93V7oIhu+aejg
	 NNQHySUuEOgaa6RiUvJCBroWrIuzNXyQ+s5YX12Aqwfs2uOr2qCszEYz8QBsBLKJCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZASQKFzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB3F606A334;
	Wed, 16 Dec 2026 16:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZASQKFzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5EF41F01567;
	Wed, 16 Dec 2026 16:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437936;
	bh=t+3eHScecUHzBNwnPU4ghh824cWn6/Luh2YLUXxoyyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZASQKFziJoMRtXJfIadGqnYF2Go4IjUdF2de8RrzA6mbJvorl0K5oB6w6CWVh0fm9
	 id8WoyOPUzmVv9+q3hXh0LiM8AnJchDhfNTS9eiURZ0gUShAbtQ1PzalyK9CW/AO6/
	 dFdF42eBGuYOAjEqnHAGdtf2cMTCO8M7tMVH61/s=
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
Subject: [PATCH 6.18 163/986] ice: fix DPLL registration on boards without the SMA clock mux
Date: Wed, 16 Dec 2026 15:40:22 +0100
Message-ID: <20261216145333.449745509@linuxfoundation.org>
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

[ Upstream commit dae571a943d6913581c689524bbc9cf19e6e8f67 ]

The SMA and U.FL connectors of an E810-C timing board are routed by a
PCA9575 GPIO expander, and ice_dpll_init_info_sw_pins() reaches it
through ice_read_sma_ctrl(). On a board that carries a CGU but no such
expander the netlist lookup fails with -ENXIO, which aborts
ice_dpll_init_info() and with it the whole DPLL registration:

  ice 0000:cc:00.0: ice_dpll_init_info - fail: d->inputs:...
  ice 0000:cc:00.0: DPLLs init failure err:-6

Userspace loses the EEC and PPS devices, every CGU pin and the recovered
clock pin.

The netlist describes the mux with a clock mux node, which
ice_init_feature_support() already turns into ICE_F_SMA_CTRL. Key the
software controlled pins on that flag. Without the mux the SMA wrappers
stay inputs, the state the mux path programs at init anyway, and do not
advertise DIRECTION_CAN_CHANGE. The U.FL pins are the other leg of the
mux, so they are hidden, and the outgoing CGU pins stay visible as
REF-SMA1 and REF-SMA2/U.FL2.

The layout is not exotic, the E810_C827_SyncE_SFP_SEC configuration in
Intel's 4.80 NVM package has no clock mux node either. Such boards
worked until the SMA and U.FL redesign moved the expander access into
the DPLL init path.

Fixes: 2dd5d03c77e2 ("ice: redesign dpll sma/u.fl pins control")
Cc: stable@vger.kernel.org
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Signed-off-by: Petr Oros <poros@redhat.com>
Link: https://patch.msgid.link/20261202211046.3007751-2-poros@redhat.com
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Stable-dep-of: 5173a63cb747 ("ice: skip the SW pin description on boards with generic DPLL pins")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_dpll.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 2a47d9f3cf7ef..133f135595ecc 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -97,6 +97,9 @@ static const struct dpll_pin_frequency ice_esync_range[] = {
  */
 static bool ice_dpll_is_sw_pin(struct ice_pf *pf, u8 index, bool input)
 {
+	if (!input && !ice_is_feature_supported(pf, ICE_F_SMA_CTRL))
+		return false;
+
 	if (input && pf->hw.device_id == ICE_DEV_ID_E810C_QSFP)
 		index -= ICE_DPLL_SW_PIN_INPUT_BASE_QSFP -
 			 ICE_DPLL_SW_PIN_INPUT_BASE_SFP;
@@ -1123,6 +1126,8 @@ static int ice_dpll_sma_direction_set(struct ice_dpll_pin *p,
 
 	if (p->direction == direction && p->active)
 		return 0;
+	if (!ice_is_feature_supported(p->pf, ICE_F_SMA_CTRL))
+		return -EOPNOTSUPP;
 	ret = ice_read_sma_ctrl(&p->pf->hw, &data);
 	if (ret)
 		return ret;
@@ -3673,9 +3678,14 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 						  true, &freq_supp_num);
 		pin->prop.freq_supported_num = freq_supp_num;
 		pin->prop.capabilities =
-			(DPLL_PIN_CAPABILITIES_DIRECTION_CAN_CHANGE |
-			 DPLL_PIN_CAPABILITIES_PRIORITY_CAN_CHANGE |
-			 caps);
+			(DPLL_PIN_CAPABILITIES_PRIORITY_CAN_CHANGE | caps);
+		if (ice_is_feature_supported(pf, ICE_F_SMA_CTRL)) {
+			pin->prop.capabilities |=
+				DPLL_PIN_CAPABILITIES_DIRECTION_CAN_CHANGE;
+		} else {
+			pin->active = true;
+			pin->direction = DPLL_PIN_DIRECTION_INPUT;
+		}
 		pin->pf = pf;
 		pin->prop.board_label = ice_dpll_sw_pin_sma[i];
 		pin->input = &d->inputs[pin_abs_idx];
@@ -3689,6 +3699,7 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 		pin->idx = i;
 		pin->prop.type = DPLL_PIN_TYPE_EXT;
 		pin->prop.capabilities = caps;
+		pin->hidden = !ice_is_feature_supported(pf, ICE_F_SMA_CTRL);
 		pin->pf = pf;
 		pin->prop.board_label = ice_dpll_sw_pin_ufl[i];
 		if (i == ICE_DPLL_PIN_SW_1_IDX) {
@@ -3718,6 +3729,9 @@ static int ice_dpll_init_info_sw_pins(struct ice_pf *pf)
 		ice_dpll_phase_range_set(&pin->prop.phase_range, phase_adj_max);
 	}
 
+	if (!ice_is_feature_supported(pf, ICE_F_SMA_CTRL))
+		return 0;
+
 	/* Initialize the SMA control register to a known-good default state.
 	 * Without this write the PCA9575 GPIO expander retains its power-on
 	 * default (all outputs high) which makes all SW pins appear inactive.
-- 
2.53.0



