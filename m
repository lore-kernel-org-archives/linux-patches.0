Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440629;
	b=s42JkEtJoPY3ZdZD1xbQh8QYIyOcTak+AsR61nnPFCafrUPHvflJt7E0Xzk0Q2DAGZXD
	 k306IKTXZgLBbUkaRFirjUNDIOCxhErVSy/ki2svpmibBVKnJXusHkk70Jl7bdPgI7i3R
	 It/Afhs/MRHN7p8sed862s7CjUhE2tMvTfBgWeNKqKGByU8jXcD01wvNnQ7zwX2tPB9JT
	 Tw3QEwIoOLW8LDYYzWAWT++AZ1jpZGgH/v2qMk6nT0oViPfN5e1px6ypauqHwfa9hgojl
	 ZOTi9gn7y4SHxZWOOMRNnKLFjHdA27R02ZPdHkwO2SEzfLbKPcIN3XaEq4h3AhXOXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcBcF/j4Ch5mxtY2d1srRMEI24VdPHt90kfn1/O5chs=;
	b=VLxrhfDzwAaY8IpiKxw64H2p6byTrLaVTh6LDC8tjQkvgn+pAgxtVOhQV8hDCS1xODIj
	 VaOgaIoAVg2yMnMp9ctuiY6meAij/OmW70GXRxik3kP14WqG4HsM9BAMRHIeiPwJpaIIb
	 7uyOviWTwAAVY6BomOSUPe1HvNCTN/PEQjXL/zw8767V070qQZ2ZV5rClxuo+zaAWCELi
	 BLd2qnIkTlY8rYHBF7F+hDtOVOj+Vd0O8zAxe7NpC3LktZQQ8EkdB/YKfBjO7Z/REsGRV
	 Lihef2LSeV0fLOvA+rghMZDRvvyTYSXUNgaIDLlX5kEQVHSsIMWIPEwpr9UtvrcL+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glg5Sss3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F51606A320;
	Wed, 16 Dec 2026 17:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glg5Sss3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D3D1F01562;
	Wed, 16 Dec 2026 17:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440629;
	bh=TcBcF/j4Ch5mxtY2d1srRMEI24VdPHt90kfn1/O5chs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glg5Sss34YNOtpk2LUT+kKnC4nAVBPGe73Cf70LTfIPhK7nsMyZBo/ykjn9p5H/7n
	 l8I8OCDQyI1fDCyGTc410hUp2RaTBH9IG9W5LX9+f+YiFm/Tblj+UMVXFYD8aVjBvJ
	 RkFMDqFvg8AIqSS/l/dva6hRw/y0JYoPaoS2FPVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Lee Shawn C <shawn.c.lee@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 135/747] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
Date: Wed, 16 Dec 2026 15:43:25 +0100
Message-ID: <20261216145309.313899663@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 186cf4833f716..6e1c7edb9cb5b 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -108,7 +108,7 @@ static bool _lnl_get_silence_period_and_lfps_half_cycle(int link_rate,
  * The tLFPS_Period, Max term is 800ns
  * The tSilence, Max term is 180ns
  * The tPHY Establishment (a.k.a. t1) term is 50us
- * The tCDS term is 1 or 2 times t2
+ * The tCDS term is 2 times t2, it can be configurable
  * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
  * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
  * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and
@@ -129,7 +129,7 @@ static int _lnl_compute_aux_less_wake_time(int port_clock)
 	int tml_phy_lock = 1000 * 1000 * tps4 / port_clock;
 	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
 	int t2 = num_ml_phy_lock * tml_phy_lock;
-	int tcds = 1 * t2;
+	int tcds = 2 * t2;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + tlfps_period_max + tsilence_max +
 			    t1 + tcds, 1000);
-- 
2.53.0



