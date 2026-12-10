Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911275;
	b=K7h5MMSOLDBXO8jlrPYUuZKfphbZUclnfuwyWefDhZP49FG+Kz/fhsVzR6P2FE3UQm2P
	 6wak/zh1n4MUC39Rc06qAW85aSwb7bJTK+LTdZ37UCN0UUpGz11Bw4OMCdqeqp5GTblp2
	 LY5PiwDdjBh+hc3sl3F8/g3EcptXsnLDomrEL7dslllxILwo3yZQM9mzT3abF32dpQPUM
	 3V+RhuH4yjtDB0nNB6p4wfeSYJ2LHSFdr9+LZy3dOQr7E7DajM8+cxmZX0r6hJZ48MJQ7
	 HYia7bn+k1KoVMYsEizPnG70INYhH4U2a2pQo0w/nGZxtte8MQ0ZrF67NJT8cL95d0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuL2V2BJgADEHxzlizd44q8ttxrfXdia3eOcha9U36s=;
	b=LIu5e61V/0INrOAbEAQvw31YgdxzU+XAtdDvoOPsHbMtr1iCqxlLWQkjNvazXsdLTo16
	 M/QqWITKsnh7KLXfd4qWEaXm7b3Ha8mqMOKiUwJ69D04QF2UI5HHK50bn1uyzG3iuI9Y4
	 hLBD+AHtPc1vjaofzaRYBzwNkYG36UCnDtN+CMhgOqjHS4C1J5vt7B66PdMKqz85tWlFA
	 l7Cf3fxqiEKJVb4WLcgDxftCdwxyjKNuh+StcKJ+aRZD7mQ8QDeAelKqqtTYraauAufkg
	 paXJNkrSzig1DXWRsepZ7qzYelk7ki4hNuoMmEhO6X/eeaZHYZvj7+lP9XkUgixQEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u9YFFu3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBCC606A325;
	Thu, 10 Dec 2026 14:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u9YFFu3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC341F0092B;
	Thu, 10 Dec 2026 14:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911275;
	bh=QuL2V2BJgADEHxzlizd44q8ttxrfXdia3eOcha9U36s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u9YFFu3WVoKb0CF9odZ+9y23h3fXTPW6K7+yT8XLdcPd06XkewrnBFx0+FK4khKCC
	 QVuPlKoRaLFnE6HKSxfFJ63HED3L4LXHLH127RQA1sK6/54FrFUnnjE+QYA0YoBmJ5
	 sEcfLNOVO/fwkoW+VU9NA6/0pTgKm/nFicX5p6Os=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 369/509] hwmon: (pmbus/ltc4286) support building the sensor as a module
Date: Thu, 10 Dec 2026 14:38:36 +0100
Message-ID: <20261210134033.133383557@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/Kconfig   | 5 ++++-
 drivers/hwmon/pmbus/ltc4286.c | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index eb71a0ac044b2..ee6be50191943 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -320,7 +320,7 @@ config SENSORS_LTC3815
 	  be called ltc3815.
 
 config SENSORS_LTC4286
-	bool "Analog Devices LTC4286"
+	tristate "Analog Devices LTC4286"
 	help
 	  LTC4286 is an integrated solution for hot swap applications that
 	  allows a board to be safely inserted and removed from a live
@@ -329,6 +329,9 @@ config SENSORS_LTC4286
 	  If you say yes here you get hardware monitoring support for Analog
 	  Devices LTC4286.
 
+	  This driver can also be built as a module. If so, the module will
+	  be called ltc4286.
+
 config SENSORS_LX1308
 	tristate "Luxshare LX1308 DC/DC Power Module"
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



