Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441480;
	b=1T4I7UvVxmUk8bCK4pzAAhUcfzf1fMMNMIglnfcCZPvr7YciixqYizaISQUPYk0FSV4T
	 EKxkOkhAczYvM0AknG/QSEA7hWV0gxDYG4y/NKmjDm6mYAqsv5rBh7UpFdGCOufEgbjSh
	 SRg6V0aKe2njP4MBp5u5Ro5I1SCs5ljBG/4FvZOe57W0ieSW1MfOIw8gHOh4CPxxlCJx2
	 ab/yxJ6ovqlPEX/4PhUZZFY9smOLWel+nJCnQBjL8e6JUvwRL7NXCkY0yKKyD5n7kPklK
	 GaXfSpH3e6X17RU1j6SqML7h49uFF8yTCX8eg3HH9PPY+EQ4x6J8rL1otiBvrfzd09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TO90RHxsYNjCPbolAjhog34k6Ax/82BkApJia3NJawU=;
	b=h8FtnELKw2/JRn+zn8/PbcqCKjTksJRkcb1k0klXy6BbZW17Kr+hZ+kaU0z9wcjCFPwY
	 mpcJtvTDZgHdkMJX/rZhTbTSWNzqpG59hH/kdVfd6iphv9h28WQ/tN1lyvj1EUO4QtgaF
	 8AHh2ovyH1T5U0ykXCBw03kRRTlWSPFwXRdfkvJh6UUdz9qRtJhf2zlyLmVt+nl69wWbL
	 xI5csja4vEDNqNFJ/Lz+KWQiLfuxjCUb70fXaVW4QbBH2RitxuyFGQIig+TKftGpNJsg4
	 t2/wezBPmEzRPpykVdFLVXfGqic6JiyAhDlvs6Q5k+gXWN+2ILkKB+EA4+w1fZHFEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNCtCami;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22110606A31D;
	Wed, 16 Dec 2026 17:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNCtCami
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785DF1F00936;
	Wed, 16 Dec 2026 17:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441480;
	bh=TO90RHxsYNjCPbolAjhog34k6Ax/82BkApJia3NJawU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QNCtCamiEhKK6/CVXKn/iApW5ZmZ1BEP49TTm5+70y3qAVfMEMwKfbbBKwN7unzr2
	 aoxsNQaJh86b6BqGclLcuDTUHN0Ldj9tqqHuY4AMW75bp5uzakAusGxGfHP6zaFN8+
	 phfO6u+bOsLDXJKZF12FkSlSw0SvEX3xL2wiic1w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 440/747] gpio: virtuser: report the right dev_name before the device is live
Date: Wed, 16 Dec 2026 15:48:30 +0100
Message-ID: <20261216145317.980204927@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

commit fdbaf1a87ee0e66dc226f8349270ff9281a4349e upstream.

Until the consumer is enabled, dev_name_show() prints the name the
platform device is going to get, but it uses the gpio-sim prefix:
"gpio-sim.N". The device is registered as "gpio-virtuser.N", which is
also what the lookup table built for it uses, and that is what
dev_name shows once the consumer is live.

The wrong name can also belong to a real device: with one gpio-sim
chip and one consumer, dev_name of the disabled consumer reads
"gpio-sim.0", the name of the simulated chip.

Print "gpio-virtuser.N" instead.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Link: https://patch.msgid.link/20261201142649.900883-1-rongh7426@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-virtuser.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1446,7 +1446,7 @@ gpio_virtuser_device_config_dev_name_sho
 	if (pdev)
 		return sprintf(page, "%s\n", dev_name(&pdev->dev));
 
-	return sprintf(page, "gpio-sim.%d\n", dev->id);
+	return sprintf(page, "gpio-virtuser.%d\n", dev->id);
 }
 
 CONFIGFS_ATTR_RO(gpio_virtuser_device_config_, dev_name);


