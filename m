Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438764;
	b=UR+IS3vNq9/LOaJQuKtOVqjwDEp97wVj0pW9ChkvEO3qay6C3HHh9zzZZZXWjwj1GhHe
	 H/GLL2Nh1mLbBMv/tyhsTLRDZiT3MApJ0JGxiE1Q9H1nNj2GSDaMEnXDGfakRBxlzDKNk
	 bIoc5efIMybQFgSQxLuuiwgn74/u4QHWYpccjzIP1vnm4HsF3uj83gn21u2ZAdqTfEOoe
	 WhsNbhP2a31tfqsZCje57APwkkSvuZWLiyevstY90VEGIVb6JFgZ0QiIZLsnHSbhu7ZAQ
	 fSNOSYU9inV6JTjYJTHIEKCL9w41psfKpY7fZK6zW174JkrE9RlJbUwVlmMP2sJaLWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q41+j5QSZef1dXWAms2ZseRWedlGbjn+igaCjK13YMU=;
	b=o8uj5676N5n5awfg5HLZmWR1jx9o/qdttsV4LTUaYAi9/6+E1/IGmjicMkg8CvmOiuEu
	 TJEm2SnM55ugp2fv8kGIAxkScFk9Ddv1uqZwcX+wUxw1wKx8OA7h466zj7d+px5v3Egng
	 cpNE9haLTEZ+MOE/LKN0+LxBQJWXwUjzKsAerYu22LK7cWm7754LAsvXyCDP3lSbeSm1S
	 m7tELMRy7ya55/nDxVWxPekeZb2H0zO3KsNocFmuCr8McZy6rYYAKJzXHLycQ7ymgG39u
	 irPRWVO2oIfEnrkORVQ6K/3tBCnMd34oI9v41HF9bZmxQdqdGGuJDiM44EmYODQMnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FhugUl5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57AC606A320;
	Wed, 16 Dec 2026 16:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FhugUl5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339071F00936;
	Wed, 16 Dec 2026 16:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438764;
	bh=q41+j5QSZef1dXWAms2ZseRWedlGbjn+igaCjK13YMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FhugUl5+FfXRZGQiGFdrpGFqOQ9YW54du5YtjfU1UaHxcxnDgVY0CRov/fcwPVToD
	 9H+gNRzddbAYhU1DaLKGU4mBSALuq8IopJkYKZoSh1VqjdhXOm7aWxYUTHEBY9rocU
	 jSSbbbJ49zJFeby5qOTgTyJYAKsKc8NQTjI3v4Kg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 459/986] hwmon: (lan966x) Select the MMIO regmap backend
Date: Wed, 16 Dec 2026 15:45:18 +0100
Message-ID: <20261216145340.078610320@linuxfoundation.org>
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
@@ -981,7 +981,7 @@ config SENSORS_POWR1220
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring


