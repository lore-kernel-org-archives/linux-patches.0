Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383677;
	b=we3qZi26ejYTf/WzJkQSvIT+xN7JXzCIQIb9mNmUE7ZwDJIH/c+68uxVZ3qFtvj8i1Sd
	 zB5MgfdbZ3+RZMgFe1rT+i6LX69rhn/tGp2XckHbJ3FBXBeode/bXmN2dSnISYfQGbIWX
	 tYucmeM2mpJp3Zym/s8PQASnRWXBY1rbnoD41Fd8rbxuWfdKpxhn8z11kGuFrcEcW0cCH
	 c21b7M5pQWYPCa+ni+qF/hwj7KrTyYYESxPnzCaLTBCxBT0wLiIfw+Y2cF01/N7I/29O0
	 CPoeLDCvTerIKjEnS/5e8Ii91P0oDgFLQqcG06qISAwFB/CwStEyobfbeDc/NHpZpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gtVdYPUbYMNneHvVg6yzRlvLE8UtXxhyMOjONUU+8Dc=;
	b=pi/e/25Dei9iLAFFrACqFgXYbC8trdknkXHaPi9OxUFlmPGuJb0AqoX/1wc3vDhGWFIw
	 K4OwBpKQr6mldt/uPSXfi5MLvDoljXRpaEUAS6d3Cdgaa5+wEmbWDlSDDdgLbe+TdFSsW
	 jYROc3z+NcWiOmXQCCwexoSh7NQtqo8u6tKFzuly7kDGt1ea6ctBlAbLaeCoeh6R7IEZW
	 F27CFu7dBaQGrgRWDiHAutgCDvshcokAd744wKfpkpNp6THynoku/CpWSLqyQU5Vy5TaW
	 XNyJljEn79O1ymL11TBQIq5axN4GVx/7vJ7OxsPhvSDxxPuVEH9NROg8RS6htw/DChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OeKvRVDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DF0606A33F;
	Fri,  4 Dec 2026 11:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OeKvRVDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A531F00A02;
	Fri,  4 Dec 2026 11:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383676;
	bh=gtVdYPUbYMNneHvVg6yzRlvLE8UtXxhyMOjONUU+8Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OeKvRVDEWFUH6pTebM/EgBB88FTItm0ztQIAT0qK76HpRqiKrlPhMfxW5n4cCmJqj
	 Gfr6iS/ijvoPHQ3HEZYbjkkilkV5O1Ut7kiSpQeuj00xcTZNA5Kgd7nO+zwPD3dAUc
	 WaUwdYkAk2qIs8Cr/Bf+1Xq2vbQweKSd7VjgcKzo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.12 322/555] drm/i915/pps: Reset PPS state after TypeC port init on resume
Date: Fri,  4 Dec 2026 19:06:05 +0900
Message-ID: <20261204100621.863604716@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Imre Deak <imre.deak@intel.com>

commit af8b4d4817678a255ee310dbca983193cc09a075 upstream.

Resetting the PPS state involves acquiring an AUX power domain
reference. On TypeC ports, the AUX power domain depends on the TypeC
mode of the port using the PPS.

An upcoming change will set the port/PHY type to TypeC for eDP ports on
PTL+ platforms with an eDP DDI mapped to a TypeC PHY. Prepare for this by
resetting the PPS state on resume only after initializing the port's
TypeC mode.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-4-imre.deak@intel.com
(cherry picked from commit 43eb42b332fe48ab8649bd5e4e0ef351473d8a4a)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4392,10 +4392,10 @@ static void intel_ddi_encoder_reset(stru
 
 	intel_dp->reset_link_params = true;
 
-	intel_pps_encoder_reset(intel_dp);
-
 	if (intel_encoder_is_tc(&dig_port->base))
 		intel_tc_port_init_mode(dig_port);
+
+	intel_pps_encoder_reset(intel_dp);
 }
 
 static int intel_ddi_encoder_late_register(struct drm_encoder *_encoder)


