Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441391;
	b=zVGrVnb8fS3pRwBrnomwpNUNcXP1/lUYoDVcpsGuc1VOjZM0SqPTi+a8yJI+tUZkiuQc
	 BFAWsIojMoZcr1mlaW+gSM6wTHdUPqc2N7WVbHIcJjqGx2tS5LN/sxk7rpm2lLd4jNQhl
	 XdZX5rb8fk5LWmB4s6nSm7IVCqTblFXmtALeYxHXMwQ9ZgedQOAnRne8ES9GcjXcCbCC1
	 h8Z4tfLheW45rQ+MlI2ZA6hxyi+9jA2lFLQTNf+3/7vjEPIXbHPDQtySCZ3YJ18434ag2
	 fvmFC2xJqwt+oD3t1ivx7/nURNC8xfovpTzE9yH1v/TWQwObZXtD5wFIIAWUNuBEYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JLrkaKL/MRIywHLkXDnarkkHsbM4o+uqYgb1asNTPY=;
	b=kKN9GdSCUwOSo9t54IA+bi49sWXNLbFYZbl1aK2cuY7KgCXIA4k7/q+v8bG/JonNnw2G
	 TZoAxi8OyArmJsGty9jKWl5Oh/OqD/jydN6ILlL+NqnHKurbqx2A8/JtTehPp51olbrlM
	 m68gsmsCqyipoR8wmuHoGzO6Ka0ODoMI39zkE2stK9E1q/RE6T5C1hMKV+RAx8ye8Hjqw
	 f5xwn6fDQy3o2/vPFsufWdoG1QRoQRxvYguOlCpiBMbmaCGGnHU2dvzhVKWiGC/18YSPE
	 NIFxS2ShVzC4IXWV/AwiQPaPkbXRpmNZooe/O89Vw0wOPCPSaLKpOjpxIv8M94GrAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nw2DxevJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F94606A333;
	Wed, 16 Dec 2026 17:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nw2DxevJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169B61F00936;
	Wed, 16 Dec 2026 17:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441390;
	bh=7JLrkaKL/MRIywHLkXDnarkkHsbM4o+uqYgb1asNTPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nw2DxevJQR6M3+SdmJ9HuoAvyo5nbzCZQotupVSauq2o+NfAE8PUMA6dB0kkkEjo0
	 +eaY6T+ddgg7QQBCl3UAR92V6siu2nIj702/2gHGty6UCL4Uc7rls/5ggqrL3CipHv
	 Op6XZedPKnPOY8KSnZTQx0i2miC/4bhKdGBOaK5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 407/747] hwmon: (xdp710) export the OF module alias
Date: Wed, 16 Dec 2026 15:47:57 +0100
Message-ID: <20261216145317.013718630@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit be2074755704c46160a9962b0c1a187e02f52808 upstream.

xdp710 exports its I2C ID table but not its OF match table. Export the
latter so the OF modalias generated for a device tree client can load
the driver.

Fixes: 35fe06d94e39 ("hwmon: (pmbus) Add support for Infineon XDP710")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261203034406.62675-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/pmbus/xdp710.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/hwmon/pmbus/xdp710.c
+++ b/drivers/hwmon/pmbus/xdp710.c
@@ -108,6 +108,7 @@ static const struct of_device_id xdp710_
 	{ .compatible = "infineon,xdp710" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, xdp710_of_match);
 
 static const struct i2c_device_id xdp710_id[] = {
 	{"xdp710"},


