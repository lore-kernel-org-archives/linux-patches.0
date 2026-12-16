Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436504;
	b=DYHGgLKlG9pcSN/DU2IH/3SxyAFd67/KgXF/erPPf2LzJt6VV7ny8ZtCAVEHbPsV+uCu
	 eQbmWzVv8Fv/gl6tgXBSwE2ZkuMB5Db82whbYUNpKVy6+LNybR/fMYgidyF70EkVFi5/2
	 J5CjvoIltglIJmpzsC78Gr1x4b7Kxp417DX8gxkfdQPQ1iEZlk076/dYvJ4hLgtZtXBGZ
	 IPg6LuHhVCk97EVtpqVnxfPtLP87iUzFZsG8oTMNEXywC4nAGQDE5uQh/mGilBbXXyZIc
	 H10dYoEAGg1PhbhsJO0gTyJnwFe5/PS3LG64BQ/yUaJQT+/uXMnPyL8m/X1UPQHUrCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0EtCCRoCOJeXXKH4lp5UeUYA0I6MQw6A0TTxc0NxtE=;
	b=TCbtMDem2Bqv9wfo0xLcCQNjSBjs9kWLx2y+DZhJxOLb/VJvH6stTPpy+TngxivWbPDc
	 hoaQpeN+Tlrl2gvpSR40ywD3OrPkiBxEeR9fRV84+7TPqwTQoS49up1D7IwoCjNf8Pzn4
	 FwY9jYdpIAK6maGoJG3kQc7gd7YzFNRdVS3J3+hCNRpHk3SYmmXIDbJn8/iMUdmxnYmt+
	 j1xfAbDeO86EwnlJnQs5NwBR1sZupL3k8NeKDAkIcS88qQQVLQPjBQqP2GqNnZZsJI1SL
	 VQ/EbPTskasQuo8eStvTd6iFPqJvZLETE+pPURfVZEutDI9eMVozwZEfB/zPh/GgX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVDF+Ubx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC018606A31D;
	Wed, 16 Dec 2026 15:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVDF+Ubx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA521F00936;
	Wed, 16 Dec 2026 15:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436503;
	bh=r0EtCCRoCOJeXXKH4lp5UeUYA0I6MQw6A0TTxc0NxtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVDF+Ubx8Ka4+iXkU9x6d1BqxRs1sCQsGHSAuCeF4rioxWLH2PYg+J5LliKoZ/6qW
	 7mIi2E0CEgxW4L9zl48fII66jhUnHTKD9vNXssCxJrzXovSiFzuFy8LmzRqfO+ySb1
	 JcTFP8y9HwEb/7EBTOqs+WsYhMRGzjg5GZh+Tgmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Navon John Lukose <navonjohnlukose@gmail.com>,
	Sergio Melas <sergiomelas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1080/1124] hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10
Date: Wed, 16 Dec 2026 15:53:41 +0100
Message-ID: <20261216145409.862787352@linuxfoundation.org>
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

From: Navon John Lukose <navonjohnlukose@gmail.com>

[ Upstream commit 03699c24d1ca308e117c5500dc4360b884719412 ]

The Yoga Pro 7 14IAH10 entry names \_SB.PC00.LPCB.EC0.FANS, which this
machine's DSDT does not have, so probe matches on DMI, fails to resolve the
path and returns -ENODEV. The EC exposes its two fan tachometers as FA1S
and FA2S, and loq_15iax9_8bit_dual_cfg already describes that layout. Point
the entry at it, and update the reference table row to match.

Fixes: 9c110a467686 ("hwmon: (yogafan) Add support for new Lenovo models")
Cc: stable@vger.kernel.org
Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
Link: https://patch.msgid.link/20260913214713.205208-1-navonjohnlukose@gmail.com
Acked-by: Sergio Melas <sergiomelas@gmail.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/hwmon/yogafan.rst |    3 ++-
 drivers/hwmon/yogafan.c         |    8 +-------
 2 files changed, 3 insertions(+), 8 deletions(-)

--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -108,7 +108,8 @@ has no dedicated DMI entry.
  83KF           | XiaoXinPro 13ARE    | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  82KU           | IdeaPad 3 15ALC6    | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  83RU           | Legion Pro 7 16     | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
- 83KF           | Yoga Pro 7 14IAH    | 0x06      | \_SB.PC00.LPCB.EC0.FANS        |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x104     | \_SB.PC00.LPCB.EC0.FA1S (Fan1) |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x137     | \_SB.PC00.LPCB.EC0.FA2S (Fan2) |  8-bit | 100
  83BS           | Yoga 7 16ARP8       | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  *Legacy*       | Pre-2020 Models     | 0x06      | \_SB.PCI0.LPC.EC.FAN0          |  8-bit | 100
  -------------------------------------------------------------------------------------------------------
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -84,12 +84,6 @@ static const struct yogafan_config xiaox
 	.paths = { "\\_SB.PCI0.LPC0.EC0.FANS", "\\_SB.PCI0.LPC0.EC0.FA2S" }
 };
 
-static const struct yogafan_config yoga_pro_7_14iah10_cfg = {
-	.multiplier = 100,
-	.fan_count = 1,
-	.paths = { "\\_SB.PC00.LPCB.EC0.FANS", NULL }
-};
-
 /*
  * Lenovo Yoga Pro 9 16IMH9 (83DN) uses the PC00 namespace and has two
  * 8-bit fan tachometer fields.
@@ -234,7 +228,7 @@ static const struct dmi_system_id yogafa
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga Pro 7 14IAH10"),
 		},
-		.driver_data = (void *)&yoga_pro_7_14iah10_cfg,
+		.driver_data = (void *)&loq_15iax9_8bit_dual_cfg,
 	},
 	{
 		.ident = "Lenovo Yoga 7 16ARP8",


