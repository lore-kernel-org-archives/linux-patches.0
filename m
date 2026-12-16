Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436279;
	b=tNbEWJ8vU/3sflHbdzW0OOLguOhbsLyFaUfYBqUgwH9Dtn2NYMk1mBbCeuocSJo2cdDd
	 VE6VxAnHiVL1NalAJijXTLgIRINrjuJbXYL13+U9Hnm6vHKkcMrYXNPa8QSDSFkCrtfWq
	 beePSiPHIJC4BSNKkssa6gAUNmPgQ2bjfRbEuDsfhH0pJ8UPIT2bQTdJiCUgwHz292JIP
	 80DwAwTKm6yczU5uPrpuX6dGs1dDg99k+Y4FM1/6gE1e9PA1+D1+Aoji/xhO6ccYceJjf
	 yySMOotyde4G9Apg+NqBiOfVWhdlWzT6+wdpcnBYoY5vPkr83aFq2he4xZohnZX4zLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NaMTBFIQW85y8tnhSFTcdGYg1I2XQgHRvwuq5G6tzUQ=;
	b=cTp0YWp6vQA+mBfy/NB2L4ouNxrd68mQcq35Qgns2TsIMGVtI83Ft8n63thXwhzCUG/1
	 aWoZyBAGQ7XX46Dcuxp5pTmZyF0fqX8HeCiTV29qDEwT30jGvGjDyqZDv+pOgt42O8EqQ
	 KsbHbCCTjKlEk3O7VeR7jfI8LoBpIwf6jkwTe537wXkb+eHhVCA5hxY5SuBxBU8SKB+oD
	 9JR3kLlm6y/ozoJrqgXnXtVAU/ii0U1SBV7g5iUueT6ZJw6AMfPvi3Hb4u5xmzPxyENpp
	 Y/Rsex9zu8CB/XvG4KDI7pDcFnF5QqxVXwvwPMQJagskuVAIBZJjNfi11Kbn1fED+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZNXlqSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06D1606A339;
	Wed, 16 Dec 2026 15:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DZNXlqSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7721F00936;
	Wed, 16 Dec 2026 15:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436279;
	bh=NaMTBFIQW85y8tnhSFTcdGYg1I2XQgHRvwuq5G6tzUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DZNXlqSxm3XAgkMjut3dFq5mIDJNtCxZhATZre1rPIM2N/Jcw0RKiGWFXobfPfaqD
	 SwohJOOJNtdSyAUdQ561Tq39Rhyz3sVqfKAE9OufyrahbRkXQOK9yKqoXSrY292jxZ
	 xqeqX21mKrpeCbcJnwLzUUYvx6TxSZx36yLDhPlE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 1000/1124] pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state
Date: Wed, 16 Dec 2026 15:52:21 +0100
Message-ID: <20261216145407.829696829@linuxfoundation.org>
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
 drivers/pmdomain/mediatek/mt8183-pm-domains.h |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/pmdomain/mediatek/mt8183-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mt8183-pm-domains.h
@@ -22,6 +22,15 @@ static const struct scpsys_domain_data s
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


