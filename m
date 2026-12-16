Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444978;
	b=mSlWyhEW8J0U/zh55wD1qinBaSWYRuXElv1wPxybkxEmkADJN/ZDRrTBRQIp7sxmByY7
	 tm+LpxIJ0US2VzuqWGxNfH9Dp3CjGRxA+QxQKtnbtiQkVN3yvDHeATOUJ26a3nMqgL/Aj
	 g6jfoJqb/dmEoArOqfKdlCUtpVGqFTfMxLY0XczhQg4YEEd0Se+ed6HwRkbqp/KMqHG3d
	 hZ4Ey8cbrStZme082jOpdSD1Aw6UaDYibXrLhBCIYE9JpCN8VhmRZt1+j+iHmDxYgBpef
	 8ZAUX19jaaGmG64Z/OztZzfTsOJ2R4soF0rvfeG+382qPEzjqbnKAtydwXivWbBLojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OEo73rZFIDr5uJ+iWB2fyoXZYLfPB79n8gE4Y+owDro=;
	b=bKf021Okxe6HulV/tTcko5XuPv57WbxGbMkQ7IAPG2Lp+wju7QXSKt4qa67ua0qw3z6s
	 0VFBWw1VP52lPDtaR5Vj31NwMtVVTaUWYqYXfgd0ovlMGBULcMg5kPa+v4VHLQgq0P8mK
	 OMnhFOy0bE5I6cSg+2d86mhuv/0qWDeD7gbCdXEHJkXBHzuuaeEKGeFExH+KZraS/VBLa
	 FBokm4q+byrcbTRoMaOtSA5djVaq6EmlX9a3tHHD6gb9UlJX7IQ6kGlaHhgTagBrLUxvp
	 elDb31r4MsAPOYkjX5kBkgGe5wrz5q92SBlaAEipokRVUNpQpKtZvPn+rmufh78aEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQREN1RX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AF8606A33F;
	Wed, 16 Dec 2026 18:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQREN1RX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85D91F00936;
	Wed, 16 Dec 2026 18:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444978;
	bh=OEo73rZFIDr5uJ+iWB2fyoXZYLfPB79n8gE4Y+owDro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zQREN1RXFR6ZblwMFeWQGazYR57RrnOtOTGXaDkCSLNBHgdB9B05bxxPiYO+YfFsi
	 Rl5w07qcrClBNXsUh5qAV5Dyi7Jpe1R6Ht+lwbUkmNyt30SkfemasYKNTRkmCSdWcn
	 NPiSzIui4oJHgG6oNZ9FI/juIZPwPOf3EspUNMVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 296/540] hwmon: (it87) Clamp limit values before converting them
Date: Wed, 16 Dec 2026 15:49:13 +0100
Message-ID: <20261216145254.377714456@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -580,10 +580,12 @@ static int adc_lsb(const struct it87_dat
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
@@ -603,6 +605,7 @@ static inline u16 FAN16_TO_REG(long rpm)
 {
 	if (rpm == 0)
 		return 0xffff;
+	rpm = clamp_val(rpm, 1, 1000000);
 	return clamp_val((1350000 + rpm) / (rpm * 2), 1, 0xfffe);
 }
 
@@ -612,8 +615,11 @@ static inline u16 FAN16_TO_REG(long rpm)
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


