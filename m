Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380613;
	b=L0rwnWObSaDhjZwrBY8KH57AQBeN7PwSUi+hm9rqsByO9Rlv2KIgiEctMHYchi8ta72i
	 kU0MoBrXxHLEXYrsmjwPNX44L42/4CTFfXf9BZmwE51VjnfgtfEuHfGgixRnum2sT7B7u
	 ROd1CTbxO+SAJJ05Bdh/U/+8KIaVyWhO8UTvKF2jeCeuxMpX+6aIHtPJYU5SkxIN8AO4P
	 hQodB7L3gRRsEX0GNzEqTl8oW0ETb7oehvQPmwRXKuVDuv2UZ8aajzNrqXhycU+J1s84A
	 TVD7c5OsPV7pYyXtf9fmHs6214qlRpvigxwyGx8UGH2kS0SrKkC0M0wjXvBWRocnqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9+UMU3WVKrhZD170Snr4d3RBycIn8V4cXda6UE/rXy8=;
	b=yTT6ZkhrPA3PUxFl8PaAYR9QWEykWFzJaeB2NrK9u0HvlDDdLWhshJCD+xiJ+FXKBGty
	 7OJEzz5uizMUJ2XzcwwBM2dXezjYCwSb1j3JlcKS79rinBV/iCzaG71rp7ai6tpvXnZG9
	 9avm8VsNZENRSMqUDYfPzHsBIFCx3cR7MtwNPBujSRElz6XPbTNTj95MPlO8/y65+JHP/
	 MtNSQpYnHja1Eex2DUZbtWe/9wC8V6EhOTUJoVYu8bQZZjdiMv5dbiaATmlMVjbqH4745
	 YQoh/EAtPQR5ywl16D5vNBpBRMMyiMPgr47ryRftHgmoEPNQvE1pZ85+chQx1XbM58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW0dWVHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62F6606A681;
	Fri,  4 Dec 2026 10:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW0dWVHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F001F000C2;
	Fri,  4 Dec 2026 10:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380613;
	bh=9+UMU3WVKrhZD170Snr4d3RBycIn8V4cXda6UE/rXy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DW0dWVHyNCkAeVdduCVx1BiwkKWcuAZW26ijFEjGKFmr8OwAfZRbczyJPANWowJiT
	 d1bdOIBCSfp7Fulu9+nQjaWy7gyPd4NT80YAx6iMA9RqKuKWmtCiN4r87N21FMqj18
	 VwoVhbr+5AkriOwiYDdIBPYBO0D11h+8vzBxD50Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 348/742] drm/i915/ptl+: Fix TypeC detection for eDP on port B
Date: Fri,  4 Dec 2026 19:03:32 +0900
Message-ID: <20261204100644.311791517@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit b8c29d1e64a712decce01e3671bf7e6ec6bd70a0 upstream.

On PTL+ platforms with eDP on TypeC, port B's DDI is connected to a C20
TypeC PHY. Identify PHY B as TypeC and map port B to TC_PORT_1 when eDP
TypeC support is enabled.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9196
CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-7-imre.deak@intel.com
(cherry picked from commit 20e3d954f70486bf14000fc1a6dac7c34e6e4f07)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_display.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1843,6 +1843,11 @@ bool intel_phy_is_combo(struct intel_dis
 		return false;
 }
 
+static bool intel_phy_is_edp_on_tc(struct intel_display *display, enum phy phy)
+{
+	return DISPLAY_RUNTIME_INFO(display)->edp_typec_support && phy == PHY_B;
+}
+
 /*
  * This function returns true if the DDI port respective to the PHY enumeration
  * is a Type-C capable port.
@@ -1863,6 +1868,9 @@ bool intel_phy_is_tc(struct intel_displa
 	if (display->platform.dgfx)
 		return false;
 
+	if (intel_phy_is_edp_on_tc(display, phy))
+		return true;
+
 	if (DISPLAY_VER(display) >= 13)
 		return phy >= PHY_F && phy <= PHY_I;
 	else if (display->platform.tigerlake)
@@ -1909,6 +1917,9 @@ enum phy intel_port_to_phy(struct intel_
  */
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port)
 {
+	if (intel_phy_is_edp_on_tc(display, intel_port_to_phy(display, port)))
+		return TC_PORT_1;
+
 	if (DISPLAY_VER(display) >= 12)
 		return TC_PORT_1 + port - PORT_TC1;
 	else


