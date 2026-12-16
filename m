Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444975;
	b=IimoE76ywfxrPKjfBcCK9rCIEggNDEt9jDh5J4YrcZxrQQxK8tcExQRNkdGkypkAxtFB
	 Qlaj0dGp6eYh1OVuMtKQqUeUrEkpuPp7BxjCuIZ2oHty8Xr5JgSB2H/Tf0Mj5UcFANWqp
	 tnHYufKlSJhLGtsgRCR2b7yLysK2VtDkVrCpuruvvMyT+e+RuAISfJo9iSihCKt64Qn9c
	 er6ESK29VGlexdmVGeWRdPM4b7iRvXxuEPyU0Wxg8CRqlYc2mubR0fJpQ7c8lYN+aUXkn
	 RhFHGAeHUSSO4936ZIDlHBMqkFYs39SbqZ+rU450XVqZg8f2ux0DCVPwaTni+++TJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6LGmbZGZvkASurqNTTkXd2xBkZ1PIJdSuT9jMl2RoGc=;
	b=LitDZcxebHK2ukZa1+GyEkHl5++112YeuG+Qn6uVkCOtXMhCVlG8xjgiyEoL9ZkR1x9t
	 GK4T5EKX2OuYNOCPAV79KzqwwCQ5ixio9bh0pV5/gXQCSx8bsW3wIKQRsVKaGn/3M4CuH
	 +6iKLuZTm8Jzg1rK7dR/kklYxO8C8L80cSAHNzlzq0bZA+3GOJvboDhd9uHYEqEq+45AB
	 7pmOG9hZpFw+equj2eZj/JqrUEnyV7sIGU7Q6nyBUB7UOsGoeFVbD4PG3wB/lkPL9F2JT
	 lsbIuTJo0yA/b1vM/NJPPLefH1FecD/tEBRGaW9THNNC+flQT0uydEuPAPgR3nVxJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zo5TFjAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1AB606A327;
	Wed, 16 Dec 2026 18:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zo5TFjAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB311F00936;
	Wed, 16 Dec 2026 18:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444975;
	bh=6LGmbZGZvkASurqNTTkXd2xBkZ1PIJdSuT9jMl2RoGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zo5TFjAMJfDD0LD65KykpnjMSYGik7kpcWM0ay4j+/qErse9l9kzukBLbplhW6skg
	 4IZka5bUAiVHsrfWuQSRbLY1Kh0QSFjE0ZAAJBkK1SxPmLATyyprlnnNqrb+pbeXBF
	 B9YahmycsUem2othCNMFJpIEeNaVxotaLwGvw0lA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 295/540] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Wed, 16 Dec 2026 15:49:12 +0100
Message-ID: <20261216145254.352095752@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -983,7 +983,7 @@ config SENSORS_LTC4261
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.


