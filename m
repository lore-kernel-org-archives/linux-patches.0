Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438773;
	b=ThX4Yc+FyKqah/CiSjdaNf/IHmehttm7pdyNEwMQvsQcH8iVWIUMCHf3fvx0W2JMF4V4
	 TpwCJ++0GyriaR70zYFIxvljgxAfp50hP3JR0KhI1MzN0gAGwrdewdIHTPOBqDjQRVDjs
	 KIEgizdTq2ibEp+Y/GVUmb689iqyFEu/8xvtc6gVFGDUtx0THex2NydWs3dGV68t2Oskf
	 Ynd3InLDSViwWK4MtemGsmrIkNajU5ZQlzlc7R2aeohODKSvnrk2RBKRVQgGK7odBLrh6
	 u7QyDOT8UN7fncQWmHwGNJK+iVrTh1UgvlMYhuTLk769s4xGUMysKl3hn5uslstZesw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wjPNNjsjkgNUl8b3vy+JZCtq/K3+nHSFFyjyQceSahE=;
	b=JQocEVoH83rUTG/XVrLpWqAaMUlP73J000YFPOE0BFfcNArdI5QAlECG5vX5iWMEZ1Xk
	 p5sixnifbBYM1BCXTkkbXrQlprNlttdM2K3Vu42FQrbAWV45JiwWbDJq/qG09Y+6LDS2t
	 tZv5uT96PBv08lr4tB6iXIGZ3Rge8KCbVeCzbS2MBP5j35LQBPEl6S6cpuwudHjdxzDtv
	 Y5PttMmXYW7FDRYzfezo8n4mBH6SfF137VeOlXq1ArXhM4YsRgiYGpqAzIOBYLU8nTTFt
	 CqRFqDbrpqo7tuaRMdx/Nj+V+CK4HeR3O/GM8qgfrV3pfGA5E4JFZY9yIkK5198Tudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2RxMlst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6F606A322;
	Wed, 16 Dec 2026 16:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2RxMlst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50F31F00936;
	Wed, 16 Dec 2026 16:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438773;
	bh=wjPNNjsjkgNUl8b3vy+JZCtq/K3+nHSFFyjyQceSahE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2RxMlstuPOKZ4Nz1Gs/lBPkTpqOu+5eOiP/KhCVmEuA5yKn51UkBfJ2e10xXJDac
	 5B8Hp2Tuxt9pCmxC4idTzn9uC2nhMBVOPZmRwE2tanI+ibn2X89W1fgL9oxvutBdri
	 Evm2UTnpklYn25H+9lvx/iWfS6vvYB3az/2IOzlU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 461/986] hwmon: (it87) Clamp limit values before converting them
Date: Wed, 16 Dec 2026 15:45:20 +0100
Message-ID: <20261216145340.124493667@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


