Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388484;
	b=czN089/lEo9Tm1QVvpYOKaljSI8S83nHtfHrFNnJaRsWDKqqVlbANu4PZViSp7b0cTx8
	 znjmlVL2TV1FT/SYnWG+fM1M6sTIWtRaARlnAd/cDdB9ok1/a3pnVP0PEjKIE7M2Y/vHC
	 8nwt/CpmIPhUikFcQFo23k3dDhjvTYo1UnDkjUFa9YPm+iBBL3NzY7JTZSIqTu7DzAMDV
	 qdzYRpczg6pOSgcvPDiddAxXE85lMQ7HPcD4kqO22JEGaEB6hD6ZQKqbU9f9tM01A596+
	 8eTfinxO0JJoTcCyQmSJT8J+8RhD/xRllvimGM3zQfowEkKbxlI+ljGsl4D+v7oCy0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gmj7ay7VeaGMBuLE4vskx33eS4s2hbcRPdTSEI3fvI0=;
	b=YE8ON5lohJ5Wm171Fc+iW7qQ0NTFMaOZ3st+nt2GLCfd/Fr5jmAcTvUi5TZ/VEZnYqP7
	 cu37P1YoiETwIBCO9kJ9M4jwiBH9VAt6XIo9R2j8O7JnDeLcTuhZuCFC76rWTq5PKFhES
	 mGcr1PqhqfnDoxONw4j8Idm0f2lIP1+yLdPpIDMli75jmJdPIOEK0YmbknOWkuVborAnY
	 +I2a7tpcG6eezP5J8piCAIqffk5H8Hp8KqN3d6O0dlm7xxPY2kR2ESHMCIoyUfBCRwH6W
	 39ESLveZCBY6b55aQCxUFIGKt1x7JWYQqW+O/oRedj8R5tur01ksvNKiXYQEAqLj7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ABPYmVGH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D348606A322;
	Fri,  4 Dec 2026 12:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ABPYmVGH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A962B1F000C2;
	Fri,  4 Dec 2026 12:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388484;
	bh=Gmj7ay7VeaGMBuLE4vskx33eS4s2hbcRPdTSEI3fvI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ABPYmVGH90kU0zRl7HZeGiq2AnmmayeH6BPTF3w6hWO9DPt5EIxnj3XVvIsk0JCQN
	 iOYFvw+lrpZ1ktnkKaFyJYanj/mbs5cTXucSjm8xG92WmE1TkivQ0z9yHPGO86evwZ
	 8SUQS6sCx3NPdRELTrOwFqw80t1KeVgzY8w3dOOo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vidhu Sarwal <vidhu.linux@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0634/1059] iio: humidity: am2315: fix negative temperature decoding
Date: Fri,  4 Dec 2026 19:02:45 +0900
Message-ID: <20261204100700.507948041@linuxfoundation.org>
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

From: Vidhu Sarwal <vidhu.linux@gmail.com>

commit 0a570feeca37d85fbfd6b4f6e3d9f33e1461c634 upstream.

The AM2315/AM2320 report temperature as a sign-magnitude value,
with bit 15 as the sign and bits 14-0 as the magnitude.
am2315_read_data() stores the raw value directly in an s16, causing
negative temperatures to be interpreted as two's complement. Both the
read_raw and the triggered buffer paths are affected.

Decode the sign bit before storing the temperature value. Positive
readings are unaffected.

Fixes: 366a3270c1c5 ("iio: humidity: Add support for AM2315")
Signed-off-by: Vidhu Sarwal <vidhu.linux@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/humidity/am2315.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/iio/humidity/am2315.c
+++ b/drivers/iio/humidity/am2315.c
@@ -113,6 +113,7 @@ static int am2315_read_data(struct am231
 	 */
 	u8 rx_buf[8];
 	u16 crc;
+	u16 temp_raw;
 
 	/* First wake up the device. */
 	am2315_ping(data->client);
@@ -144,8 +145,15 @@ static int am2315_read_data(struct am231
 
 	sensor_data->hum_data = (rx_buf[AM2315_HUM_OFFSET] << 8) |
 				 rx_buf[AM2315_HUM_OFFSET + 1];
-	sensor_data->temp_data = (rx_buf[AM2315_TEMP_OFFSET] << 8) |
-				  rx_buf[AM2315_TEMP_OFFSET + 1];
+
+	/*
+	 * Temperature is sign-magnitude, not two's complement:
+	 * bit 15 is the sign, bits 14-0 are the magnitude (x0.1 degC).
+	 */
+	temp_raw = (rx_buf[AM2315_TEMP_OFFSET] << 8) |
+		   rx_buf[AM2315_TEMP_OFFSET + 1];
+	sensor_data->temp_data = (temp_raw & 0x8000) ?
+				  -(temp_raw & 0x7fff) : temp_raw;
 
 	return ret;
 


