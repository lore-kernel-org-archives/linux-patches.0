Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441404;
	b=gjH45IumgxTVsn//ILF9+fwZ1ra5zXRuWh5rVQ7vK10ymcRUNBkHEB9Z48ghGGJe5c7i
	 wK6Gq31ZPxn2oJ/J1ur7+pHWTO+aRUcx+dZmb8NmzZQgn+3LjE4B2l72i87ckS7v0jJVf
	 U9HaFtSuNi9WwutO/irAj46m+3cMktypPHl9bfv+mySbh3TZMRp42taLkV7xpolLhROBx
	 hqV8S/6bQmufOriDunF0uodZIaVov5ID7bu62YOlZAIf9LA8g6kqTzCRfJ3FvY69+vAmY
	 G9XmUj5mX2fZ3/JKG9gdN+Jfj0UVxAY/7NU5qJd813JHpSZTnVZJswJmxtxD640DQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NbbzXhbawvoiPb3GcKjyA/59vtW241diEDX+xnTTlb8=;
	b=hI1sJdLKnvIFTVRIaifo2cGK9FTF4CEo4gR51L0T70VBqHuwQl/eD0dlsPANlrz+V7yh
	 9QblCCpv5E2bw9myVDAxeS5qTbYuVUhaaW8Q9cGHE8+TXhLMpwpf6CzSASRSjLRh9nzLH
	 z1rBMG7NoVkBCilVutYtfKMH92PcD7GPd1X7dXefXL343jJbE4pTgLGDN8fHibBkHAhXf
	 ornF8SrmCmLRpcQtZAkFsUAfuYJdHicZMLqe1DeLpzlyKKolmneiu/gQFeeIBNFRcB2xu
	 rwVDd5ZHcah8zjyHSiXh4YpQ973yzPLXe88IPuOTQ+oN3k7p61Yt9j8Xc5jSKMZEBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mb4ReJyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35C6606A31D;
	Wed, 16 Dec 2026 17:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mb4ReJyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045711F01562;
	Wed, 16 Dec 2026 17:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441404;
	bh=NbbzXhbawvoiPb3GcKjyA/59vtW241diEDX+xnTTlb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mb4ReJyE5aYyfVGpLpNXzXjsmKWl7fcVl6kQ9X58k1itsQLdwRZWEzzCCFVL7j2id
	 h/VlCt2RFF18a6aooLasVN6dT55zk2O31DXE3dlLqVQgjHWVl5tTNCb7bUylop9Geh
	 d514iG2u5RJlfvr3p+jRqBxFX+ldSRMBoVsEQ/vI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 412/747] hwmon: (it87) Clamp limit values before converting them
Date: Wed, 16 Dec 2026 15:48:02 +0100
Message-ID: <20261216145317.151120555@linuxfoundation.org>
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
@@ -654,10 +654,12 @@ static int adc_lsb(const struct it87_dat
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
@@ -677,6 +679,7 @@ static inline u16 FAN16_TO_REG(long rpm)
 {
 	if (rpm == 0)
 		return 0xffff;
+	rpm = clamp_val(rpm, 1, 1000000);
 	return clamp_val((1350000 + rpm) / (rpm * 2), 1, 0xfffe);
 }
 
@@ -686,8 +689,11 @@ static inline u16 FAN16_TO_REG(long rpm)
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


