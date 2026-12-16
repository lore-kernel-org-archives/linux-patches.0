Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436548;
	b=GHWo9nOPARyFSto45u3ZEhIMdH33k2DCqjmro3u6gQflpo2vXlbzV5oVD8b3n4JiD7T/
	 hMLm+KLj+TT/5nAqgrHZ16hG1kgL949Ci2/nGYmRby5YK4IwjguhUYQD+2urfU4B1bVRc
	 FlIjGWGiUwkE3TasYadNaTo7SxLuR1O6GNgeRgwh/OPCP1j42MFcgCX7yzOQ6YIDTiJlH
	 0/q/Ql2TpCZ80wz3YQnAjiwaB6ZWlPau1Aisu+WE+N9+9i4iRJAypZR1OXh/MStBLG8Se
	 XwFBWFUQIZHd90dP63LtvgTwBK9cxFqJmqK+n9QNsjTcT8qn8kQjzvPC0CK7SE7zpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8zz7x37FVhXaoHabdQZWXFTPlHsewwXtda8Lo0Z7sUc=;
	b=J/l4dB5mktHm5hA6LUEnwx0vl0nUjnxWyEZgpx/iSBw5cNVnNSApY9ckrGLW3diwRmlH
	 BXChlvbNMPB7S13nahtrD3FbKNTEwcarS+f8RTk7v+2QTYqbj2NSbyIaxYWByEWsaLUoZ
	 XTEJwjY/W9rvo3UCrBc+S0uk2olqfjWX+xU8wvzInItbmGvNkFeteAMb1YNhnHLJCyCm5
	 JgDNyrirWGaxhcM07OiDkH0JNFnRUvs7kIJEoVTDqtR1bKrbTfcD0A0/MtFRdI/AMfaAA
	 ojD8chx0DP6bXa60tpCo31ENwY4Qqcr/3/0XPTsS2ZCZF0HzTctNBmkReEfoyIUIo7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E5+9mRo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D272606A320;
	Wed, 16 Dec 2026 15:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E5+9mRo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06D71F00936;
	Wed, 16 Dec 2026 15:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436548;
	bh=8zz7x37FVhXaoHabdQZWXFTPlHsewwXtda8Lo0Z7sUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E5+9mRo1arsi7VcgdZ7Q5FMYvbF/j1RYhQ8mSf0tT6y4mjPV1grcOgN9b4q9sIJ6S
	 /YkaNTIhsXtRbEuUasmSN6/vJ5AeA8zGSF0tKC0O0IekY91lwtRNgGmNvxq3HiSvBr
	 j6NYkoo5gwewzXMQ7V43KDLqnvJcr7PfZuUpimOc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1094/1124] drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 18
Date: Wed, 16 Dec 2026 15:53:55 +0100
Message-ID: <20261216145410.240472558@linuxfoundation.org>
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

From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

[ Upstream commit 202103f76df364623ef3f64303f4ed070d41476b ]

On Arrow Lake, VBT defaults the eDP pipe joiner enable bit to
disabled, and commit 650471948e49 ("drm/i915/dp: Avoid joiner for
eDP if not enabled in VBT") made the driver honor that default.

On the ASUS ROG Strix SCAR 18 (G835LXG), the bit in VBT is left to
the platform default instead of enabling it, even though the
3840x2400@240Hz panel requires the joiner to reach its native
mode. As a result the mode is pruned and the panel is limited to
120Hz.

Since the VBT bit cannot be relied upon globally for ARL (it is
needed to block the joiner on at least one other machine), add a
machine-specific quirk, to bypass the VBT restriction and allow the
joiner on this machine.

v2: set panel->vbt.edp.pipe_joiner_enable directly in intel_bios.c
(Jani)

Fixes: 650471948e49 ("drm/i915/dp: Avoid joiner for eDP if not enabled in VBT")
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: <stable@vger.kernel.org> # v7.1+
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16854
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Link: https://patch.msgid.link/20261113121106.3241899-1-ankit.k.nautiyal@intel.com
(cherry picked from commit 6d00cec4c9becea6540f75820bc0837d14ea7611)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_bios.c   |    5 +++++
 drivers/gpu/drm/i915/display/intel_quirks.c |   13 +++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h |    1 +
 3 files changed, 19 insertions(+)

--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -40,6 +40,7 @@
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
 #include "intel_gmbus.h"
+#include "intel_quirks.h"
 #include "intel_rom.h"
 #include "intel_vdsc.h"
 
@@ -1570,6 +1571,10 @@ parse_edp(struct intel_display *display,
 	if (display->vbt.version >= 261)
 		panel->vbt.edp.pipe_joiner_enable =
 			panel_bool(edp->pipe_joiner_enable, panel_type);
+
+	/* Some machines need the joiner regardless of what VBT says */
+	if (intel_has_quirk(display, QUIRK_ALLOW_EDP_JOINER))
+		panel->vbt.edp.pipe_joiner_enable = true;
 }
 
 static void
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -108,6 +108,16 @@ static void quirk_enable_dpcd_backlight(
 	drm_info(display->drm, "Applying Enable DPCD Backlight quirk\n");
 }
 
+/*
+ * VBT on some machines defaults the eDP pipe joiner to disabled even though
+ * the panel requires it to achieve its native mode, so allow it regardless.
+ */
+static void quirk_allow_edp_joiner(struct intel_display *display)
+{
+	intel_set_quirk(display, QUIRK_ALLOW_EDP_JOINER);
+	drm_info(display->drm, "Applying allow eDP joiner quirk\n");
+}
+
 struct intel_quirk {
 	int device;
 	int subsystem_vendor;
@@ -271,6 +281,9 @@ static struct intel_quirk intel_quirks[]
 	/* Xiaomi Book Pro 14 2026 */
 	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
 	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
+
+	/* ASUS ROG Strix SCAR 18 G835LXG */
+	{ 0x7d67, 0x1043, 0x3b29, quirk_allow_edp_joiner },
 };
 
 static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -24,6 +24,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_EDP_PANEL_REPLAY,
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
+	QUIRK_ALLOW_EDP_JOINER,
 };
 
 void intel_init_quirks(struct intel_display *display);


