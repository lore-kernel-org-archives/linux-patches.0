Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440182;
	b=tauUYs0+obI8GXiZhQeZQbb8mZvliG0aM6pWrmY4kaK27lnF9CINvlvMJzYpPxszniud
	 MzKBSgMlCATes/2EjT5qQ1QpdACCwVT91aoZ3xI5fGbJL92KPhm6MklGE3gfVNvViewpY
	 OFAurgTkKYrSrliec13SjYV2e0WZzAyF4JpZ6WCpkESLZRLM0UKksvseRI3jA1UFbONZg
	 uKT9iBzubTrb7FGyXEtPQQPaPwKY7hl2fPYrP6N4qqJ8AfpmwPj38L9htlNFxf7vs4pkJ
	 XKi2hlNBu1NpUlb2TGdVbxzVzowfdN/lc5/UsdCzSIv/VIC4BD0cfvzbiE11EybeTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Rs9vGECe1IjS5xFLde6y0Mn+PlbwDPGTdJWqxAYr0x4=;
	b=OoW+3w2s6g33Bu/cuhO8rn2Wpp2H3zwCNovcm8Fht5GBbPFsw+j43EFj0aQ5ktV8y1t1
	 cWhrodTyAY9dykJuxY1T0dkHC4wAfHa2x2TQKV4V6AQQaiEZiiWEKTE446OiTshDlIvXg
	 aPrIsrsaAzyWoNeuwx+96hq8lDuhJL/nLuBV3gwi4LMBqJXk14xQdgvfspvlTWpf0zI2e
	 ejcdEsb4AbR3tLs8yoXdYfegXMq0RbKsKfVA12zQDi8Gid9/ilW4Vys32OovZ1N08P1G+
	 C5fa/OLswzRa+1tcVs1drGA8ANDW/N5djOJfxA1Y433sGYx5LW1D3Z+yhvOUkT2/9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tg8M2k0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC0C606A681;
	Wed, 16 Dec 2026 16:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tg8M2k0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CF01F0156D;
	Wed, 16 Dec 2026 16:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440181;
	bh=Rs9vGECe1IjS5xFLde6y0Mn+PlbwDPGTdJWqxAYr0x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tg8M2k0earqsnC2t/MXRmWcmdPslIjS0EvUXvHxw4jNBhoOPMF9l0xrZpB427cX+c
	 vxVwgLENr5GgqiiU54ig5J5MunH8Rw6HxivIYodKpYE80iPDX/autNQwIzM+de/ADr
	 Pw/vVxaTAkqTIF6LP8Xczdznfb6jngID/cUSmDjE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 924/986] drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
Date: Wed, 16 Dec 2026 15:53:03 +0100
Message-ID: <20261216145351.124446041@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Suraj Kandpal <suraj.kandpal@intel.com>

[ Upstream commit 876c9f9097e94af6d85b102d4b3487240c8aae5c ]

The panel target luminance is only meaningful when the panel is in
DPCD backlight control mode. When GOP leaves the panel in PWM mode we
read it as 0 and enable the backlight at 0 nits, leaving the screen
black until userspace restores the brightness.

Read the luminance from DPCD only in DPCD mode. Otherwise convert the
current PWM level to nits, falling back to max if the PWM is off.

Fixes: 8d502933ac20 ("drm/i915/backlight: Setup nits based luminance via VESA")
Cc: stable@vger.kernel.org # v6.18+
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15671
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
Link: https://patch.msgid.link/20261207064102.1508207-1-suraj.kandpal@intel.com
(cherry picked from commit 996fd57f7904b1031a337eb37c09de2ba58e87a3)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c |   23 ++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -525,6 +525,20 @@ static void intel_dp_aux_vesa_disable_ba
 						    intel_backlight_invert_pwm_level(connector, 0));
 }
 
+static u32 intel_dp_aux_vesa_level_from_pwm(struct intel_connector *connector, enum pipe pipe)
+{
+	struct intel_panel *panel = &connector->panel;
+	u32 level;
+
+	if (!panel->backlight.pwm_enabled)
+		return panel->backlight.max;
+
+	level = intel_backlight_level_from_pwm(connector,
+					       panel->backlight.pwm_funcs->get(connector, pipe));
+
+	return level > panel->backlight.min ? level : panel->backlight.max;
+}
+
 static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector, enum pipe pipe)
 {
 	struct intel_display *display = to_intel_display(connector);
@@ -574,8 +588,13 @@ static int intel_dp_aux_vesa_setup_backl
 			panel->backlight.max = 512;
 			panel->backlight.min = 0;
 		}
-		panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
-		panel->backlight.enabled = panel->backlight.level != 0;
+		if (current_mode == DP_EDP_BACKLIGHT_CONTROL_MODE_DPCD) {
+			panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
+			panel->backlight.enabled = panel->backlight.level != 0;
+		} else {
+			panel->backlight.level = intel_dp_aux_vesa_level_from_pwm(connector, pipe);
+			panel->backlight.enabled = false;
+		}
 	} else if (panel->backlight.edp.vesa.info.aux_set) {
 		panel->backlight.max = panel->backlight.edp.vesa.info.max;
 		panel->backlight.min = 0;


