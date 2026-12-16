Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443546;
	b=c/ok20JFaR9Bf19/sE8vyM9eINTMPTCQnRf4z0/iLw7iNv4bHJrTvCltdUL9r2Iy8Utp
	 5+pd902euh6/DIQ/MIYZB3oNuePoOlMDRG5Rtk7UVTDz0qSvTpHvp12eQNNVy/aT7GVD3
	 3l7zS+O8CzAHYGVwWKlsbvVnojLUIXnV5jQc5vjF0E0YliHstAEGAa5NVHDY85w1tD88G
	 YB+fYyS/zI1UQ/QVOJZxh92dDJo7+Q0JRLsySuDtl+P6u6+99WK11YmZAGga2JNX+u/++
	 P8U3CtR81/4fYv9pSWDtfKZYGijD+T70y4WtCsLZnMCfC9GdLtp7ezNNwYHJzvq1y7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fhD8ZyjWPvI2L6NTiYTUnOlwjnidNME3PKBk5G4dWGc=;
	b=CY9SqmnBA9S7C5uwOyR0JMQDer0StAiauxdtVG9bRpQiLSMpVBqv50N9sV1XCKZqgy3G
	 iFH703GZqWC8j37osBUZ1bXznyD1zb3+CwtItk9+rrFeZi7zCbCL8+s2pDgXHFyqb1SwO
	 ypgE+1FCEGEwGBYkdCBkBhm+ctYyocv3QSWaKcliZ03yvn9JFRInu879Wm8rLqq47UwsZ
	 D7o74lmtYglMc5ErKP/wWEEgDMYRi79Tn1Bn+75en82ti8gy0yoVQieyvVi3JHksZeigp
	 XehgzhCQkSJd6ogXBNsIWqn7tptliiUiIs6+N+Vzm2mFB5dY8xlsq2t40mpWS3dr76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qamRl+/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5587606A321;
	Wed, 16 Dec 2026 17:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qamRl+/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59711F01568;
	Wed, 16 Dec 2026 17:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443546;
	bh=fhD8ZyjWPvI2L6NTiYTUnOlwjnidNME3PKBk5G4dWGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qamRl+/cmKpU+ttvQAMncknWKJSd/MpTd9JBJ2xA69FQfXgp2ucQFJ/BsdXmJVenm
	 Doc879YerZrMg52VVfT8L4Qe4zWjJy8n02KFu/jrZZlgdiDeKwkro5h5NiZ5FH5Zw7
	 iA+BQ0ColM56vT1tpZT5m9oa5x05LxJBkj+dujv4=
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
Subject: [PATCH 6.6 424/631] drm/amd/display: Power up eDP when detect link
Date: Wed, 16 Dec 2026 15:50:00 +0100
Message-ID: <20261216145305.274232684@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


