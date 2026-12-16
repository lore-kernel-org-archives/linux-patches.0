Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435321;
	b=Ko57qifBAlgnpOf9VtuGLaPDuWKic4s47caI8I9gYAaqZ3rXh/rTCfbaiw9Ck8fJ4H/f
	 va5/h0RGYWE+0wfUD8TwfIa2A9exby+LpIeeYJmKF9lit9TbuDjMlq+vcICUaYKY9WoS8
	 ZFFdSR/3uS51pbUw1Evts/VJYaOBlT1eLux8M8G3JCsSpVDypX6Nr5lyhlhuNblo8wNbk
	 ZWgraegUPnYpnj1cyPMDCv+lPub1NrXljTvO7zIgcy7KM34gEhQuEV46B0RMKRweiKgWQ
	 3d4V0WHdJ33OCEVoFFV6Gf8ovX2o6J0CeNSSGqFOIOgWvwVYeJyi8mV3VMTVwXR7xIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEzDOIusqBeheFzAI/881p2XEy6VIUqsAyANujAepPE=;
	b=3elS02mPyhbG3H1Dgh1O8tlf1XoalF7/WUwFjjyh99CoeiHjgwfBxDPNvRUvQUhw5iLH
	 bFVVmAMx9w5h3abNszQOgxys+aQXF4gtZqU9J2gqG5PTPUcCyTTbYT/E+LyzBNmIX4l8b
	 qzCstMzei0sCdQ7nBkUPox7TOfwncW1pgy2IjTPlR/dK45b4Wa+R7f9BeNxe82HtqnLRC
	 DZgPpkEsfusU7TrlVPSOetgJFcOVsdsqF1z3zInXVxViHnyHbcmRsuRAlLkflAVJWfflX
	 mBzVulsadyokkAQaafd3OGb6fVpu7Y2aQXWGNLNHeMJiGMHu7Zl/IaAOxqcE4ENscvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="exs/gw1W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57468606A31D;
	Wed, 16 Dec 2026 15:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=exs/gw1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DE11F00936;
	Wed, 16 Dec 2026 15:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435321;
	bh=kEzDOIusqBeheFzAI/881p2XEy6VIUqsAyANujAepPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=exs/gw1WpwKG9GSDuT3nGHempKfBYipSLn4jtNLGsxApvlEqVauxC3RTt5JwKX0L8
	 bpSn/iSu8nKXDNwjORGfs0a++ADqwqEYpQIuBJAdy7PA09trnqQ8mIFTYKuNADac6C
	 sfq8NATHeAQ6OWIOusLuZV/DoMHm4EJaDSbRmECQ=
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
Subject: [PATCH 7.3 0620/1124] drm/amd/display: Power up eDP when detect link
Date: Wed, 16 Dec 2026 15:46:01 +0100
Message-ID: <20261216145358.158124923@linuxfoundation.org>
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
@@ -1125,11 +1125,16 @@ static bool detect_link_and_local_sink(s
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


