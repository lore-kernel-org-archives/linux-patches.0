Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441048;
	b=ojhyp0rv+Rxm67+L5EmHhRlI1knkZoMiB9AZGJafaqrfO42VNFb2/X89gh93+/4ExBm+
	 9kYFb6XA0zFgCtWSjpuYe7JlYC0jNPmujmRmy5nlQDhmHNDOSJ7QoXsy6BbQto4/3YRsA
	 D7O0140ZMjqUzUWdNbWcRj7fRXckXcGI5neLXtvmjS6IrS1JEtZmGnyK5GBdDDFLh8kgj
	 aruKB+NAIB3oIis3YcpuYDeEndeOuaDpT0WvzNF/PGWizErEtCt+H+ENlM75+ctbI7VP2
	 T9QIxn7V+8V7Honmi8A1LPW3FxVLgDcwua6jvY42AEmKVlfqI5+eYwq1xN/ZY7KDzmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YLFCBuyWSGjCJEY7kCEiJCWMbkya8rEPh+FY6uXYWI=;
	b=tPa44IeakJuXg3Wp4aF0xZIvyyuSAtHGI80cc4b+9j/Dv/UPILUqD1IXLiTwNxsbfJ+n
	 N35XTdHpT8596i7M4Txmhi1QJAuHcFGNf7hNiipxvWUYMFa8byDjq3CG676CdaQzrpPXy
	 63I/7/En/PxkQOAeZh0Oju99eDKvqrBeNRzfBSkY6EAecqla0W8lIBRcT42LbdeTwkE41
	 KtuBzX3im1HSZgpbSnrmCho5sRrmyhv+kZlyhkdSroee5N/C0kMsvnb+U/1fyG0L01VPT
	 AWgM9HLkU1uclSqA1hm9Vt7UGhvpJ8SJ802qJTmsQzK7sS6DuAsw4ZFJ0X2pri+vWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D0ZBF3dx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87613606A31D;
	Wed, 16 Dec 2026 17:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D0ZBF3dx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA8651F01565;
	Wed, 16 Dec 2026 17:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441048;
	bh=7YLFCBuyWSGjCJEY7kCEiJCWMbkya8rEPh+FY6uXYWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D0ZBF3dxc/vtJ6VOQifUmJ6NgUN4ZRmkfN3+V2LcgJokoITPY54wPNdVHMahN31IH
	 HNWc94v7fGKToPQtL82Iz5N7KipmSJJWgMdTrAj9Q+ypIB3zN1NXjw+mLzrjffsOPZ
	 Xew5+tEOqzxbnJupNhiHC45umNPbFQAmeT22l2Cs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 285/747] regulator: axp20x: AXP313A: set ramp_delay
Date: Wed, 16 Dec 2026 15:45:55 +0100
Message-ID: <20261216145313.618441726@linuxfoundation.org>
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
index 945d2917b91ba..ee5fb69402de5 100644
--- a/drivers/regulator/axp20x-regulator.c
+++ b/drivers/regulator/axp20x-regulator.c
@@ -750,18 +750,18 @@ static const struct linear_range axp313a_dcdc3_ranges[] = {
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



