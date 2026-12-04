Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383011;
	b=hpliRd87vUPdDh6StjkBsCWk0CuT9ttnTLOi/8NC51R8+AmDBptY2LTXscoso/VWjwZJ
	 IaTGyAUKQg0tNmwxUjFspr9gHPoTnNoEgW3mCvZKqptk8fcteiOlArK0cKu9MIBUyq/ln
	 2ij0HaOeNaUg4ntgRPBM5DsbRe+fxsq8oAE3M1nP52Nnvm9ODBFgWMJfimt53301V+px6
	 +Cu/mgzbh2PgI4RmIlUgPUaN9NEQuuZn31Q2R+/FzdUpFXunTKO0Au7yxAkZO48RYxYnz
	 AaD63AiKAbIsHrDbbsYmU9lCBOn5vj/QBcQXl917kA4FyMlZSwFPXbYfj25pyxPp9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383011;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGy/ZYd8WmAwwIQGzdfFhAPOFt1n9kvzwz+Zon0hXJw=;
	b=beOyoJqmRffqZXjRigWDJJd6DcBU61XfrdLpy7mDqAQLoEAJhFZXlbafeVgmsiBx+t46
	 OxIeTPrbKLNhVmKVw6PZBoG9dL42RMxePdFiS0pfexylcLeOf8cru93wioPNI4zfVlcKm
	 mmUKVciJLk14A4oXoH28/md0J8ad/GiYUOqaDYBukOPLVZ49XO0pidmoIg3EiUi9QjPLa
	 TLePY3f2WKCm4BRopPi8EvZ65Mg1hJbBoRjc/EtBTBYQT966OjP1Chs2xD5g9jDn9UOPc
	 Uhm1nRAvRCbWHH7cH8Gxr1KCG9PoIgAEiCCPBJDASdguxCvFyFjAohFWvssAGOQ3eUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s8sU+SUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC5C606A322;
	Fri,  4 Dec 2026 11:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s8sU+SUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677B91F000CE;
	Fri,  4 Dec 2026 11:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383010;
	bh=HGy/ZYd8WmAwwIQGzdfFhAPOFt1n9kvzwz+Zon0hXJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s8sU+SUGBaD2o8hmLypajlPRu2OckNjpCydMcVTGJ8y9a8cfQJNekitOnjQ/i3wMa
	 e2bUIXkJdL4Nwba5OzPN7302QJVgQYfgTwV8J3leYDzVBahNGfKAdtaVaVf2yGA//r
	 /k2/gkxFCQUIFRMbx3n8slqm7us4zfLQjUjz+bZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 689/703] drm/i915/tc: Add separate intel_tc_phy_port_to_tc() for TC DDI/PHY ports
Date: Fri,  4 Dec 2026 19:09:48 +0900
Message-ID: <20261204100646.165366203@linuxfoundation.org>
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

[ Upstream commit 8aa2945f049d7cfc7b3c9195a7341e8eb0d9c961 ]

intel_port_to_tc() returns the PORT_TC1..6 -> TC_PORT_1..6 mapping only
for DDI ports that are connected to a TypeC PHY. In some cases this
mapping is also required for TypeC DDI ports which are not connected to
a TypeC PHY. Such DDI ports are the PORT_TC1..4 ports on RKL/ADLS/BMG.

Add a separate intel_tc_phy_to_tc() helper to return the mapping for
ports connected to a TypeC PHY, and make all the current users - which
expect this semantic - call this helper. A follow-up change will need to
get the same mapping for TypeC DDI ports not connected to a TypeC PHY,
leave intel_port_to_tc() exported for that.

Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20251120172358.1282765-2-imre.deak@intel.com
Stable-dep-of: b8c29d1e64a7 ("drm/i915/ptl+: Fix TypeC detection for eDP on port B")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c     |    4 ++--
 drivers/gpu/drm/i915/display/intel_display.c |   23 +++++++++++++++++++----
 drivers/gpu/drm/i915/display/intel_display.h |    1 +
 3 files changed, 22 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -5082,7 +5082,7 @@ static const char *intel_ddi_encoder_nam
 			       port_name(port - PORT_D_XELPD + PORT_D),
 			       phy_name(phy));
 	} else if (DISPLAY_VER(display) >= 12) {
-		enum tc_port tc_port = intel_port_to_tc(display, port);
+		enum tc_port tc_port = intel_tc_phy_port_to_tc(display, port);
 
 		seq_buf_printf(s, "DDI %s%c/PHY %s%c",
 			       port >= PORT_TC1 ? "TC" : "",
@@ -5090,7 +5090,7 @@ static const char *intel_ddi_encoder_nam
 			       tc_port != TC_PORT_NONE ? "TC" : "",
 			       tc_port != TC_PORT_NONE ? tc_port_name(tc_port) : phy_name(phy));
 	} else if (DISPLAY_VER(display) >= 11) {
-		enum tc_port tc_port = intel_port_to_tc(display, port);
+		enum tc_port tc_port = intel_tc_phy_port_to_tc(display, port);
 
 		seq_buf_printf(s, "DDI %c%s/PHY %s%c",
 			       port_name(port),
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1886,17 +1886,32 @@ enum phy intel_port_to_phy(struct intel_
 }
 
 /* Prefer intel_encoder_to_tc() */
+/*
+ * Return TC_PORT_1..I915_MAX_TC_PORTS for any TypeC DDI port. The function
+ * can be also called for TypeC DDI ports not connected to a TypeC PHY such as
+ * the PORT_TC1..4 ports on RKL/ADLS/BMG.
+ */
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port)
 {
-	if (!intel_phy_is_tc(display, intel_port_to_phy(display, port)))
-		return TC_PORT_NONE;
-
 	if (DISPLAY_VER(display) >= 12)
 		return TC_PORT_1 + port - PORT_TC1;
 	else
 		return TC_PORT_1 + port - PORT_C;
 }
 
+/*
+ * Return TC_PORT_1..I915_MAX_TC_PORTS for TypeC DDI ports connected to a TypeC PHY.
+ * Note that on RKL, ADLS, BMG the PORT_TC1..4 ports are connected to a non-TypeC
+ * PHY, so on those platforms the function returns TC_PORT_NONE.
+ */
+enum tc_port intel_tc_phy_port_to_tc(struct intel_display *display, enum port port)
+{
+	if (!intel_phy_is_tc(display, intel_port_to_phy(display, port)))
+		return TC_PORT_NONE;
+
+	return intel_port_to_tc(display, port);
+}
+
 enum phy intel_encoder_to_phy(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
@@ -1929,7 +1944,7 @@ enum tc_port intel_encoder_to_tc(struct
 {
 	struct intel_display *display = to_intel_display(encoder);
 
-	return intel_port_to_tc(display, encoder->port);
+	return intel_tc_phy_port_to_tc(display, encoder->port);
 }
 
 enum intel_display_power_domain
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -450,6 +450,7 @@ bool intel_phy_is_combo(struct intel_dis
 bool intel_phy_is_tc(struct intel_display *display, enum phy phy);
 bool intel_phy_is_snps(struct intel_display *display, enum phy phy);
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port);
+enum tc_port intel_tc_phy_port_to_tc(struct intel_display *display, enum port port);
 
 enum phy intel_encoder_to_phy(struct intel_encoder *encoder);
 bool intel_encoder_is_combo(struct intel_encoder *encoder);


