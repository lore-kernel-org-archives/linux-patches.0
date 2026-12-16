Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443281;
	b=iGKHDzA684bmcJOr2X2OTbl6pkX549ZO5jvDa1LdyVoyCkJjyd5SUx2TysJo1xEMMEas
	 uQV/NPZVWjTOu0kXkuV8jOmhLPd8nR8tRNji98ZrMJYFnwC3OW8F2xg5bWXiL/jOfqxiJ
	 xv1mj6NbIzptzS0j+EUkZo5PUMHskxIL4IEEvkwChwlWAzSDXKrkr/nrFU0XKkX+Gedic
	 1A1mWzcfygeT0IGQqyEbRav+RGxwcEZ1sAkIIxRHtI8nY8AFPBVQvrPX28yuVEVAGUGJ7
	 W8mlxYGzspsnrRep7yasP8l8cjbsjnNaHmqyQX7cqK2LHoRpH5iRSW3eSXJIauPuqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rpFMEraznKnPMoc+ENTSAWUWa4lz/M/INNXZRO1YJlg=;
	b=oLJYmb8xZqSLxMB6umMaLNGRR0o7yEqgqWdtbstKeeZH6G36egdSvkmWGWup4lEFXVNx
	 JCZ7NVvQquAYfMB4FSggG+VToZ1XBo8Iew6Z0PCCuBUZ3098Z1CH3vmzZbjAOjMY5cdNw
	 MGkBxpCmQBoHU4EMzt/RribPf7lgC1Pwqa2U9N45K58E76rgZ3wkO/XrV50ek2T5oQdEl
	 wHS2bL8OzPfDxL26cUGS7ovhHvNJBEjmhhG2YC9S9it2FQj+5zexcE3TmyIotStB3H5/0
	 4FtFeOcUR+ziULQqNaGB32zaFeZQYe/qfTkptlkeMadWIRldWUFzuDo9aE7dz4MwJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvQiA7mW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB958606A31D;
	Wed, 16 Dec 2026 17:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wvQiA7mW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC281F00936;
	Wed, 16 Dec 2026 17:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443281;
	bh=rpFMEraznKnPMoc+ENTSAWUWa4lz/M/INNXZRO1YJlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wvQiA7mWdy4Pl6LffqS19OfpahULlm5cYJXeW4QZHUf1F5TjvRBZGoWCjWzwLJTV0
	 do/R1ZAiDiVzrko40BPzx9sQHxOoc8pAQOZJv+9eiemZMEaWRgq1gZdWzsFjNNWcad
	 PRMTxLW5xNx594bjnrdNJ/WmsEgEHpS6+/xLDUPo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 331/631] hwmon: (it87) Clamp limit values before converting them
Date: Wed, 16 Dec 2026 15:48:27 +0100
Message-ID: <20261216145302.899335783@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -653,10 +653,12 @@ static int adc_lsb(const struct it87_dat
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
@@ -676,6 +678,7 @@ static inline u16 FAN16_TO_REG(long rpm)
 {
 	if (rpm == 0)
 		return 0xffff;
+	rpm = clamp_val(rpm, 1, 1000000);
 	return clamp_val((1350000 + rpm) / (rpm * 2), 1, 0xfffe);
 }
 
@@ -685,8 +688,11 @@ static inline u16 FAN16_TO_REG(long rpm)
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


