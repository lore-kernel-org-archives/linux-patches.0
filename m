Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435338;
	b=3pCtoAHWNexWZksVf5nTHgpsx1TizjdCJIbChnrnzhBTekC/v7VYQ3hnJYtymooHt8Fk
	 5xJDjNF40iKZKwphuQ3OnH7RS+CHzJrLFXv+FkpIJIRoAcu507K3BwRoiXxmD/3RhdphD
	 93jOqp2kaZazr4InGtWzmIUW2YIzWJhNhX1Bbl4/dbacN2Xzrc9hyQagX5zE+JCfxbcJU
	 Kpq0cgkgBGxGxZQP7Qhursbdd1+6JEcM5SYT5V0EMms0kcVS7bNv48mGHC5NG8C3qr+iF
	 Kj234pd0FEnR63Y2oSzTNvWnLXEutNOmW6u9mme7Jw6T381QotBtG42ENjWBSe5kk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2aFTd7+Kf5cfFHXH1NR9fdxMkAxO7rwh/9zr2MysCVw=;
	b=W4pFzI4WSfYXfUbVt1+rwkt97IWrYH14s0fZ36XoCmhsH9uh+ZxczXvzaKkxJd0xZvJI
	 lKEgyJldAeMbomdALKmO1bs5zxwHlOeLVEDhcZMdIbeQrVZZfAhcsYSvkhX/P6cZl+tNn
	 N97xZxxkdrsYDlnaPXcXp1E1VKKhgZqm/waCtaWl+kt8f550ZsX8aZr6R3eqPE0t99JwA
	 khnYYI9RzrAomhQwyQ/YFCAP0VXEKiKfQkbx5H0L5LQjR8toUi3VPUuGeLYGCToNlzSgY
	 +Wj1AQuSW2V03Iku6xS74fFXsk6lqBOjbq7cRXmED7VXrEXWm7DozSj2ue3xxA96T8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eM6E98/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E969606A31D;
	Wed, 16 Dec 2026 15:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eM6E98/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9C11F01566;
	Wed, 16 Dec 2026 15:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435338;
	bh=2aFTd7+Kf5cfFHXH1NR9fdxMkAxO7rwh/9zr2MysCVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eM6E98/cGXOuubiln+9Qaa4D4cl+9EvjBJo9YrUdirx/4tz9daHddoizv4JjFUt9F
	 F2PBFBK/ySBlz1ucksg690GBA3LPfnMrLeEUywh0NSCtIC9Q6O1pqj5LOFRvfVHvpU
	 vim8xPIOEWM2L3BIScYy+CkKVyD2W6c7iSF7zcjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Xiao Lu <xiaolu.xie@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0665/1124] drm/i915/dip: Write the DIP header last
Date: Wed, 16 Dec 2026 15:46:46 +0100
Message-ID: <20261216145359.340285439@linuxfoundation.org>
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

From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

commit 05a8c5ba73a4ff24b76dca0bc1d3bacb638d7def upstream.

On platforms with SDP transmission line registers, the packets anchored
to them are double buffered in the transcoder (TC) clock domain. The packet
registers are in the core display (CD) clock domain and the whole packet is
clock crossed on the write of the header (dword 0), so Bspec requires the
data to be programmed first and the header last.

hsw_write_infoframe() writes the header first, so the packet is crossed
before its payload is in place and the previous payload keeps being sent.
This hits the AS SDP, and the VSC SDP whenever an AS SDP is enabled, which
is whenever VRR is possible since commit 6a1712052859 ("drm/i915/dp: Enable
AS SDP whenever VRR is possible or PR !async"). With CMN_SDP_TL, enabled by
commit bfa597238073 ("drm/i915/dip: Enable Common SDP Transmission line"),
it also hits the GMP and VSC SDPs: on NVL, entering HDR on an eDP panel
leaves the image discoloured and scaled until the headers are rewritten.

Write the payload, including the ECC zero fill, first and the header last
for all packets. Packets double buffered in the CD domain have no ordering
requirement and Bspec recommends using the same order for all packets, so
use it on all platforms.

v2: Always write the header last, without the platform check. (Ville)

Bspec: 75640, 71197, 74384
Fixes: e1123e617e51 ("drm/i915/vrr: Program EMP_AS_SDP_TL for DP AS SDP")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17732
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9746
Cc: <stable@vger.kernel.org> # v6.17+
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Xiao Lu <xiaolu.xie@intel.com>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Link: https://patch.msgid.link/20261113074849.30768-1-chaitanya.kumar.borah@intel.com
(cherry picked from commit ac7db76062c72cf95c713eb48788f08cbcf18f11)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_hdmi.c |   17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -535,18 +535,27 @@ void hsw_write_infoframe(struct intel_en
 	val &= ~hsw_infoframe_enable(type);
 	intel_de_write(display, ctl_reg, val);
 
-	for (i = 0; i < len; i += 4) {
+	/* Program the payload first, the header (dword 0) is written last. */
+	for (i = 4; i < len; i += 4)
 		intel_de_write(display,
 			       hsw_dip_data_reg(display, cpu_transcoder, type, i >> 2),
-			       *data);
-		data++;
-	}
+			       data[i >> 2]);
 	/* Write every possible data byte to force correct ECC calculation. */
 	for (; i < data_size; i += 4)
 		intel_de_write(display,
 			       hsw_dip_data_reg(display, cpu_transcoder, type, i >> 2),
 			       0);
 
+	/*
+	 * Packets double buffered in the transcoder clock domain are clock
+	 * crossed on the write of the header, so it has to come after the
+	 * payload. Packets double buffered in the core display clock domain
+	 * have no ordering requirement, so use the same order for all of them.
+	 */
+	intel_de_write(display,
+		       hsw_dip_data_reg(display, cpu_transcoder, type, 0),
+		       data[0]);
+
 	/* Wa_14013475917 */
 	if (!(IS_DISPLAY_VER(display, 13, 14) && crtc_state->has_psr &&
 	      !crtc_state->has_panel_replay && type == DP_SDP_VSC))


