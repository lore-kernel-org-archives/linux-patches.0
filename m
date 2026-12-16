Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435084;
	b=A8P8YB5uicQbTmY+TutfuIl7d7xVTyKL3i9xVWUP0zK3K3fx/gNhCFopQVEgVagGnOw2
	 xFth3v0F4IOz+1db/83mGKM4ExpoqBb2e6gP9m8SYRRgoq0rBve/xxR1/PcBU4JCdaTot
	 BOc6LnG2X/1n+8eInNRTl5dKgn9m5qgZn+Y0LQsNiGVAEzRixcpHWTYfM28Vp9f0KkwBk
	 oxnR6ZUeC3CZzrino6QeQ7Mdzu8TZSDi+9vZJbSVNu2P5FFXwt5cPaMtygau0F9QeNahV
	 9Kl/DcussMFfttzhKUX2fFcqW20A57/EvLWwj2VFYNWON7f77pGBcrIoxka1dbuA73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WsiD+yhMyMtCQdXqATC9yfsaMU5c0FCeB2ZZBYZtFEQ=;
	b=BGoi6nZVnnmmIuUiTQCAciCd406TVHgxGCw2GfdUJD0Y++M4ipu6BqJCnK4CD2UbShGG
	 SsVgbzjMQjXX6vyiJzX7jkqOt+OS/EPE9f0RXw1NL3cZK2wK9EaJWU89LEqujDKgV0jlN
	 M/yCCz6gVVXICWBP5TMTI5GUY413EjbXn5WDZIVWYJtOrmngmvol4zD38A+QTJ/WHl49D
	 mmuxR4e3qP8CwCmT60+hP1V1xiE4VPOx/u4Zw2REYd5kvCeADFhPI0a4R7+H9xElB/6j/
	 D2DO5EqzXXDuuyUmhIJm9JalNffXMHOFgIxNnumgi8I11PFGLA2kIs91JVz72ANMCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BKlcL3Jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28BE606A31D;
	Wed, 16 Dec 2026 15:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BKlcL3Jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241921F00936;
	Wed, 16 Dec 2026 15:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435084;
	bh=WsiD+yhMyMtCQdXqATC9yfsaMU5c0FCeB2ZZBYZtFEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BKlcL3JdwSz3wkpHrVZHDY69VTukkbwOvLnCG0I6EUWHYph4DBn6u3Xn49dVJUojl
	 NCqKL7sAaGBCkeusTfk8y3XJoEu3xVT4AXfp+MQR4WFq2Fp043p4lqmsFvEFLkuMOb
	 u83x0chh5mEU8roqZFZngJrliSuVsB637tQOtKgg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0536/1124] hwmon: (lan966x) Select the MMIO regmap backend
Date: Wed, 16 Dec 2026 15:44:37 +0100
Message-ID: <20261216145355.928518707@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit 432dccc439e82c8cde4ba5e52f820ae356564229 upstream.

lan966x-hwmon.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261130132053.82864-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -997,7 +997,7 @@ config SENSORS_PROM21_XHCI
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring


