Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443276;
	b=z9+ymjdh39JrpOBec9DtSPzu8xntEfVll5cyOKKakc3fKFfcEEAZ6v0FZRQP3Yb/+Eoc
	 hR5TuNQoCajiloAlJ4RtsXHST6nF9OfcWmdhQid0481TajXiEFA1JLM0hvcFA82xPrris
	 r1GOuMLdFKy9RpdyeG6ma7aqPLWZJ5BIJwiDk6U9g49rkFgD1YrHtMApVqs8W+gKtCxWr
	 6cH95CeB4BIZ63fVAQaxlRsC+WAvcpbN9RTie/04H2/MZu/+tPMi1ngrCZ0t+fg0M7qVN
	 5b9Oc8oH2reZ+OyTm7qMkY2fxiKD4M1VEYxZbGgZ/aQxhhmp4E/5Rt/aCOH2z+2IZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcE9OFMSZx2rLx3gEy3EAntl1JEIVPuJRkZywiYszvg=;
	b=HGnLPJM7fYNR3SJWW2jbB16NFJ4QaphZX4RQ3tq0l3wkmKs76sSDk4JVJxXZyHcnt4ns
	 4kYAr4lzOtOArl9oQJRdzigEXF2lWvIUacBp5grLUGriB19/d9SwC1IiYIke6dC/RF2pw
	 XXpAQ1vz/14mTbBki6agQngim7IuM2XctieZd8tDI9DpJmf7w2UxFIH7C2mQbNWQ8eAoC
	 2r2hvLpHkMsku8lGC9K8MwtOs+jCn/vIFEI5+HSIu6IAUCnFF5/QQ+yfsqSrJ9/hXCT64
	 Hzg45kUjV2/W9oAAWHebFwpeTetZk1FCSiD9+4DT3BCka232z8LeXSc5gGpVXpX62VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdJUsq4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEFC606A31D;
	Wed, 16 Dec 2026 17:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdJUsq4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF81C1F00936;
	Wed, 16 Dec 2026 17:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443276;
	bh=YcE9OFMSZx2rLx3gEy3EAntl1JEIVPuJRkZywiYszvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdJUsq4f9m1dqHF1IfLaWEbsKkxS9NPA/DfIeoAWJCCBsUZIkeHBLWIG4SaUvdcTn
	 l1miUfjxYKbVrQpsgeeBQGT846rln7zijeKvsis5Y2oBWLkTcML7ebyZhDQTXorlaB
	 P2aHBF5nhzrdsP8k0c+4RWs3iXC5UCfDO7YQdyNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 329/631] hwmon: (lan966x) Select the MMIO regmap backend
Date: Wed, 16 Dec 2026 15:48:25 +0100
Message-ID: <20261216145302.848753926@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -855,7 +855,7 @@ config SENSORS_POWR1220
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring


