Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433105;
	b=mUhdjgpQc2ons90NzDJO3y3PlcCnYZJtPHEPJ4PGw7cNFv/rSRCKfVCqMfZGd8GY0kYK
	 Vr5xDIrMyQ1JNenVP6JV9M47ERL+lSLogU1nKtZAuTeNpuP6YmXFCe2ne2Efy1MFTw6G4
	 BCxgqj+7royESzuJ0ah9ktuVGR77dD0HfX7SbX6qRnimnD3RhtTmNAVzrPDi6S/I4x2qX
	 jzQ1KNJ217MXsOs+SB9gBPQKkVsVqr7VYV9TFKlCpSPVjlcSPYIQvA3078JOYiDNzaGVl
	 r/ZnD/gVza7ZUmtf/myKjmE0QLfLePjTrBmALGVH4OjSpU6Ic3nIZ0sg1R+/L0Rv0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DC8S/pj3BHS7O50LflUy1+dUNbJQpxj5w9RvexELbsc=;
	b=Lvvbg87tdk86f5Wv29tAs+gZIjUzy4LkxD3I5+1bTMmZqmffTCJfXrUS329MSVyli4wS
	 EQ4j+NBB79LeqUpIew1FCU24gPKu99cljDMpKAmqC0ZbdaNIu74G1C3L3qjj2041rA2pl
	 G09cFvgy+IWGtqYGwDr81uZejEUfda6MqIZggKi5YFtmrl55/rekn6/q/Q+Eq43dw5Fmt
	 Ehjv+WsWBGbnWAqt+gvdlm44yNfEXghjUDj0soaeT4P3zdb672N1HLOwYax+GeDiUBldY
	 /GDWdAJdNwzp0frLIECtX3U9CTOjz0W7z5kiM3iDBxt3fY7+cXC4YwHNfI8O8fHfNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mg1Idf7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B18606A326;
	Wed, 16 Dec 2026 14:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mg1Idf7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4A01F01566;
	Wed, 16 Dec 2026 14:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433105;
	bh=DC8S/pj3BHS7O50LflUy1+dUNbJQpxj5w9RvexELbsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mg1Idf7d9G2RmfUDUnGN6VXmrmWa7N6yYstzvIbJ/YLCZmhDAOG6fOEu09Ej72ozl
	 ncs3EhYyI4VV9Ta6drztNKxd8np/XbnBciR97tveZrHglCkXZfOSvdYgEL98/50g02
	 hQ3Ud7YCSxbCRgkUsRSLIo8BQjUUNe5Ef3qZNDUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Lee Shawn C <shawn.c.lee@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0087/1124] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
Date: Wed, 16 Dec 2026 15:37:08 +0100
Message-ID: <20261216145344.816214563@linuxfoundation.org>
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

From: Lee Shawn C <shawn.c.lee@intel.com>

[ Upstream commit 9090dc915f4ce7fb531a305c823749d86f1dd329 ]

eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2, which is also
the default of DPCD 0x116 bit 3. Use it in the wake time
calculation instead of 1 x t2.

This fixes panel flickering seen on some panels when Panel Replay
is enabled.

v2: Add Fixes tag
v3: Update commit message

Fixes: da6a9836ac09 ("drm/i915/psr: Calculate aux less wake time")
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Link: https://patch.msgid.link/20261203103822.585716-1-shawn.c.lee@intel.com
(cherry picked from commit 0f1447018365f7ef05feebcf2b7163113dae5193)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index f1383764b7028..40d365a414c56 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -91,7 +91,7 @@ static int get_lfps_half_cycle_clocks(const struct intel_crtc_state *crtc_state)
  * The tLFPS_Period, Max term is 800ns
  * The tSilence, Max term is 180ns
  * The tPHY Establishment (a.k.a. t1) term is 50us
- * The tCDS term is 1 or 2 times t2
+ * The tCDS term is 2 times t2, it can be configurable
  * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
  * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
  * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and
@@ -110,7 +110,7 @@ static int _lnl_compute_aux_less_wake_time(const struct intel_crtc_state *crtc_s
 	int tml_phy_lock = 1000 * 1000 * tps4 / crtc_state->port_clock;
 	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
 	int t2 = num_ml_phy_lock * tml_phy_lock;
-	int tcds = 1 * t2;
+	int tcds = 2 * t2;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + get_lfps_cycle_time(crtc_state) +
 			    SILENCE_PERIOD_TIME + t1 + tcds, 1000);
-- 
2.53.0



