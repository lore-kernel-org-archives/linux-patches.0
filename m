Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912145;
	b=ZdcmLD8i1aH1y3w7Y96oYpX837f6BZJnmcHkym8qCx4jdbmasibVEItDp1J+dw1uYm+i
	 IGhC7DuEzgu7ZTEiC3ld2DpwUuZKdv+9nvOGod2DPQlhYkYiZ0HBG7XBilcfULKtYFCGW
	 W2fs6kAdnrn9wB8iqQyH/6y+yOC8RQw2BiNAG734GyRc14D9PQ7oepNr0EXP2CKpbTDFf
	 MSXJkPsK0DiAvwomzpsNgWDAfhQqIRXYHiVBlLHX+7C/6TaHFdXOc8HrlCcRkkFbCBnDG
	 eeO5HNefrjJxlUEtpUp4nxrJ9k3FpsUec9w/FUym3KMJYs5wKcwN1ca7aeaDsiAdF5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AiKqjqu0HHsyHgE9ZAXZovoywtughzfEvQeKCn/rwZw=;
	b=gQ/JJuQg7WcEol+Qz/i1A4Zlea3iCLZCYA00qnT6jclWArWMzxqYpOzs9d00Me5Np8ZV
	 blKYVsy+3LnY9s+8MoPlaflynQRTbHj2Quh/McHUvqON9HglIbTTFrWmvMM3PY1amPTGR
	 K+CuuB/GfBbneoj3nKkfV6J2k+iyWpoelMXVLEcjfcEzY32jxlTfb86hH2Kk6cWTPUTKb
	 qDzEnie7JoRnuN17hjMk9JjQt2qjJMxhN1xOFW9KO8jnRH9L86YnYMewvuBS3uwUhFAyf
	 yHFTlnJObmDN8w3Q2QIE08LTMPkqkPHPPx1WrfeCzf6r0r0uGgwhqTVU3wJ+AjOLCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qtOdmgeY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452E8606A31A;
	Thu, 10 Dec 2026 14:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qtOdmgeY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F681F00A10;
	Thu, 10 Dec 2026 14:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912145;
	bh=AiKqjqu0HHsyHgE9ZAXZovoywtughzfEvQeKCn/rwZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qtOdmgeYj31FZe8s3FaRFGL0LBrHQ2xDHix7ozVAXhuJHKOV+y6II//Bh3R22/276
	 hd+/xdfERNtjvfmCvxyg2aTDIZm5a0miDP457tjtslXKtkNN4Xj0TmFOZr1orCkLbp
	 0iR+3xvm7OnsBzKn4iP0SQl1lXu4/u9xIL2sVemM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 210/588] net: sparx5/lan969x: only check the DSM calendar on sparx5
Date: Thu, 10 Dec 2026 14:34:42 +0100
Message-ID: <20261210134037.521340002@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit cc02d3b82669fa14a8dd26a7e482dbe719f33932 ]

sparx5_config_dsm_calendar() calculates the DSM calendar of each taxi
and checks it with sparx5_dsm_calendar_check(), which compares the slot
distances of each device against data->avg_dist[]. Only
sparx5_dsm_calendar_calc() fills in avg_dist[].

Before this patch, the check also runs on lan969x, where avg_dist[]
stays 0. Any device with two or more slots, e.g. a 10G port sharing a
taxi with four 1G ports, fails the check, and the switch fails to probe.

Run the check only on sparx5, as the lan969x calculation computes no
distance limits to check against.

Reported by a customer, and reproduced by running the lan969x calendar
calculation and the check in a userspace harness.

Fixes: 5d2ba3941016 ("net: lan969x: add function for calculating the DSM calendar")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261123-lan969x-dsm-calendar-check-v1-1-0891cf3f4259@microchip.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/microchip/sparx5/sparx5_calendar.c   | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c b/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c
index 5c46d81de5300..867b8a51d52c0 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c
@@ -595,10 +595,13 @@ int sparx5_config_dsm_calendar(struct sparx5 *sparx5)
 			dev_err(sparx5->dev, "DSM calendar calculation failed\n");
 			goto cal_out;
 		}
-		err = sparx5_dsm_calendar_check(sparx5, data);
-		if (err) {
-			dev_err(sparx5->dev, "DSM calendar check failed\n");
-			goto cal_out;
+		if (is_sparx5(sparx5)) {
+			err = sparx5_dsm_calendar_check(sparx5, data);
+			if (err) {
+				dev_err(sparx5->dev,
+					"DSM calendar check failed\n");
+				goto cal_out;
+			}
 		}
 		err = sparx5_dsm_calendar_update(sparx5, taxi, data);
 		if (err) {
-- 
2.53.0



