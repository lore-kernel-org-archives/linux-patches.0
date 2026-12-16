Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437884;
	b=I6cvbPMFZgoxaUINMl9oGBVaen5vXIY3iPqis4vjPOGaisw+V70GpGD9YCZ/C3lLXpXK
	 TQ7PiSoKFah0KVBAPEsNID0u14qXhfq/7Z5NLZ7NIWI5O73wdAIYwtWBiV7nMEQBlmCJD
	 vMpC0So+ploiT6BwD65OtAM8oiva538QqhlgQJERLusGdq8P5buXFB7XcfZdD0ywXIi/2
	 Y7ipCJ2BKg5lmO72c2QkEe5wMnPGt2BRecCRAV+RGF3KvK/q9QOcxY8/If0U/zzRIUjRn
	 pnCj4DahEb0gn77733OeICXzMFUgcBVSJQ3UgraDo3+/DHiNh30n9NCr2/ugtke51CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bcBqb6PnBhCIVzFv1hanPw8o4A9GEwsiwtz4hceOwlg=;
	b=gZM9g8Sw8o3eNE/2lCpxq7WpziY+GVBlCbJ3islsqO7F5/4p9bB+OFER+r8rK7/WYolT
	 JKxBoxHkJTaDuVFR47VftdzaUkDMOek7m4KJh4GulZFUYlDB1gFz0sDdoXXSeDCd/Yz0l
	 sGuu5P8lZM1O9WBzshmPDkyafZtARZ/jh65F5fKGkLfGp/eanwFilwmLB3WFzFwDjXshz
	 ckC14tag7T37lT5k9ukdnG9sXts+XJpdOT5QAEYHQ4BFHHdSDUA02vSDj0SXIP3R/JsrJ
	 Lhbp0n2IXvUCY1SP2a2ItqEGaDyAkYB8seQZZwlJr3dyN/NdUSor3+gvrVNTC4/0qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QEjWls5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C8B606A321;
	Wed, 16 Dec 2026 16:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QEjWls5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6011F00936;
	Wed, 16 Dec 2026 16:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437884;
	bh=bcBqb6PnBhCIVzFv1hanPw8o4A9GEwsiwtz4hceOwlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QEjWls5XgXGsM7ru1MSij/5wTfXUd4WdfnGuJTxfzDxYQsv7h+MKKZjS8uppGqKq0
	 2+03JVnWsmJgQEFs8uuQ4hvUfMM9U6ye7EetbVNCZHjIrILcUqtd8wQKxWmKmkkaCi
	 vJm4bt/eJD/c33vh8+o1Q59fxWxPn/Ax6xsCM98k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Lee Shawn C <shawn.c.lee@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 106/986] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
Date: Wed, 16 Dec 2026 15:39:25 +0100
Message-ID: <20261216145332.166436803@linuxfoundation.org>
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
index 2aed3861d8edd..232a19cec34b8 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -106,7 +106,7 @@ static int get_lfps_half_cycle_clocks(const struct intel_crtc_state *crtc_state)
  * The tLFPS_Period, Max term is 800ns
  * The tSilence, Max term is 180ns
  * The tPHY Establishment (a.k.a. t1) term is 50us
- * The tCDS term is 1 or 2 times t2
+ * The tCDS term is 2 times t2, it can be configurable
  * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
  * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
  * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and
@@ -125,7 +125,7 @@ static int _lnl_compute_aux_less_wake_time(const struct intel_crtc_state *crtc_s
 	int tml_phy_lock = 1000 * 1000 * tps4 / crtc_state->port_clock;
 	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
 	int t2 = num_ml_phy_lock * tml_phy_lock;
-	int tcds = 1 * t2;
+	int tcds = 2 * t2;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + get_lfps_cycle_time(crtc_state) +
 			    SILENCE_PERIOD_TIME + t1 + tcds, 1000);
-- 
2.53.0



