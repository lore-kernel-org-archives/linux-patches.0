Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438756;
	b=vqGApo1mNEA93yX0dEsV3jWHJbckhoWV+sBBrPq9YMOp+9Uwj+HEA42jbztTD155EeP8
	 vFX64M/Vr6Mkinh0SQcyXczgnAc/O8QBXltcaMg2ibgkmjISreEQfiDhtmWteIL1RhMMm
	 fwuTiUwAl844XMRcJ0ZHtvqamLYLd/daIaqCOzC64/IDqlcu/IUmO4jimlIMqURfi9VT0
	 cZW5hXRvoqy38EX6ombZ3FkTbcNh7ZiZHKWoAD5dLJ7jZfiq8oNq8WrWvh1zGhttRc4Va
	 3AAJh/6PZKE9SN41lH1dl0hTpkQge/xDteOj9Z7rTKomc6busPdkFrAiycWdz0ycrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T7mQ5jdmAUlx0fbPX4FOiUbGuuPTME1/UFjHQNd9LLg=;
	b=VKiPrcSgXqMZEum/3VxBHu+0qIwHZwCrIVqGGn/RzBVi+kMBY3ZEOYliLYUTmKNtSUcl
	 vVeM8HLa7cMKme1fvExu/6HZ746eyPmFmT1pf2uUYJ2m3abvx1SWJ99xHwQKwVRvJvP44
	 qfwjtRKsxOwQoLJPPhPKV+tLGStALdMoNaZn9lDoR1M/cTTzwM45oduMI0U0XwHc7NyS6
	 cA/7VdF/cNvox9eGWchO2AEeo8Pwm/Mmiw8c5HDOKp74vefJLP3V2GTYvmiq5ZB72HiSr
	 JOfX4u4ujg7amRg9yXJMPGJ9FWW3MuNcIw0uf82nMJFxVGdm4dwLRXAHaAqcaOGWzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeD7l7So;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963F9606A31D;
	Wed, 16 Dec 2026 16:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeD7l7So
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6F71F00936;
	Wed, 16 Dec 2026 16:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438756;
	bh=T7mQ5jdmAUlx0fbPX4FOiUbGuuPTME1/UFjHQNd9LLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZeD7l7SoEa1LWYf7E6GWNuJwkvDe37fMMWs6HZfKQStIhKBMtoLZZdhhdFt30JXB+
	 hh1P5qNUPhWYzBZJ1JBc5I71ivB0kdIGRatfTnuKoBWJUtEgEeMwNzDluQqM/BG3cB
	 KfPjocEgg0thtwvWPpgGGxz2iwVU/OYvQsorQlGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 456/986] hwmon: (xdp710) export the OF module alias
Date: Wed, 16 Dec 2026 15:45:15 +0100
Message-ID: <20261216145340.011574271@linuxfoundation.org>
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


