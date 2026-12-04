Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380964;
	b=zYkEQimOJlFWzI8vTUlQDsif8tBj15z3uYSGCS8THkNgD8Pc7f3dYWdXwvFczhzZ8iG7
	 aG6ShAudpou+mBq9TMx7+X36xdjawl8vBz3im7r7YyFCstUQeLlF5iGUKyVyjExfKUoUo
	 QVXIIb/EUwTyBQShdPJNf5Yue0Bp0BGX47b5st0ThqVHtPzuSGIEKzg5GV0YK8AyDCkJa
	 4z7/Tfcj1/5fbcnfRwWHhDDSflaydh/frEz8T2QoFzBqHxzfPFpg5hSlLeKwsj7uneoyF
	 bPk+UaW9sqY/4uV7/hm8QlDMNVlwlm6guabd4XAgfICXsFTWGoFZLyYzeY9/f4r1JmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9dUKmx7RU7iuBdpYYmKVfucQLSYK+/REN9YYaKzYHFg=;
	b=qnglLMFhjkNzSwok1+kV6VT30eUXULNqeYqw4cnF4CnnRly7bf5Ip5F/nV9FFuPTb9Hk
	 C1aIN2F5a7CQjsNrpbc/3fKWWdfZtD/IgbVHVhuUFgYFMowr/ULFNvALrAkse5H+PL011
	 jS5R2jTIObijzvFHfVJp/D/+wioZtG8r2jlpaGgFqEHwvUC3ca4ylnWIGCG0aMlFcgSXz
	 edMSlgBHBepwOjrU4dy5AZxFtQKpV7ymnGN8cVgg6CeGSLJ5Kf/+6V+Zj3U8RpkVu5Gzp
	 HlfYy0tgZGNRQT1j4LywjRI01XOiNqR3YSlJX+ch/mQyOwSX+gT9NMKNjlWlPUR/4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="vx/6kD5V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAB2606A33D;
	Fri,  4 Dec 2026 10:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vx/6kD5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0761F000C2;
	Fri,  4 Dec 2026 10:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380964;
	bh=9dUKmx7RU7iuBdpYYmKVfucQLSYK+/REN9YYaKzYHFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vx/6kD5V8Ava2Z1d0zW9O06z2DUNCDM2DdIF8q4csAroJhy12b/vzRDjMi/J5vCsd
	 evnf2qiMHq2CEToinLgV+xspeoP6sU9Zsh79nWI8M0ttnGo0JJYKEs9afzHBe5TIQ1
	 EHMJIqKRV57U4dWUBrJU2hIhDsDnxn0XGje5M4Ug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 501/742] hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
Date: Fri,  4 Dec 2026 19:06:05 +0900
Message-ID: <20261204100648.446705490@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -1419,10 +1419,10 @@ static int nct6775_update_pwm(struct dev
 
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


