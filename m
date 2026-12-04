Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383852;
	b=pd19ZPYvslUq4mWdYd+sEjXMAh56xDtTzIRMErPWRWU2u2dRcwFtIqYOyPfqqgwmLUlZ
	 LUyPZeKSuJ/HDTDVRyobJUG6IE0HpsegNGlMkPo9pBGtyN00pEBsNNHTrCNP9RR4JMMVd
	 lx4A1QhmEmXs0mrMv1mG+hm5nhsL8lVQkD8lbkE6mbgw5dTI9f4xGNymcFTgcEAZ4240R
	 FcrFFUssp8pdBe9m87m6W4um+E2pDQi0JSzsFCToo8I3phi+e23y2fkirBQkBypPWf+Ej
	 8W1iRaX4/M2XPLh7yhhUM9OWlB8c40NEtg55J8CwgDunYB8sWkZ/tQON+nY35mpYo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6elmL/A0UR/RimhtVenITPnwXWYEp32EQJba/kqeyos=;
	b=4M0vHb4QjD8tW6+NHitmsW6oELssVut78c+5mlLZeN0ICAtOw6OZOgeOlRQFVBNGTrd7
	 oJTXpVS5usFRoHUq16Kzl4y1XIhaqL0whVPC+D4RkB008n2PsJvmM+6i61yiaty4Er7hc
	 q/fDWWufLwRfvTuovhWwCDIugyZnb0c6NQRHCV4kxSL9H2bnAsvTRWrZ8pzC8xJTw1t2C
	 7oNIbNwAGEr5PWQrzzGVy+RQlivKdYGXW9MQvCq0Xuee09UrhL4lNowPXdIs9seXb0kXH
	 d01kK8lTAXemDtXT5sJ/+HONksM3yo0JZ+l5lxTPLf1mPJncZqCWVMftfZGxQ4iB9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8T2mytO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9565606A322;
	Fri,  4 Dec 2026 11:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8T2mytO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8121F000C2;
	Fri,  4 Dec 2026 11:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383852;
	bh=6elmL/A0UR/RimhtVenITPnwXWYEp32EQJba/kqeyos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F8T2mytOEOUiB/esyJn+VQXjvvig4MO1QN/RAm9srNmjxWaemBw/+hIujIvlQVvhi
	 BftcuwUXkAS9jmKL4GzVqI5YXbB4KwxR/oMInYHGnaBoGGFoUsdXKL9VsKdP1BC9h8
	 S6J+nhy37mClhY9DeFYSONT/5iasvVSaafypnyf0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 395/555] hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
Date: Fri,  4 Dec 2026 19:07:18 +0900
Message-ID: <20261204100624.711773355@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 39cd14ca605d1aa55a0ad26767014a88b5c39f20 upstream.

On NCT6775, bits 0..3 of REG_FAN_MODE hold the temperature or fan speed
tolerance (tolerance_mask is 0x0f), whereas on NCT5525, NCT6106,
NCT6116, NCT6126, and NCT6776+, only bits 0..2 hold the temperature
tolerance or low 3 bits of speed tolerance (tolerance_mask is 0x07).
However, nct6775_update_pwm() masks fanmodecfg with a hardcoded 0x0f.

When bit 3 of REG_FAN_MODE is set on chips where tolerance_mask is 0x07,
nct6775_update_pwm() includes bit 3 in temp_tolerance[0] and
target_speed_tolerance, corrupting reported tolerance values and causing
pwm_update_registers() to OR bit 3 back into REG_FAN_MODE.

Mask fanmodecfg with data->tolerance_mask instead of 0x0f in
nct6775_update_pwm().

Fixes: cdcaeceb74ff ("hwmon: (nct6775) Add support for automatic fan control")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1418,10 +1418,10 @@ static int nct6775_update_pwm(struct dev
 
 		if (!data->temp_tolerance[0][i] ||
 		    data->pwm_enable[i] != speed_cruise)
-			data->temp_tolerance[0][i] = fanmodecfg & 0x0f;
+			data->temp_tolerance[0][i] = fanmodecfg & data->tolerance_mask;
 		if (!data->target_speed_tolerance[i] ||
 		    data->pwm_enable[i] == speed_cruise) {
-			u8 t = fanmodecfg & 0x0f;
+			u8 t = fanmodecfg & data->tolerance_mask;
 
 			if (data->REG_TOLERANCE_H) {
 				err = nct6775_read_value(data, data->REG_TOLERANCE_H[i], &reg);


