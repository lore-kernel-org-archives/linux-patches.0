Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910776;
	b=0XtJClHQaCWHF63f0e48CjuDwVUkpISi5UZsgSyEpSTnPNHK1+ZVzT86DJoyRF4rft7i
	 /kffadrBe1WwuJPeDhL+VjL7ICz+2YTBzfrdBeNgpnj9VZhxkFKUPQv/IjBzUPlgtE+pc
	 oGowBJj1n2PNv8/O/HOLFMBBx3wk6pBQDt183hr+yt+wRiQG7sqoSAJhABM2mYf6ytL91
	 6i2EeE9NSTTmktxz+8+yJLYlui37Iu9uBWoP6clv7vu/JgvtrzEsmIryuVK/0J5LTClZO
	 Fcj6WDHie/IWnO1mQTVoCaTAxZCESrQ0Agb05NI4m3gtDOfJDXDJTFDEmxhauhhNwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZ+7vOhXu0T0e2wpHu6psR2M6TcREJ2llJOHiSGE35Y=;
	b=ADn8VPXWK24iDh61ryFGRGAs5x0pAN/odhg25ull+xrBQ8QeaaEGjRiprEu1BfxqZjuK
	 dT8CkydRzNQuClRMV/as/1Qg2NzSPLoP0ehAzNDxRZPrF2Fp3jZkz/xlC8hJjSL6WL2dC
	 QFGTJuOZBTCNj7CrZlQYLO8NCWYxjN8YLLasm32ugOYAENn+o4lJMG2UurFJjJy4YLMqf
	 0hgz5A3Dp9Z9FaTB11Z383MIF+uLKkzNHzGyJsIwDjg6Ndna6RgKlE1hnyyPh2mNQbWkm
	 kIQJNmlkpg9uKG3afMRZAhs5ihsVxPD4Zvqp0i/Kzw0/15CMAeEX6aa0CpTGK+tbapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u9cav0RX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495F6606A31A;
	Thu, 10 Dec 2026 13:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u9cav0RX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9CD1F0092B;
	Thu, 10 Dec 2026 13:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910776;
	bh=eZ+7vOhXu0T0e2wpHu6psR2M6TcREJ2llJOHiSGE35Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u9cav0RXPnJtWyBIBzxAOUYbhXeJOhOE9gTciECSP7kv1uK/FvWbcjcWgvOulvTac
	 DdnoApvWyeTaSfByO8p6LpOdukh1auN6uDUEMbFMrM7wYObpSb0mStibMFfFT4g2zs
	 VQmNF4jv5TYdwEm5/oWRIBpEN3Faaiq5A291dNX8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 232/509] net: sparx5/lan969x: only check the DSM calendar on sparx5
Date: Thu, 10 Dec 2026 14:36:19 +0100
Message-ID: <20261210134029.521603639@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 35815fb58080f..b0ac91bffa874 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c
@@ -595,10 +595,13 @@ static int sparx5_config_dsm_calendar(struct sparx5 *sparx5)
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



