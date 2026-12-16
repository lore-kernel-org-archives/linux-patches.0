Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438994;
	b=HqRwR7B5YLavIa6hhnP5gIH99w53XTwjyyUAWHgvXOQVV4jYzsjpf7+tY2i9bQ2C3NzJ
	 b134AsWAAdYPdioKmI6tzHE07npfKh1C1r3uBos5ySjQGsD3Y5IuiLvFuLpYH6puF1Q2O
	 dgHULgBUpNcVjvCmUi8rP9Ol55BGa6J7H/BWL01Gxcg4rVCIXJInKFtEjxnWRSSpI1TkL
	 NddpmtZjCu5IWI12jUvboxuHghTQpCQ94rtOyM8tV/ENsbHMk4TaKYMUIDEP9d8WrdXbV
	 Y4cdAzG7ycBjiFALemsk80zuAmd7sIP24dc7EwfrAgHyrhC5zh1r7GuXnyslQadcZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfG+bsgvdGuKjlKEB6ioS5vF/LKgfCK2aVV5qDKzdbg=;
	b=VJuBBCHe/skZg1PurSiKa3lSbDUthsv2Ztax/dc97fKEJDHNiIZ7EgPDy2nCXciCL6X4
	 od6F8uqm/nP1Gtcs26rfg5OZsYiCuwGiUJ+GH/7q39LtYNZhtDGIMtBmc4FZmji/kMqpy
	 20KB/NTI2aIKYpTxksTDINSYJmgF/ARbvlj0YenYt4/t4vo4AERpc/5uFgOTxTnf6Pfkq
	 cpBYz2tB4xC0CRLftytQLx8XmgxIHTHC/ROGsdqsB6ELgdT0ll9ErjGHviwXXf2vDuz49
	 gw6XhHqh56ERjEhwejUujlIJXOGbnKD+CXF6eP/2DHrbHokAikcKhj8GJnjstAwjKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRHl4dDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E8C606A320;
	Wed, 16 Dec 2026 16:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRHl4dDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3071F01562;
	Wed, 16 Dec 2026 16:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438994;
	bh=IfG+bsgvdGuKjlKEB6ioS5vF/LKgfCK2aVV5qDKzdbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRHl4dDwczaxyowI4QBpRTSQ2DFkMq/a/Cc8XuSvzxvSkknR6FmU2517qTsdUDAHH
	 j2JaB1vW2syGaleTNvVOMfAHyGFk8FIjalBh2edia1rSv/Qjkz1JBKr7dV7cA1Kspi
	 TueK6SoGW4tI7OLfwbWOZD9lAwWTRP08Bfq4kqfI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Wenjing Liu <wenjing.liu@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Zhikai Zhai <zhikai.zhai@amd.com>,
	James Lin <pinglei.lin@amd.com>
Subject: [PATCH 6.18 540/986] drm/amd/display: Power up eDP when detect link
Date: Wed, 16 Dec 2026 15:46:39 +0100
Message-ID: <20261216145341.903717394@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhikai Zhai <zhikai.zhai@amd.com>

commit 44ccd294f3fa7b216a1399e9700464efedd342ff upstream.

[WHY]
Previously we would start the asynchronous detection
timer after resuming from S0i3, the sequence for
eDP power up when resume from S0i3 is:
1. eDP power up when link enable
2. Timer trigger async detect for eDP
3. The AUPI could read successfully in display detect
Currently
1. eDP detection runs from the display detect path
2. AUPI read fail as HPD low when eDP link detect
3. Link enable to power up eDP

[HOW]
Power up eDP when detect link for aux read.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Wenjing Liu <wenjing.liu@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Zhikai Zhai <zhikai.zhai@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit c492494bcd0c8708ddcab0261fcae341318bd196)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/link/link_detection.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
@@ -895,11 +895,16 @@ static bool detect_link_and_local_sink(s
 		(!link->dc->config.allow_edp_hotplug_detection)) &&
 		link->local_sink) {
 		// need to re-write OUI and brightness in resume case
-		if (link->connector_signal == SIGNAL_TYPE_EDP &&
-			(link->dpcd_sink_ext_caps.bits.oled == 1)) {
-			dpcd_set_source_specific_data(link);
-			msleep(post_oui_delay);
-			set_default_brightness_aux(link);
+		if (link->connector_signal == SIGNAL_TYPE_EDP) {
+			if (!link->dc->config.edp_no_power_sequencing)
+				link->dc->hwss.edp_power_control(link, true);
+			link->dc->hwss.edp_wait_for_hpd_ready(link, true);
+
+			if (link->dpcd_sink_ext_caps.bits.oled == 1) {
+				dpcd_set_source_specific_data(link);
+				msleep(post_oui_delay);
+				set_default_brightness_aux(link);
+			}
 		}
 
 		return true;


