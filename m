Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434950;
	b=gApAr80o1a/B/XlV08zvMaZZBvMp8qBkSbncwhEQX8kNi1kgl1XaeSp3CKyKbBoS60w1
	 uRTGi0xdoba5Y+yUhQUliCWi0GYoV4enMR6VBRZYLGk2vB9Nk8eOSOYzmcuf605wCPp/M
	 hqjAO6xSDtffTrH/907Yl5PsRGVKGCgcHkmFJDxkpZXWhkNQY+fAVOL2X2ZlDeJ0aVMt4
	 3/YZ1pmU1qJyk4WC/GisHIlHlUHRe5y9isTa1jsBZXV8txID6Acc1XWTRUfUNeIQ2Fe7B
	 TFMqJILNxXY1XQzzORthVBzlJ31Pw5y/eA6lPMhXRgpSYJMEzZz9j5qp6YSRyPHd8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nN4P1v+voeIeh6YocLF1k6xGVuXDCTht033YwmWJHkI=;
	b=mIwy+jr9nF89coI+KWP7mWJp1XMahko0U8WH/4BIZXvUbwcZo3FOsYE+qOE5hg2nc55t
	 l2QKSwTyEniot6vuoOCjd2w7qgj6C9MZsJi2sRCzZHO3Tzb5K4AE9kQFbZ0XRDi+IkWgE
	 Odr6oTXBMaScguo3UiZis2tfvFemwcgTkSh4CICFihRGliebIrJB4D/USn6VuQScHBRca
	 mhGv5fwrXCNzIzzzV8HEEN1vUcVswtXHWgRxG3Q9x3Uevs5jWPgNNK1facUU4JZ2MQWCk
	 VKboF9yfp2kM7ltvFFkYbG2TCbnSTK14SUCdS+8/eKMiJ9vAMgMDX80rkDQor/d0dWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m9eS81T1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4D2606A68A;
	Wed, 16 Dec 2026 15:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m9eS81T1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2C71F00936;
	Wed, 16 Dec 2026 15:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434950;
	bh=nN4P1v+voeIeh6YocLF1k6xGVuXDCTht033YwmWJHkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m9eS81T1nSVgrjVtOMecT8MSxuTUboVaIvcv8cp6AlosPdluFAWlDlWy37pD5IswQ
	 6/b+92xO5kMtofPWfBgjvT+EYgyzjLXKFfOienj2i04Qurw5yln3e1MDUHBZNDACE5
	 Zqar7CNpepjsf2jaiww0Mg4Ux2Vowum76UDrdVcQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Haberlander <markus.haberlander@rosenberger.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0525/1124] hwmon: (cgbc-hwmon) Add module alias
Date: Wed, 16 Dec 2026 15:44:26 +0100
Message-ID: <20261216145355.633941165@linuxfoundation.org>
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

From: Markus Haberlander <markus.haberlander@rosenberger.com>

commit 9c0710316e503275ca4ceb67d1cbfe2d1924f1e8 upstream.

The board controller's core driver adds the hwmon cell as platform
device "cgbc-hwmon", but the driver declares no matching module alias.
Built as a module, it is therefore not loaded automatically, unlike the
GPIO, I2C and backlight drivers, and the sensors stay missing until it
is loaded by hand.

Tested on a conga-PA7: with the alias, the driver loads at boot.

The patch and this changelog were drafted with the help of Claude
Opus 5.5 and reviewed and tested by me.

Fixes: 08ebc9def79f ("hwmon: Add Congatec Board Controller monitoring driver")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Link: https://patch.msgid.link/20261123-cgbc-hwmon-alias-v1-1-3054681f984a@rosenberger.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/cgbc-hwmon.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/hwmon/cgbc-hwmon.c
+++ b/drivers/hwmon/cgbc-hwmon.c
@@ -336,3 +336,4 @@ module_platform_driver(cgbc_hwmon_driver
 MODULE_AUTHOR("Thomas Richard <thomas.richard@bootlin.com>");
 MODULE_DESCRIPTION("Congatec Board Controller Hardware Monitoring Driver");
 MODULE_LICENSE("GPL");
+MODULE_ALIAS("platform:cgbc-hwmon");


