Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435335;
	b=sDJ9FoOKnKkrv+CgNJqzaOKOE2FlzEox/wYQrA1a7Ojg+B0jxJNaP1XMxbYp5lfyMhWv
	 JQsPXt1LvCDP3n2vIW7J9SOcJEjDaVm5an5y7RgDlAzxuR2DDSD6wDtp5Sa/lavCs0nT+
	 fOsos2je/jB2JStm9+2eRoUzo46dadTjx+WmNBRdec0apR+ZYz/kOGPvyqAhPv2ARUQwW
	 VRswqI80xlE881YbrI65XD19dgxquekuU2HWYhSLIcOx6GqJ5inlxxleOvxt6/yxgKToo
	 Ei51FzSUpXAxcxCk3JQ7tipwbQLjA9bLwsAOWanQOi6xWIT0D9iHIFBJWkHi6j+ej1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MU80qIVoVBrq2UBB8x4Q8w0uh+tlAUI+SFPpdFSQQS0=;
	b=lZvfq37SO6sW0xvge47JUFf548eNrlZ8MupEHv+vXrxPZnrm9L+gaCpDmq8MV8OElJGg
	 M+lFcQ3HjhkgmvZnfgP6I0VYfatgdS7rMsOVyVtsF75VPdr7QgxWi7J4Fuzak+YBhxEJc
	 qNOl4xsrmM0JTe7+jf0dstoMI8TRNdqT4dYLAU26H7nJGfM5QTFQsAmlYuaqUfEyCmKxO
	 bXlY/THYaH4OA8yQS0phCkfU1p0mhBN+3UuYdO208SFZ/8SN1xk/h8c5B+VNrxFcp4TYt
	 EQYr59GgZ2cqlN86dFiiNr+vhsreuIm+p4UnRH/TZWh5YDQKCCgY3XAtzwkDrZLyVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kl2zgL5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE74606A31D;
	Wed, 16 Dec 2026 15:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kl2zgL5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0491F00936;
	Wed, 16 Dec 2026 15:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435335;
	bh=MU80qIVoVBrq2UBB8x4Q8w0uh+tlAUI+SFPpdFSQQS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kl2zgL5SHcfHGej2WrHt8nSRzXw+w3eDfknxQJPSq9bkwr2qTo/zeAoKO5g/DC+sl
	 oYuIUI2ZvP3thzgc5MSIDquIXneJZeiFUYX3GjQdJ5sy70TaCpJZ4QPiFKOBEsljQE
	 b+46INfEJ0WUEBWNFfZh8dU+iOuT/7uYbI73zaAY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0664/1124] drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
Date: Wed, 16 Dec 2026 15:46:45 +0100
Message-ID: <20261216145359.312348769@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Suraj Kandpal <suraj.kandpal@intel.com>

commit 876c9f9097e94af6d85b102d4b3487240c8aae5c upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c |   23 ++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -528,6 +528,20 @@ static void intel_dp_aux_vesa_disable_ba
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
@@ -578,8 +592,13 @@ static int intel_dp_aux_vesa_setup_backl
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


