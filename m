Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435123;
	b=hMtwXt7mDoNs+OXTJj4Fo+z8e9jAuG76BkkmYnz3Z+4f0XgzoqXVWgBoQJJ6GUC8a5ti
	 ALiDl/FG8xjAcPenrOKlLEG85VlzNBMiqOLaVo9BOA4/A7VMDCioJoKgUWGBGCtEF9u4U
	 CLFE+oZgWLgmLM1jj9dOxR7ZVPC1biFVmJfbGjnqS7EKSgT4GXfTFSOcBT5dwBpMVE/db
	 7A+6TIm+iRz6FGZi7htRFQEQGtHXnn7AyReRrz4uab0+bE2Cv5TRLpoR3F95ai0WpRkmw
	 Y+ZLMSH7yl4H+wa2nVLmql2jHS1PjKOYYASlFRzHnVBkPMIrfYGvVIWpHkhak8jwWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrwBdCoeBCx8rc+amw2QoA7TEdQmimP4El4ttVq6u2I=;
	b=Vhqmt7AIIIYe1Edhm26Lhg166sJYIHntewqoRNwVC1ZFoirrIrQRvWxexi6nMXrmMvLO
	 5EvN5zjVj0akMstvAYKV0JV1WHzzD13xO3AkqZmO5mGEzC4rQ59v9X3i/RRx639lGMu44
	 5QBSe9F04jdVDljChuosASwHF4E9aNzh0nThMW5mHwdNDPA8rDm0D94IY5S7rIApTvGzK
	 10k/Yo85taTMo2k7mnMaPB3Krao5s9tVBj854+6KOQSYsNKlNbnmyffXkR9/sUaViFEpL
	 oymBQMz7XWAFLRCZG2Ep1lHB0s7qM6XI+tUEWG7VkX5xr6Mb4AElDk06foQQ34B1R1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X7C8w9Q4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E13606A31D;
	Wed, 16 Dec 2026 15:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X7C8w9Q4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C6C1F00936;
	Wed, 16 Dec 2026 15:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435123;
	bh=jrwBdCoeBCx8rc+amw2QoA7TEdQmimP4El4ttVq6u2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X7C8w9Q4kZ8SkYhAdGfR0+K5ykK/1SMFsIoAf0ev+mEAl3jf1cC0Jk5Y5zKZ4SyGl
	 zgCUvbEnSjiphOVyCA0VcLMWOhL82/QGpL1jwG26eoMnSuWkeoITanW6FyyBkRGBU/
	 Sk3kHmhU12LPwZ3ciFnGnEOZF9YRXHNn9dSI1tcg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0589/1124] gpio: virtuser: report the right dev_name before the device is live
Date: Wed, 16 Dec 2026 15:45:30 +0100
Message-ID: <20261216145357.348997118@linuxfoundation.org>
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
@@ -1408,7 +1408,7 @@ gpio_virtuser_device_config_dev_name_sho
 	if (pdev)
 		return sprintf(page, "%s\n", dev_name(&pdev->dev));
 
-	return sprintf(page, "gpio-sim.%d\n", dev->id);
+	return sprintf(page, "gpio-virtuser.%d\n", dev->id);
 }
 
 CONFIGFS_ATTR_RO(gpio_virtuser_device_config_, dev_name);


