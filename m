Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441618;
	b=DQXZDGSAaIK6vcyZ6/geMReAT1P3PklA9kHPkQuz2VTmZe3R7iRMIND52EESClaVjNKy
	 y8JhsaMuXh34oLhDNt8zOrDrYoLd+0Tu6mmBOwSqIkUHB8kyTV2f6tzDrYdSne4qKfwZr
	 4iWcjY/YhlqxobKhw08CLAoFJGVB3alkbs4TteE/T465zHu4hBNtgmOygMGrWcHNZmzwG
	 YaSe7XG7BNZT3HqlZO9SxueNxb2G7FZo9LwdMN+dzhiU9ULkQJofdLMTGapWERaedgga2
	 1NScT/nyjJRKKyXSScqjgDV/LZ6VlC3vCuzMrjOJKaOVkRO/PyJNEVSyOgmvnboWqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=op+0LkdPV6NLRhzHJB01GOrtBSKlVoJOL/KI6fO7rd8=;
	b=Plt/3yX7+xkjN0kTaxx/E28qqThD2vDxlH8ui41qqdfbiawtqwFyVlSv5p872c6/xQid
	 nMwQhR/caGjohsOmZ3OXkPkVoIL/IBpi9PUzhOWbY3iD4ibzP2X+QAPEmlDfmPUleOOwQ
	 6XoMgCwHXYsMJqIZVOcx5T/PvipUEFNLR+hIpv2XOni2RgjSekUtRCOO5u18ktexw6gi1
	 m4SZtqSPiQuYKWe9ApKlDT2bMvxwCd6nXFEQfcamJ6Ms8x3+931PwUiqIqJ3eAQxdQ6rm
	 FP/Pq9QeZcXqz42jxRrJO58ZppIrkynOis03TuWztGb3qz4Ef/sXS0Igcmr3Y8TAgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01+YLOYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DCE606A320;
	Wed, 16 Dec 2026 17:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01+YLOYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBE31F00936;
	Wed, 16 Dec 2026 17:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441618;
	bh=op+0LkdPV6NLRhzHJB01GOrtBSKlVoJOL/KI6fO7rd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=01+YLOYvqxh4P07vM3gdHpaobzdhIXthxs3H8E/SVJqyj27cUdkPTSiDgBQe9ofaQ
	 5VV2f4xlb/FoLDcYachrjhQDHzNXwKhllEpf7YQaUTbVENZ9r5NbnlBDaUDqLI4K7C
	 G6aL7nDEKIcPIJhT1xE87PzE1wN8qlVdwjjydjSM=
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
Subject: [PATCH 6.12 488/747] drm/amd/display: Power up eDP when detect link
Date: Wed, 16 Dec 2026 15:49:18 +0100
Message-ID: <20261216145319.158010560@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -877,11 +877,16 @@ static bool detect_link_and_local_sink(s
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


