Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443279;
	b=jHWrQqGhggweuNSXPwgfuMQb02OXl45N1oepG9htRrCFqpTbvHxc4UqXE/QS0y5V+LtX
	 SF7i5L6xVN1FnzyAt5SqyR1FJdMjRTwj6ERxYvw9fujLG0LqfF7uFftDdWOWebCvan6qf
	 myhxi6EBxMW43jabecbTKQCZOaeyMVlnu4IsNE/Uy22wGGjup24Y51JAjIfrAyT57+W5p
	 L9QEmaccGycGOcqj5iZTqXaQXWSuzoFU6pQpMgxlGhJ433aiauSKtnw+ncVTEmSYzT+Af
	 dz483Iz+IWNJkGv8gVm8FrUur8UR1egcKVpLD8XsVZjEq/bbEIuJhKPiz4hG2Kzl0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Prgs3wNJNqMxuVC5JKRETepk7togvmCxgv0GFZoFV2o=;
	b=SdJ9JIgwPfZhDJPRvOot18dg/5+9TcN209I/2VHZ5D51SZGdC6G3d9gZQOoRTbIFQq6j
	 0FFe4NXF4f6W9JGhaeS7ZKpnarHMrTd2jmudZeINtDeFTz/1NbcabSfaL63E5p23nToPi
	 RLmDBqgS0RtnZ5UGi/GzHxX6SMo6ALFh/74UnYujk2hVyKMzWAQynkjTfiefQBHYlVbAw
	 l39M9HNUnfEYi0VdJKPxYL1Z7wVgbyUbHpelY1W0N9g/37p0WNki7MeENsRf4S7P3pb15
	 YP5+ONvlU5M2DqesYRK7mCI+H/HcjQ/sCHxMPLLuJ5IEXar0dgmHk7Ar83nVcSfgW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=COhNRgNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EFC606A31D;
	Wed, 16 Dec 2026 17:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=COhNRgNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8331F00936;
	Wed, 16 Dec 2026 17:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443278;
	bh=Prgs3wNJNqMxuVC5JKRETepk7togvmCxgv0GFZoFV2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=COhNRgNzqbshf07Xk170z1gBsyTPpgnEVJsrcdLtrCxHSzkrHTTMlfqWCj9gciHEi
	 Kac2tQASMmF88cNg5LEhMBnWUFmisF5DmnNgfwJyv4UUjtYnangIaG5x9oEMCIUsQn
	 KWeZV3lSnj/6nlwCdJSKituRhlOxqp3NhnhIT/hE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 330/631] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Wed, 16 Dec 2026 15:48:26 +0100
Message-ID: <20261216145302.873316045@linuxfoundation.org>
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

commit 76a954d9a215edc64a394bfdf3aa5091f4438c6a upstream.

The XWAY temperature driver is selected by a boolean option under HWMON.
With HWMON=m the selected built-in object is not included by that
directory descent.

Require HWMON=y for this platform driver. This avoids advertising an
unbuilt sensor; it does not implement a loadable XWAY sensor.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/179634928168.74470.5781132422211450535@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1011,7 +1011,7 @@ config SENSORS_LTC4261
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.


