Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439858;
	b=ijp9kit+gS/yaERbc36z7n5bbxCP4Saf3oJVYDkSZDKORpC785XoMg1ITXZHwI1ZdevA
	 h0r8nXBWyeqeIuB13C/zoIwIw22FilAN2RmhzuQTPHrAcGXawCyrADdy79O6SnzEkTp0z
	 HEGvX7WxDUubWTIl5nTO8N5zL1k2+s5zXi1LOAqBMmr8cqkMjOmJP4w9J0fVbdGV4sok8
	 fWKn1VSYwLEfS7NIPG763qmDZ3mG1f+IW1CDLrFAbw2Fa0Hh4uZlNr31VLs2CpZGn94aI
	 FUuUixd90LHaWF5pM86jBggfwr0/yuFvT9GlnnxlEpzoTbznKs0sQT3p/o80Fen1ayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TaWVOXM/PZf9nfnZVsYbNjGXgGOp0bsPkiRbggO0Y4s=;
	b=oTeexQg7kEMBj7n61iPMWyx0r9HZBnYItNn5eP5xXqciMOm1dJerxJCNCLWoX10px9Lb
	 sF8OBUx6OFsHRSXfgReVhpNU+PjBb6oi0M+2hUnOr/qa4iQ2RgLwUscMvi0CnSJNCtOG/
	 vcLcNUEIXTYEc5O+wz//oaHt8N0BQ5mhDzUGW7UfouzAqdfL5jGpwS11g+6+W+iWjJJpc
	 gN9Wg0HphcnFvgOXD/7Ekwh/KmqQLVPI5/jOwDsvptLyMrmGwF5ijMOisQwCo9feTbRWt
	 pwZhTkvW+NcCdpftFP0Ejn0tK45z5FUlnfaNhk45z1mmLmrXT5+LwrTjkqKBhvZ0A6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tRw3qLf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D0B606A31D;
	Wed, 16 Dec 2026 16:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tRw3qLf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1381F00936;
	Wed, 16 Dec 2026 16:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439858;
	bh=TaWVOXM/PZf9nfnZVsYbNjGXgGOp0bsPkiRbggO0Y4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tRw3qLf+R6OKya3a923K4N0C3G//yqkRnSbwAm+p7pEgBHQwMQqnVaTnRsCuo4whl
	 OXDTHcd6pkQ0wU94AkSNPijHIozbAAUVOfkHfAhiJjHqIuNvJaGHPh/Ye16qwKlbmr
	 zAGEVPe8SFmXptgMHDQ9bjy/EUxcIPhRqXVEsvT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 839/986] pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state
Date: Wed, 16 Dec 2026 15:51:38 +0100
Message-ID: <20261216145349.033166943@linuxfoundation.org>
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

From: Nils Büchner <nils@buechner.me>

commit 837951cb36555651c5693ba6302c76724fc68b3d upstream.

Commit 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until
sync_state") made genpd trust that a power domain already on at probe
time is correctly, fully initialized, and stopped forcing a real
power-off/power-on cycle for it until the devicetree provider's
sync_state() callback fires.

On the Juniper board (Acer Chromebook Spin 311, MT8183), the firmware
leaves the audio power domain in exactly this misleading state: genpd
reports it as on, so this new behavior never runs the real hardware
sequencing in scpsys_power_on() that clears the domain's AXI bus
protection. Register access to the AFE block over APB keeps working
normally, giving no obvious sign anything is wrong, but the memif DMA
engine's own bus transactions silently never complete: its current-
position register stays frozen at the value it was reset to, the
period-elapsed interrupt is never raised, and ALSA playback fails with
-EIO. The net effect is silent internal speakers on every boot.

This is the same class of problem already fixed for the MFG/GPU
domains in commit 818d56ac1d ("pmdomain: mediatek: Fix mt8183 hang on
boot"), which does not cover the audio domain. Apply the identical,
already-reviewed fix here: MTK_SCPD_KEEP_DEFAULT_OFF makes genpd start
the domain in GENPD_STATE_OFF instead of trusting the bootloader's
"on" state, so the AFE driver's own first pm_runtime resume triggers a
genuine power-on transition and actually runs the bus-protection
clear.

Root-caused with a git bisect across released kernel versions on real
Juniper hardware (audio works on v6.6, fails from v6.16 onward),
narrowing the regression down to this exact commit, and confirmed
fixed with speaker-test playback after applying this change.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Cc: stable@vger.kernel.org
Signed-off-by: Nils Büchner <nils@buechner.me>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/mediatek/mt8183-pm-domains.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mt8183-pm-domains.h b/drivers/pmdomain/mediatek/mt8183-pm-domains.h
index 5e33b8628e85..8e29e511713c 100644
--- a/drivers/pmdomain/mediatek/mt8183-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mt8183-pm-domains.h
@@ -22,6 +22,15 @@ static const struct scpsys_domain_data scpsys_domain_data_mt8183[] = {
 		.pwr_sta2nd_offs = 0x0184,
 		.sram_pdn_bits = GENMASK(11, 8),
 		.sram_pdn_ack_bits = GENMASK(15, 12),
+		/*
+		 * Depending on firmware, the audio domain may be left
+		 * partially on at boot, with genpd detecting it as on when
+		 * it isn't fully initialized. Force a real off/on cycle
+		 * instead of trusting that state, same as the MFG domains
+		 * in commit 818d56ac1d ("pmdomain: mediatek: Fix mt8183
+		 * hang on boot").
+		 */
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
 	},
 	[MT8183_POWER_DOMAIN_CONN] = {
 		.name = "conn",
-- 
2.56.1



