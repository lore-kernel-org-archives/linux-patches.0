Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389313;
	b=y04+51pheba70tZQoTdV6OuQLbbJLGVNFiNuK+JTYBOokkaPGxrr9AGg8P8xBzOcydC2
	 9dIo0euswAsDpOEOMY0srelFPmce4XmkT2iB5da8InzJQwi95KLKj9PYNJMyob3i14nwx
	 jp8DkBDR0Hgvn5qbwB+3lYnrnmkuJ32KbTyxES2q60u8KVt/g10C9k/FmYDG71Cv/XKdC
	 5lWe1Tg/57296dQLV4RwB7PsrqWAEFOvBS5TuNXIE5/MbD4aFsc1OM8WKg2VM7LSDy6vw
	 qpDwX5OzOUud4HnUI8GfuXzj7z6QS4OBaTo62krlACC9scBYCzg/uSbV2uF0FECgkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+N0TbuiItzryqPTwRQzD+OWERlv9jLgaQp7JJJZNDUo=;
	b=g4J78+aod4qdvd7X7I7+thO2xB5BJXkWJNbLATBgCIqG8353jewiMUWw02JbK7fsEZH/
	 Hm+acBsYshby0EwrKsQy4m1vJsbOXrEVfaBHqmRZm04EIS46x/lSF0hjLEB6W5Prrcfbz
	 dvir2zGKPrCd71A/dDL4WOpDlUcOec+3OiNbqerAf6TnleWx50+M1UcVRVj9lA1t+Zlpc
	 0EV1LrivF6QD9e6lwl3PWuKoeDYugPu2PfFdYWyrc6r588iTCW6LIdizJsiwppVv3pqsD
	 gqvEVHCygHMQvyOoZLw8nuQqu6lfqRcN1LtxFX0LjQNac0fyjcxiMFDQ1FElsdG2Tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2MS5Grrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3A5606A32C;
	Fri,  4 Dec 2026 13:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2MS5Grrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A751F00897;
	Fri,  4 Dec 2026 13:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389312;
	bh=+N0TbuiItzryqPTwRQzD+OWERlv9jLgaQp7JJJZNDUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2MS5Grrbooad/3P7RbrxjGuK8RyQWmDzzc7rgtcHzlnWNKZBFYGUYJXQ3z3DeHr8z
	 U42cxNUTCRcA9Sru0m4PJLNvUx9gYPiFUJidoLFYJy3E0WBdRFkLJwCeCwpNEjR0Tk
	 6qNu2AsR+FSOYt9+E0Fz6ockEH+7M8X8aH5X2hs8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0946/1059] hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
Date: Fri,  4 Dec 2026 19:07:57 +0900
Message-ID: <20261204100708.527469591@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1417,10 +1417,10 @@ static int nct6775_update_pwm(struct dev
 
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


