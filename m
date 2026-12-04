Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381502;
	b=Tj94OH/KE5uZiLFa7Z8ykDNCl1NtppPMvTCvVJJHVJKkxcgDYqVOY4slAT6sBox/CKcE
	 QqUp8Qg/Mf5FYBNhaa/rMQGfrs5TJPrGqNrUAqzg9/btdI7s/8UXyeaw4/QMO45DK+v+9
	 LxL4sBjkw6clJXMX+AYZQxQE5dka0GlKKiNKx/ckAqSWRW1e+wT2Fpm3B3EZkO9joyWx+
	 UEbT7zDZnf2j462+AMDjn9VV0pIdPaijo/uKOFBvMBQCB5QFF7b2yFWHZ7ZzotRYxN+fC
	 +devw37aH9thOn9An/sVFW5zSjsyi+mdYOh9bGmjvcujiE+CDg2z9M117Tozt6F3brA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ilyD7g06LGpAlxM8HBfkWSfgROey+Fzv8N32d+GXTo=;
	b=IZHvS0k2BoKEyUl/+MkVbs43lYFGOCGalajJmK5RB8IWvek/G5ZerCfbsnSWERj1Ilyf
	 YloHtGI+wZ9dNAMrMmnyAt7laAOs2VO7MNZeIJkZuqr0AQF63ntLAtjcaBoTEO1xujyB0
	 jTNkqbfQKfTTLppDHkd/zVl+TpDzH2qN+5k1+33m5e39NOPchYdFqeJirI5HRrO6fdfZn
	 JlUwEPTAHyp2EwbWJseILktwQqZBBkEC5NgxeqVTsC+sOVyvGv9DU7EkMIR/+Tzrvt6Xq
	 2OxVa91zbrvgwxLK3oLMH00vI0WH6lmqL560f1RJnO47jNcSRIU0UAvXN7wp2wrvy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hP5TeOOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6B8606A33F;
	Fri,  4 Dec 2026 10:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hP5TeOOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC8F71F00933;
	Fri,  4 Dec 2026 10:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381502;
	bh=8ilyD7g06LGpAlxM8HBfkWSfgROey+Fzv8N32d+GXTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hP5TeOOb+xp0g420YWpYeRCZYNsQuKa2GeDUi601e6O11o2fBxmvJLwYkOUpCR0r+
	 w7bg+oo9HRg5Cn5ptom1L/ZqCgJxfSk/i+gbBe9rkA1ft+XS1tZVAJH6lOuCArSsBl
	 ly45r75pwhuyfp+gMPepXeHrLsOxDuT3C33sPZGc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 731/742] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Fri,  4 Dec 2026 19:09:55 +0900
Message-ID: <20261204100654.504922070@linuxfoundation.org>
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

[ Upstream commit 73d857b33cdfaf35f8d3f833b36745d91c18db13 ]

In nct6775_probe(), the nct6106, nct6116, and nct6126 chip cases leave
target_temp_mask, tolerance_mask, and speed_tolerance_limit
zero-initialized.

As a result, reading pwm*_target_temp from sysfs always returns 0,
writing to pwm*_target_temp, pwm*_temp_tolerance,
pwm*_crit_temp_tolerance, or fan*_tolerance clamps user-supplied values
to 0, and pwm_update_registers() fails to clear existing tolerance bits
in REG_FAN_MODE when updating fan control modes.

Initialize target_temp_mask to 0xff, tolerance_mask to 0x07, and
speed_tolerance_limit to 63 for NCT6106, NCT6116, and NCT6126, matching
the hardware register layout shared with NCT5525 and NCT6776+.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-76f191d0-4c79-4982-887e-e5c9a2ed7136
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Applied the three target_temp/tolerance assignments to the nct6106 and nct6116 cases only, dropping the nct6126 hunk because this tree has no nct6126 support. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3534,6 +3534,9 @@ int nct6775_probe(struct device *dev, st
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3610,6 +3613,9 @@ int nct6775_probe(struct device *dev, st
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;


