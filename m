Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441597;
	b=KLrrROZ1Nb5Zc9B4dr0furFSJ3+JtdyGhaVCLbWs4oLMww4nruDxQYIMUOqiQRvvRPZT
	 6SFyZ0czoHu+hTAjGhPfULLk9DRg740Kf0SLm26ed4KR/33xA2iMC/GD+VyNW0v1r5gNH
	 fD7X+ysFyT1ghbpLZXO7MYpRX54x1RfrZPwrqPUeKvSvbHj/JyITUgPCDgmM+cOQAOFOS
	 Ab5cMqRv5vqlxZLULEUqKk4AZtCsszPXTnfqQX1SPRik+3ua9TUEoyirCW8JgxxLhFzBV
	 uHpjMeFTe5uqp4CB4qwVKpIUuChszlk9u9BWIq/yCNcg+zO9hO2I8EenpdiItTDWiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D12mThPaoDK9Lg9D+/zpVohOj9O+Yko5CmmPoHVugYs=;
	b=eRD2bMTSXdl4f4tVNEbvkgHNPp7giNRaEN1bzfE7zPlxwwEbiYCVaRRf97J3zcodPyyf
	 oVLr9rLQEFkOgTRJnT4qXNiXgrz/E7+EqXsp1EF/fXbUwamXq6GlbQPR+/JDncC4yUZn7
	 xw6s+RCJg43udEdySn0f/XcaGdNIngPHBvJ+9Zp7m5qYMyLM+BlLafYQzxpCC1k7Zuakq
	 VOHtWoMBS4vNIU+5hxS1xUCBHbKAIdW8FHJTxc7/ab+9GIs+CXmjONkGA2pYI2/TNFrG7
	 JgxuAr67kc+Fu21SgdKDEFnpvMYqelKDUReT/iqASzzKRMVMRGdXtUPBK0IjtMFmpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06t36pPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E35C606A31D;
	Wed, 16 Dec 2026 17:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=06t36pPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733CC1F00936;
	Wed, 16 Dec 2026 17:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441597;
	bh=D12mThPaoDK9Lg9D+/zpVohOj9O+Yko5CmmPoHVugYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=06t36pPfMfxG7KUXYkDX6FrioMV86AQhXJ2+6zi6GE2YgvmgvyzsXJBSy2uvvgWAv
	 WLKZPZxEayNB+fbD6YPd30pQDtvGmKLmfCS8bGttWJHr3V1xwNzRE6H0yONI5/bWd9
	 syJjeq0Q1ZH+WDHTdGLYElY5rHVi+A6GHQXj2eLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 482/747] hwmon: (pmbus/ltc4286) support building the sensor as a module
Date: Wed, 16 Dec 2026 15:49:12 +0100
Message-ID: <20261216145319.023220123@linuxfoundation.org>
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
[ sashal: Placed the LTC4286 module help text before SENSORS_MAX15301 because SENSORS_LX1308 is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/Kconfig   | 5 ++++-
 drivers/hwmon/pmbus/ltc4286.c | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index a4f02cad92fda..9ed006462e09e 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -238,7 +238,7 @@ config SENSORS_LTC3815
 	  be called ltc3815.
 
 config SENSORS_LTC4286
-	bool "Analog Devices LTC4286"
+	tristate "Analog Devices LTC4286"
 	help
 	  LTC4286 is an integrated solution for hot swap applications that
 	  allows a board to be safely inserted and removed from a live
@@ -247,6 +247,9 @@ config SENSORS_LTC4286
 	  If you say yes here you get hardware monitoring support for Analog
 	  Devices LTC4286.
 
+	  This driver can also be built as a module. If so, the module will
+	  be called ltc4286.
+
 config SENSORS_MAX15301
 	tristate "Maxim MAX15301"
 	help
diff --git a/drivers/hwmon/pmbus/ltc4286.c b/drivers/hwmon/pmbus/ltc4286.c
index 98831a927ffa7..5e14c60d61d80 100644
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



