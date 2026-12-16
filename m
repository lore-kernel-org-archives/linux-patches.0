Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438294;
	b=0aXHzleczNjW8v9cJSjR+Qh0oLEuOZQyD6xe9gedGcO6R2WqzsufRRyT90F+ptMWno2H
	 a4etm3+LTenfq1Siwi3rwl69nIIJ84vygK381CHvCp+Hvpz1dJu1+wpKW9XxwjxubV5dN
	 JOe/2vI/9WnIFLfKcTxSp8RvpAa21h87mNao7LMtpIQuSVDRn8hvqldwJRRGabsvZQUTd
	 /XX8OMmVtAfqtYgOQW3GoGSiizr/5gs4hoB3rw2Qz1Z2nWDT7EJsa37P7DXW8USrXvWh1
	 qAZAVRVHXFr/qftQIHGF0OTh2Lw3CJVJ1s5/cC/DFjHKE3KHRYGnS0VHk2aPF+qXs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S00WJy9k1Q9mHg/db+g+2w/uUnORp20E/JeXKbxP8QY=;
	b=MZPJDHcEiRKErhYKSLPusldhPuL3F3Q7AA05RDbnjQjBIXJ0LryCH1fTtG1Kdcgad1SI
	 3mxSEIzUCdzw8ty9pWQ57NN3Gk4rMig1E4zCzfSdVS1TqDee2ijNUKYwq1ac7aK0AjOXY
	 IKPcwMQiqSiCtkHynYXvErerr/zAX63GBfcA/v1QI+7hgK+v21eoQU6DcVcsngdKZbbSR
	 287H5UeijCvmhAUuQkOUlNwdK1JkPSn7JmKoluBTrg3lQacWqyi9LqCy9F01wq3Udi7OG
	 U+81/YC8TFo+iCWmhwmZbi+JPJAo54q+Wbfq8PlOTpwI2UFrgATj1VDpLSY9Bz72YXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOs3QVhE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25808606A31D;
	Wed, 16 Dec 2026 16:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOs3QVhE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661701F00936;
	Wed, 16 Dec 2026 16:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438294;
	bh=S00WJy9k1Q9mHg/db+g+2w/uUnORp20E/JeXKbxP8QY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nOs3QVhEDz8X3KMemSF+1Ul3wAhr7m1gRELOWkO6nRsuibZ3+WMHjhynWBmA8Ko40
	 R0vjEXY9/SafmCS46/hFnZYDEeAP1xN8k2wPhmdyyk4h9wLDXfEw6tDn1ZWISpnKFL
	 D81ZSzvwkSUDnbHUmVwLzNlQnDMNHEXj74M71Kxc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 291/986] regulator: axp20x: AXP313A: set ramp_delay
Date: Wed, 16 Dec 2026 15:42:30 +0100
Message-ID: <20261216145336.307754995@linuxfoundation.org>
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

From: Jernej Skrabec <jernej.skrabec@gmail.com>

[ Upstream commit 29219e5254abb48aa98feb1b5d7e7002bc917cec ]

The AXP313A DCDC outputs need time to reach a new voltage, but the
driver reports no ramp delay. cpufreq thus raises the CPU clock before
the higher voltage is reached, which causes oopses and hangs within
minutes of DVFS activity on H616 boards like the Orange Pi Zero3.

The datasheet doesn't specify the slew rate. The vendor device trees
wait 25 us per 10 mV step, so set a ramp delay of 400 uV/us for all
three DCDCs.

Fixes: 60fd7eb89670 ("regulator: axp20x: Add support for AXP313a variant")
Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
Link: https://patch.msgid.link/20261115150758.16650-1-jernej.skrabec@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/regulator/axp20x-regulator.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/regulator/axp20x-regulator.c b/drivers/regulator/axp20x-regulator.c
index da891415efc0b..f6c3f5e77f7ca 100644
--- a/drivers/regulator/axp20x-regulator.c
+++ b/drivers/regulator/axp20x-regulator.c
@@ -744,18 +744,18 @@ static const struct linear_range axp313a_dcdc3_ranges[] = {
 };
 
 static const struct regulator_desc axp313a_regulators[] = {
-	AXP_DESC_RANGES(AXP313A, DCDC1, "dcdc1", "vin1",
+	AXP_DESC_RANGES_DELAY(AXP313A, DCDC1, "dcdc1", "vin1",
 			axp313a_dcdc1_ranges, AXP313A_DCDC1_NUM_VOLTAGES,
 			AXP313A_DCDC1_CONTROL, AXP313A_DCDC_V_OUT_MASK,
-			AXP313A_OUTPUT_CONTROL, BIT(0)),
-	AXP_DESC_RANGES(AXP313A, DCDC2, "dcdc2", "vin2",
+			AXP313A_OUTPUT_CONTROL, BIT(0), 400),
+	AXP_DESC_RANGES_DELAY(AXP313A, DCDC2, "dcdc2", "vin2",
 			axp313a_dcdc2_ranges, AXP313A_DCDC23_NUM_VOLTAGES,
 			AXP313A_DCDC2_CONTROL, AXP313A_DCDC_V_OUT_MASK,
-			AXP313A_OUTPUT_CONTROL, BIT(1)),
-	AXP_DESC_RANGES(AXP313A, DCDC3, "dcdc3", "vin3",
+			AXP313A_OUTPUT_CONTROL, BIT(1), 400),
+	AXP_DESC_RANGES_DELAY(AXP313A, DCDC3, "dcdc3", "vin3",
 			axp313a_dcdc3_ranges, AXP313A_DCDC23_NUM_VOLTAGES,
 			AXP313A_DCDC3_CONTROL, AXP313A_DCDC_V_OUT_MASK,
-			AXP313A_OUTPUT_CONTROL, BIT(2)),
+			AXP313A_OUTPUT_CONTROL, BIT(2), 400),
 	AXP_DESC(AXP313A, ALDO1, "aldo1", "vin1", 500, 3500, 100,
 		 AXP313A_ALDO1_CONTROL, AXP313A_LDO_V_OUT_MASK,
 		 AXP313A_OUTPUT_CONTROL, BIT(3)),
-- 
2.53.0



