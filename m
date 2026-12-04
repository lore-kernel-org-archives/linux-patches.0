Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382173;
	b=bPH0Fd/hSnc1Vn0qDVYBs/McY/gn4orZi6UG0on1tqBjS4ur4O38/WWWsp1xKM0vAKLv
	 nYmyAeV3i7wr7nXYNoOlkGGrmoXhGgRU/K7Y4D5AhOeWV/RpL9JWkocyLnmJgd+flSz0o
	 vf2Hc/p5aYsADTR58QnHKqfzCGW0953fLuOJKXZwIzXUz25PLFOlC6Vk9zBdYlWmb/zJl
	 MCcfLDuVojCmVD/F5A+G9rcQLMkwqjxko1mGCmQdL+0xH4tLyrNgGkdvF3cqRj8bHh0j0
	 5ZcPyIjNMCKDzUmjxqcgv/eELkhMmwzA5IUVOiwYXYXqIRMOkFAxsLlDYhLYNhplumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4v/uWxiRrCuvHeUKSUeO6eiy9M/gGdqbM3Hu/SdJqA=;
	b=c2oUHo0B1sds50rmBvPBPjjzMwr9MB7or5nIlKxBr4vQPekJ/yQPKfCtG7LHv8M/cZk1
	 zcoY4bC0mqi3oQxQaBmhsghS9QYs5bp+pKKJ0wI7CNpZ+ar8ml7tZAqL8962Q/HayWpr3
	 QYtSs9vYphYtr2EC1+HuBy1A0lg4eFjtP2WeCeey5USxIlK3+YIFa7o1h73+BmJ8MMWbp
	 GCaakJMzPqrkw9s5xLnfeZxQDcfSWCZQOEWsi7JsFTjhVJZn2vC3m6iRX3MwS7een4ona
	 lbilLu74VBk1cjSLiBUh5q2x7lYgA8sN/o+1OlSSRU07uou8r2tk1DDWezkI6SyGaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pDmd3QKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34829606A322;
	Fri,  4 Dec 2026 11:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pDmd3QKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D90B1F000C2;
	Fri,  4 Dec 2026 11:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382173;
	bh=L4v/uWxiRrCuvHeUKSUeO6eiy9M/gGdqbM3Hu/SdJqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pDmd3QKwjiqPfCXTeDZr2ic8MMe8NNRXZJVVd7O2g6WSRS8FCi/vDQ10qAjaJXijO
	 FdEkD5NYn1GaOtZ7bL+64ZOEQ1EM8zhAvQfzIlfQsauPw9/KtbyT15FynakmBHRr5c
	 vUqWpz2CIc+Z59aVRq0/ABLfEFIO9SYmUBI5N1t0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 340/703] drm/i915/pps: Hold a TypeC link reference for PPS VDD
Date: Fri,  4 Dec 2026 19:03:59 +0900
Message-ID: <20261204100636.830991497@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit 2e28d9e416d3e9cfd3cb90addc2b0107fa000c33 upstream.

On TypeC ports, the AUX power domain reference held for PPS VDD requires
the TypeC mode to remain unchanged. Hold a TypeC link reference for the
lifetime of the PPS VDD power reference.

This prepares for an upcoming change that will use the TypeC port type
for eDP on TypeC ports. Allow the additional PPS link reference when
sanitizing the TypeC mode.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-3-imre.deak@intel.com
(cherry picked from commit 3e2444989824139e342aa9affd10cd920255aabc)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_pps.c |   14 ++++++++++++++
 drivers/gpu/drm/i915/display/intel_tc.c  |    9 +++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_pps.c
+++ b/drivers/gpu/drm/i915/display/intel_pps.c
@@ -23,6 +23,7 @@
 #include "intel_pps.h"
 #include "intel_pps_regs.h"
 #include "intel_quirks.h"
+#include "intel_tc.h"
 
 static void vlv_steal_power_sequencer(struct intel_display *display,
 				      enum pipe pipe);
@@ -761,6 +762,9 @@ bool intel_pps_vdd_on_unlocked(struct in
 	if (edp_have_panel_vdd(intel_dp))
 		return need_to_disable;
 
+	if (intel_encoder_is_tc(&dig_port->base))
+		intel_tc_port_get_link(dig_port, 1);
+
 	drm_WARN_ON(display->drm, intel_dp->pps.vdd_wakeref);
 	intel_dp->pps.vdd_wakeref = intel_display_power_get(display,
 							    intel_aux_power_domain(dig_port));
@@ -868,6 +872,9 @@ static void intel_pps_vdd_off_sync_unloc
 	intel_display_power_put(display,
 				intel_aux_power_domain(dig_port),
 				fetch_and_zero(&intel_dp->pps.vdd_wakeref));
+
+	if (intel_encoder_is_tc(&dig_port->base))
+		intel_tc_port_put_link(dig_port);
 }
 
 void intel_pps_vdd_off_sync(struct intel_dp *intel_dp)
@@ -1077,6 +1084,9 @@ void intel_pps_off_unlocked(struct intel
 	intel_display_power_put(display,
 				intel_aux_power_domain(dig_port),
 				fetch_and_zero(&intel_dp->pps.vdd_wakeref));
+
+	if (intel_encoder_is_tc(&dig_port->base))
+		intel_tc_port_put_link(dig_port);
 }
 
 void intel_pps_off(struct intel_dp *intel_dp)
@@ -1354,6 +1364,10 @@ static void pps_vdd_init(struct intel_dp
 		    "[ENCODER:%d:%s] %s VDD left on by BIOS, adjusting state tracking\n",
 		    dig_port->base.base.base.id, dig_port->base.base.name,
 		    pps_name(intel_dp));
+
+	if (intel_encoder_is_tc(&dig_port->base))
+		intel_tc_port_get_link(dig_port, 1);
+
 	drm_WARN_ON(display->drm, intel_dp->pps.vdd_wakeref);
 	intel_dp->pps.vdd_wakeref = intel_display_power_get(display,
 							    intel_aux_power_domain(dig_port));
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -1676,7 +1676,7 @@ void intel_tc_port_sanitize_mode(struct
 
 	mutex_lock(&tc->lock);
 
-	drm_WARN_ON(display->drm, tc->link_refcount != 1);
+	drm_WARN_ON(display->drm, tc->link_refcount < 1);
 	if (!tc_port_has_active_streams(tc, crtc_state)) {
 		/*
 		 * TBT-alt is the default mode in any case the PHY ownership is not
@@ -1690,7 +1690,12 @@ void intel_tc_port_sanitize_mode(struct
 				    "Port %s: PHY left in %s mode on disabled port, disconnecting it\n",
 				    tc->port_name,
 				    tc_port_mode_name(tc->init_mode));
-		tc_phy_disconnect(tc);
+		/*
+		 * A link reference taken during a preceding (eDP) connector initialization will be
+		 * dropped later, also disconnecting the PHY.
+		 */
+		if (tc->link_refcount == 1)
+			tc_phy_disconnect(tc);
 		__intel_tc_port_put_link(tc);
 	}
 


