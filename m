Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434986;
	b=Krzogsiq22pkj4OpT4N4iWX2cYlPRqB7GEyrGuyPfcDhE45fh2rn2T7oxRF7S+uf/09C
	 V6o/PggCTHErbI0JGoIQwzBugRjel02kDgZ/S+UbzE2YFYTMrUCldD2Z4ql+WZ9xMsqSR
	 rnIr/HkLmiO7sOAoWKHgkkmrp7xeeHZpDOCmmuxZ+alEqvfiF9BBj3RABMF5JCNagK6JD
	 Y2twS3LU6lY/mTXWMlGjNiZwODvmi7vNnkJ0ZSPsDZDUm+gtZrzIgEgEw+Kk2/c/91Y6T
	 AeaGNRl4pwbpspSpTz+EN3gqu1OMb8HDmKV37yf9XeOP38k2guyjhQg4AW/dNa+udzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVxgCK3S6l4ucKCwxpB+9SaYZsoXeiY+7n/Hs1AU04Y=;
	b=bMbVOf2qZZWHOYmHM4xxab+vs5BF6orl3S9m7DVL68EjdWIbeXYqN80cXatH/XMSXgnN
	 CJhWrjiUvchhoDaAoD/Ue/WgKEGgPmYjCCX5q9VNZxgm6NMqDQzNZkZlCoprAM645cxXG
	 i+2yzFsN3/l/4HqZ/VQVx64EPC/9TIN6WPHI3hEvmHbt3TaHPzHIGGoh0kIXC0DurGdBx
	 zZSyfbXvg5imbuK+38ukIpJjsKhAiQwr3lx628sQccaL1H5F/yWNm9heoEXGLEEy36sjh
	 w5rd8XrNPi2/Hgx2njs6+emDjYO3RLf8sH0aJuoVEKBFhJ26saEWx6iwfGi9MElI9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WejlQor+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87109606A31D;
	Wed, 16 Dec 2026 15:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WejlQor+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABB31F00936;
	Wed, 16 Dec 2026 15:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434986;
	bh=yVxgCK3S6l4ucKCwxpB+9SaYZsoXeiY+7n/Hs1AU04Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WejlQor+jgh6r2DzuaphyYFyjjhE6WCUgTmOsPjtH0Vwyn8y3pD2tATDJwECy0kDR
	 Z9DaMqQGPp6cAVnD3Jk+XyCmcem6BDLwTXx5ZBpQ1hkGDeFFlB8ymTGWC+iO7rJVTJ
	 hpj0MYgdhRTxDd8ZIIurBukeiq2r+MKQCaTcyDX0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0532/1124] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Wed, 16 Dec 2026 15:44:33 +0100
Message-ID: <20261216145355.821073077@linuxfoundation.org>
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

From: William A. Kennington III <william@wkennington.com>

commit 11815f8f5b3200e209d495e796b0d600110bab53 upstream.

Per the MAX34451 datasheet, legacy MAX34451 parts return two ISO/IEC
8859-1 characters in MFR_REVISION (0x9b). On an NPCM730 BMC, both
MAX34451 devices (MFR_ID 0x4d, MFR_MODEL 0x59) return 0x3236.

Comparing rv >= MAX34451ETNA6_MFR_REV (0x0012) and rv >=
MAX34451ETNA8_MFR_REV (0x0014) without checking the upper byte
misidentifies these legacy chips as MAX34451ETNA8+. That switches
PSC_VOLTAGE_OUT from 1 mV/LSB to 8 mV/LSB, reporting every voltage
rail 8x too high, and exposes unsupported VIN channels reading -8 mV.

Require rv < 0x0100 before applying the ETNA6+/ETNA8+ quirks. Tested
on that hardware: the voltage rails read 1x again and the bogus VIN
channels disappear.

Fixes: 19932f844f3f ("hwmon: (pmbus/max34440) Fix support for max34451")
Fixes: 596f410c05b1 ("hwmon: (pmbus/max34440): add support for newer version of max34451")
Cc: stable@vger.kernel.org
Signed-off-by: William A. Kennington III <william@wkennington.com>
Link: https://patch.msgid.link/20261128025223.2680033-1-william@wkennington.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/pmbus/max34440.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -352,7 +352,14 @@ static int max34451_set_supported_funcs(
 	if (rv < 0)
 		return rv;
 
-	if (data->id == max34451 && rv >= MAX34451ETNA6_MFR_REV) {
+	/*
+	 * Legacy MAX34451 parts report MFR_REVISION (0x9b) as two ISO/IEC
+	 * 8859-1 characters (e.g. 0x3236), whereas MAX34451ETNA6+ / ETNA8+
+	 * use single-byte binary revisions 0x0012 / 0x0014. Require a zero
+	 * upper byte so legacy parts keep 1 mV/LSB scaling and do not
+	 * expose unsupported VIN/IIN channels.
+	 */
+	if (data->id == max34451 && rv >= MAX34451ETNA6_MFR_REV && rv < 0x0100) {
 		max34451_na6 = true;
 		data->info.format[PSC_VOLTAGE_IN] = direct;
 		data->info.format[PSC_CURRENT_IN] = direct;


