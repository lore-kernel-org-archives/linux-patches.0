Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438983;
	b=WU1uP+WlC49Fx8uGfVmut4SNOGk3CNdH5Ed2lS3UeaLC/STky3ivX1cG9Hyg9Ji48TGo
	 LdjcvtnR8r7qY/8/cBz0Wte9NhrwmWu8Q6ro594qK5MQQRmmancY45nQHygUhj3p/j4CZ
	 Z3nuZXI1ebS9JaXK3MlRUCBxf7zQZ5Qpp8x0enJrFWe9gRdtmc0dET0wzfEXsbVP8Pjq7
	 pCoLVisYLlSkd598fY6mQ5+CHJBCHqgFWaa3nrdofS3DheNI6ZoADTf6GL+tZa5Pn8ilg
	 gvaHzJNdqJJ/1m7UDCmlYxtaO1VS8yGVtPeRRtpQihdiRxFBbsEElGFYuBEp8R0HWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/iQtAddM8b3Jcc65ODb+4MXZ1jIAVLzxHb2jk1oQGQ=;
	b=Gpi9bYBtvpISz4aemMryp2ydnCaERgwC5dRNRlsv3Vg5/MAVbMDJ/KF2CK85RXT+f4BZ
	 8u6Cs8HpXC9804Fuw+9bbBBFG3qzSWo//Q95CBHi0V9xi+X1AUAV50cgr90R3eoq3L8BO
	 WYWRuW6FE19qRjKAtD0DUlV6fIbkvFNbYHioL/eStU4atGrdu+WAhOhz1pqE0cKWidY/N
	 LIndJ4WE9H30dKDi7zcXdFTAs79Li/3UI1Y5p/nkQvHtPWuXcYjVUKcqbwVuT1aymHq1j
	 ftAaebpWp38yj+gKM5TbvbKTpXPssroqkWSmEKpsXguBHh4wIXWqIksEMv2yWQVZ9UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBMGt6pX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7530A606A322;
	Wed, 16 Dec 2026 16:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBMGt6pX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76FB1F00936;
	Wed, 16 Dec 2026 16:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438983;
	bh=F/iQtAddM8b3Jcc65ODb+4MXZ1jIAVLzxHb2jk1oQGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBMGt6pX+eCdZwXt2YAclaCOkec3ABRulhRrStKBQkMuds98nBV6PDHpvTptJTDD7
	 uWKeMEUkNggxz90oJRsPfdkXd2+vlzjXpOHqSB5+5pricUpQPk0QulSz3NtemMAdVJ
	 HiX6wpAIx77I6K5bu1cKGBrQNhDU7rWAHxhAvgTk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 536/986] hwmon: (pmbus/ltc4286) support building the sensor as a module
Date: Wed, 16 Dec 2026 15:46:35 +0100
Message-ID: <20261216145341.809651118@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit fe9810da12806b2903d9a0f72c6ee21e3106b045 ]

With PMBUS=m, Kbuild descends into pmbus/ for modules. An ltc4286 object
placed in obj-y by the boolean sensor option is not part of that build.

Make the sensor option tristate. Export its existing OF match table as
well: an I2C client instantiated from a device tree can produce an OF
modalias rather than an i2c modalias. Keep the existing I2C IDs for
other clients.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 0c459759ca97 ("hwmon: (pmbus) Add ltc4286 driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/179634903882.74470.12607115542458648726@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted Kconfig context to use SENSORS_MAX15301 in place of the missing SENSORS_LX1308. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/Kconfig   | 5 ++++-
 drivers/hwmon/pmbus/ltc4286.c | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index da04ff6df28bd..a22967ffb0bac 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -284,7 +284,7 @@ config SENSORS_LTC3815
 	  be called ltc3815.
 
 config SENSORS_LTC4286
-	bool "Analog Devices LTC4286"
+	tristate "Analog Devices LTC4286"
 	help
 	  LTC4286 is an integrated solution for hot swap applications that
 	  allows a board to be safely inserted and removed from a live
@@ -293,6 +293,9 @@ config SENSORS_LTC4286
 	  If you say yes here you get hardware monitoring support for Analog
 	  Devices LTC4286.
 
+	  This driver can also be built as a module. If so, the module will
+	  be called ltc4286.
+
 config SENSORS_MAX15301
 	tristate "Maxim MAX15301"
 	help
diff --git a/drivers/hwmon/pmbus/ltc4286.c b/drivers/hwmon/pmbus/ltc4286.c
index 8715d380784a0..9d62f6d975a63 100644
--- a/drivers/hwmon/pmbus/ltc4286.c
+++ b/drivers/hwmon/pmbus/ltc4286.c
@@ -158,6 +158,7 @@ static const struct of_device_id ltc4286_of_match[] = {
 	{ .compatible = "lltc,ltc4287" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, ltc4286_of_match);
 
 static struct i2c_driver ltc4286_driver = {
 	.driver = {
-- 
2.53.0



