Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433729;
	b=jGcuqoUNScPyW/m9Arbdx5JP/i05yFh6BBD1lRPLJBr/5XXrp0OWh4nYGv6SlY3EmfK2
	 eLb1CHN9M/2vedSnn0tnEz3E6b4uLN78CRZ5r4Mz/4iWGmyG5lcvu4NpxZmoDg4vh84zg
	 8ETX2qbxGkAYpqOM03SKbjlbfqJjslg685gaQpiVanJGDVVHWUXqG9gTZe4BFTXnbLQL8
	 rhdonJ8JHvzTcWoUj8wPFdWKiN6fMbVNA6LNwJkdWlA8bAHeE+5qUkcgDSm7yjl6b21mM
	 20k96llG9MtUZJ+tp6eZh2iRHG7ivAK1FziB1O/toAhUQlqLxgTuwNw4AjbuAoNPPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y4uuFRga86D9dzSedgrKuZIGGnvMsGtq991uYrT0QnQ=;
	b=hbsGeY3+ji7gLK7pR0F4gom+vh9CD7QHkCJ6gtp+Xp7ifmVn9IZaxhnegJL1QVidVkok
	 yhQZDMp7aflM435OsrZGPHdj/ViN6rzA7VMa1jqtm/7ig3LVpW+miS52KifIS22m12Ugh
	 HGMZ9J+5bn57EY2RkM0wvA5qFAmHJOHRpgCF+ko/5ojp3bgX7luQQssQiS/ooaO97pQ3m
	 FpW5T5u5geAIhCwWD1luTug/kI42K3F+daECaOfFSmaNTmjzKX06ggaHl3cbU5knnUdsr
	 7PwZYzQkW/Vi7BC1UBw/nL4iaDKeBHURMvhFJjPZbd/jmz9J39UeKuqk4X6RJgANSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YvvjgE7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B02C606A31D;
	Wed, 16 Dec 2026 15:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YvvjgE7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F401F00936;
	Wed, 16 Dec 2026 15:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433729;
	bh=y4uuFRga86D9dzSedgrKuZIGGnvMsGtq991uYrT0QnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YvvjgE7VUkQ8WtAV5k5y/ZzfAdTRfE1AnVuYHRXsWQNHZlwQ0P0EguRBn+XxtI783
	 5PmO44wsB7END9GtnzsP+V7lKQBtVnC7KN+LX7XX9/HcyxAbSBGFHUl8zFJ3CCsSYU
	 seO7qK+qf5/8E45viAmqROZXxYbZ+yZn8RnRO5PI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0308/1124] regulator: axp20x: AXP313A: set ramp_delay
Date: Wed, 16 Dec 2026 15:40:49 +0100
Message-ID: <20261216145350.169956342@linuxfoundation.org>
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



