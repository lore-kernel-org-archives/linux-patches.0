Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440179;
	b=d+1x9nOEKljARsWAqA5dk+21eNraoDmO1Am6RQRC9iBnFNIzGDh9w2Mlr0dxsm5umzu1
	 Dt0LbGJrZt3oMRGfnTgcvsNTPndqC/vl2fOtNcJIDSVpynVcnDN3wS/AZVfK97EwG9I3G
	 bz9nTVtrXpmnbz8zaoA2gSH1ccDeg2t6+FNpO5Q9xxIuQliZ6JvRr59k3djLdqD3+9GI9
	 FKA1euM3T53AL43O/pjlkmBRmQIjF6AQB3efNCmLKQmDtRVH5fh+RPjq2vttV/D1SI28f
	 2X1B8pTnSXPVc5UOjxIBR+UFpa0x6DdkQDMtLIfoUbigIw6vcrsA4wT2G1J62NeRzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=POGIcWGC6lLm98DVSwdnOuQ+Q63+Y7WdpewCltqmUWg=;
	b=SpXbWXhkfO0aPdtL2l4FCe9o1te30iPLFuiMMo+UoiajO0g9LOsaBoHveNbtG2wso5eY
	 pPbg0oU73KkmA1GR4FwTZMkrSGUHTTRNGcjs75CuuVz4YU+TbzqWRQxvKye2cgaNSzYuO
	 XR8ZnSuLMoOhvTC/RJZpxAjMeArjouYFprArNF4It6KIiFSOSDTbZTwEgVSxLyj5mWCOH
	 sSFaYAaKOrba+MoGrifbS3Zq+/qP/1qz569j8kagDiXZJB8RPSBlRdvm/E8bXJyOMEAjL
	 iYttvLFjnNYipGdqcPelQ9Ayhf4wGso55DG+PwTMNYDEu03RXTNZJIJMhA4HoX3yZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9d0SX1a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401AD606A68A;
	Wed, 16 Dec 2026 16:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9d0SX1a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562121F0156C;
	Wed, 16 Dec 2026 16:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440178;
	bh=POGIcWGC6lLm98DVSwdnOuQ+Q63+Y7WdpewCltqmUWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9d0SX1aFx2ITEvTYXOXgVolLdtdwff358/qmeW/4kGDXF7w5+WohHudsJvAW1RmG
	 m7cge3KP/CWv13S6ZnE6pvtCXGUeeC7jppm2sWAjAH6MKU5Y3dZXaEGB6byMiSraow
	 8Ed/JTGqUOKwoNrf7QZejuytGLw1xukM1hKG+K9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 923/986] drm/i915/backlight: Provide clear description on how backlight level is controlled
Date: Wed, 16 Dec 2026 15:53:02 +0100
Message-ID: <20261216145351.101129633@linuxfoundation.org>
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

From: Suraj Kandpal <suraj.kandpal@intel.com>

[ Upstream commit 7dbfba0ba0b99661266c93cd9025d47197241511 ]

Currently it takes us multiple log prints to arrive at the conclusion
on how we are actually controlling backlight level. Make the logging
concise.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
Link: https://patch.msgid.link/20260302040613.3324049-8-suraj.kandpal@intel.com
Stable-dep-of: 876c9f9097e9 ("drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c |   19 +++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -368,6 +368,16 @@ static const char *dpcd_vs_pwm_str(bool
 	return aux ? "DPCD" : "PWM";
 }
 
+static const char *backlight_unit_str(struct intel_panel *panel)
+{
+	if (panel->backlight.edp.vesa.info.luminance_set)
+		return "NITS";
+	else if (panel->backlight.edp.vesa.info.aux_set)
+		return "Brightness %";
+	else
+		return "PWM";
+}
+
 static void
 intel_dp_aux_write_panel_luminance_override(struct intel_connector *connector)
 {
@@ -539,9 +549,11 @@ static int intel_dp_aux_vesa_setup_backl
 		    connector->base.base.id, connector->base.name,
 		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_enable));
 	drm_dbg_kms(display->drm,
-		    "[CONNECTOR:%d:%s] AUX VESA backlight level is controlled through %s\n",
+		    "[CONNECTOR:%d:%s] AUX VESA backlight level is controlled through %s using %s values\n",
 		    connector->base.base.id, connector->base.name,
-		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_set));
+		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_set ||
+				    panel->backlight.edp.vesa.info.luminance_set),
+		    backlight_unit_str(panel));
 
 	if (!panel->backlight.edp.vesa.info.aux_set ||
 	    !panel->backlight.edp.vesa.info.aux_enable) {
@@ -564,9 +576,6 @@ static int intel_dp_aux_vesa_setup_backl
 		}
 		panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
 		panel->backlight.enabled = panel->backlight.level != 0;
-		drm_dbg_kms(display->drm,
-			    "[CONNECTOR:%d:%s] AUX VESA Nits backlight level is controlled through DPCD\n",
-			    connector->base.base.id, connector->base.name);
 	} else if (panel->backlight.edp.vesa.info.aux_set) {
 		panel->backlight.max = panel->backlight.edp.vesa.info.max;
 		panel->backlight.min = 0;


