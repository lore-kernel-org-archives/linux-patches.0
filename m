Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913960;
	b=cfXDv47NLWZMH70rndl2k3FjuoTNnaMS50eNSKQkqMdCwzgHx8uwOZ646c+lQ7aqzAun
	 W/ob6FgL6W1kb3mA/EMImey2CD51S0xO3k2/+1JaL3+KM+6mHHJ2MZhV/Y/hmJchbOcSv
	 np7OPEueY/rMV6+hkrEdNe4bezX8nJsvMxPDb5WgrwbLOZldRB2nKFH8Xh58r7YtN2zdz
	 Usq89G9Y+/xdxLg30clBY5wv9ir3I7B4qUgf+4tH1RhISEPpJ0uDk0yRVpY7KRsKybPxQ
	 aKmUOywTcZ+//UqcrTfhCROaQB7JnteSGqbjD2MX96qy1upXdSJQCPrFHdLRXcOmnEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9Ylo7Paaq9doNruGkaQcx2hMRwFxLc9EfzHzYF+KAs=;
	b=wvcBrulJDtFzDdzTgUdWx3lUlvyrY3iw41FljBA4W+5qQF0JuWRv+M5AXZdrYUt20Z/B
	 exBWVCrejHzCZ3BgT1SwjL3H/cFFYsMAZbw3JhljgyLNF4ZFuqXfmKhB35jrXo3c1tGw2
	 9P14KxNCHsEBpRlBkXdtPDuhNr1dJNVHwiTdplOFXHreFG60anqJzHMoBFlOBrL7h1YVa
	 6qvckBtxkrxjZ2cx6UDaLf79J8+Y4MsMfhpZgC6eurg5NmfOi+Rw10Du+AAF7JPYm71Hj
	 HZMp74DzRLoO59uSwzqAmn+uiJKPZP7Kr+AeJnwhL+EW/HhHMMKQUA8E3mkoDjBWmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKCG1Vy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3AC606A31A;
	Thu, 10 Dec 2026 14:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKCG1Vy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73BDE1F0092B;
	Thu, 10 Dec 2026 14:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913960;
	bh=I9Ylo7Paaq9doNruGkaQcx2hMRwFxLc9EfzHzYF+KAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKCG1Vy1WdZ7pqNhso2hmHR6aasnXeGAzkwS34AVtgaFhBCbyebAo0Xw5Qsy+49vn
	 G0edKBaJGZG74BJ+6VAxQjkvVm7D3DaeDv7gsNyRsTtCKncsoDCXEE7J6ecU+e6+1F
	 XsdBpKgsno709gz2OrTM6paSbxgLI7MTe/wQBvgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 095/592] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu, 10 Dec 2026 14:32:46 +0100
Message-ID: <20261210134034.807579272@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: dropped the NCT6126 hunk, NCT6126D support (437b3c2a4bdc) is not in this tree ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 8d3eff1efe105..3a873a73b2171 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3531,6 +3531,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3607,6 +3610,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
-- 
2.53.0



