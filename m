Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435093;
	b=KP/CMEynEb7U79Zf/tUii1d9rwY4Vz9zYmFPXwtnA3rIpg9wlXbd6q++mTdA/g9mkC+Q
	 I6+fxDAtVeSXUQ8N7wNPc7W1dM4cQXew2aNVN3SXTAgO0JeDDxjygd0QXfxRO4w4LRq5U
	 W1La7y4EGf8WKQjI9JAH+2au82KFZcp1ezXkbrFWy2lTIhTlWkok2/EdZDhdknKdLNjTQ
	 uj5zVtmLquCZ16C5DVeaUJn3VcGcUlwyJpw3bDN98+aEJowv3eRnuB4jkDDuX+/KBOnjT
	 BH0OrfD65iUQNPVVxeO3BEu+61M9j60NAjMKgc0o4srxrzKiy1KHWOBiyF1DIO6iWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hv+9qTrQyM/ql4a4ELJkot8wjCWNbWNhvr2snK6ewEk=;
	b=SIPaTK+xsukg4c5U3PqF7a1j/55uIb7hy8Co9CZd3ezlGXJEM0FBL9H5bGLQT3qRyMUz
	 9JP7uFwPlCOz+9RD2fkN3TtLoRAwkb8l+RJy91vvS3c6n/RCSx8qJjkhjMeIrFh/gSS8Q
	 BVBBigTMekBF/+XXYbc69e15L/PDwlv+jW61wwGiDtr1r2U069TfJDpY6WdEk3/l1ukkz
	 hAh53GOCuTDf/vRUWPY9IeHZhvqwEETXxxEXkVfwnSXhRfPKHebTq/rF4tN4XJRObrT1b
	 QZAngmlJcXuA3oSyJ07Fq9b3RE2qkgmrcfUdX2wPv1/9uEdIFlc8BfYVIJFalrAzZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8kjBT+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1009A606A31D;
	Wed, 16 Dec 2026 15:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8kjBT+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652C31F00936;
	Wed, 16 Dec 2026 15:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435092;
	bh=hv+9qTrQyM/ql4a4ELJkot8wjCWNbWNhvr2snK6ewEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F8kjBT+DJ4PQ9uVnlpdyGRjdLxBc5frHgRteoWAnoN1jC2/Y6MZqAW1zms6L8m91v
	 kicN2FNOhQPvGcWnE8DaKDLWlTYfZl6Aa9JNjgpg/KBVA+oUdHB0Mx9IV74hjfCAwa
	 xd04MB8WYeZkNXRc/Wu9+ONOffJ2HPFbLzEOrU20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0539/1124] hwmon: (it87) Clamp limit values before converting them
Date: Wed, 16 Dec 2026 15:44:40 +0100
Message-ID: <20261216145356.008584062@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

commit 6170b55d7d6010b276580f0529335f827669a803 upstream.

Writing a very large value to a voltage, temperature or 16-bit fan limit
attribute overflows the conversion to the register value, so the limit
ends up at the opposite end of its range:

  in0_max   <- 1000000000000000000    reads back 0
  temp1_max <- 9223372036854775807    reads back -128000
  temp1_min <- -9223372036854775808   reads back 127000
  fan1_min  <- 9223372036854775807    reads back 10

in_to_reg() multiplies the value by 10 before clamping it, and values
above LONG_MAX parsed by kstrtoul() turn negative when passed in as a
long. TEMP_TO_REG() adds or subtracts 500 before clamping, and
FAN16_TO_REG() multiplies the speed by 2 without clamping it at all,
unlike FAN_TO_REG().

Clamp the values to the range the registers can hold before doing the
arithmetic. Rounding of in-range values is unchanged.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211042431.787217-2-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/it87.c |   16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -665,10 +665,12 @@ static int adc_lsb(const struct it87_dat
 	return lsb;
 }
 
-static u8 in_to_reg(const struct it87_data *data, int nr, long val)
+static u8 in_to_reg(const struct it87_data *data, int nr, unsigned long val)
 {
-	val = DIV_ROUND_CLOSEST(val * 10, adc_lsb(data, nr));
-	return clamp_val(val, 0, 255);
+	int lsb = adc_lsb(data, nr);
+
+	val = min(val, 255UL * lsb / 10);
+	return DIV_ROUND_CLOSEST(val * 10, lsb);
 }
 
 static int in_from_reg(const struct it87_data *data, int nr, int val)
@@ -688,6 +690,7 @@ static inline u16 FAN16_TO_REG(long rpm)
 {
 	if (rpm == 0)
 		return 0xffff;
+	rpm = clamp_val(rpm, 1, 1000000);
 	return clamp_val((1350000 + rpm) / (rpm * 2), 1, 0xfffe);
 }
 
@@ -697,8 +700,11 @@ static inline u16 FAN16_TO_REG(long rpm)
 #define FAN16_FROM_REG(val) ((val) == 0 ? -1 : (val) == 0xffff ? 0 : \
 			     1350000 / ((val) * 2))
 
-#define TEMP_TO_REG(val) (clamp_val(((val) < 0 ? (((val) - 500) / 1000) : \
-				    ((val) + 500) / 1000), -128, 127))
+static inline int TEMP_TO_REG(long val)
+{
+	return DIV_ROUND_CLOSEST(clamp_val(val, -128000, 127000), 1000);
+}
+
 #define TEMP_FROM_REG(val) ((val) * 1000)
 
 static u8 pwm_to_reg(const struct it87_data *data, long val)


