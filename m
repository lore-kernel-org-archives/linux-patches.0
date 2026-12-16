Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434719;
	b=BmgCFbjLk3ISQs63iAaCuaKG81no2+P+/5DBUU62LNLE3ehL/Vp7klWfZOZ+5ykPGTfX
	 1qvL3Se1J0EPpv6NVQD6z6jb74tLGxLaNoVIW2an+5Yk3tnojsuky+HYZ5nEervGjANyx
	 /fwYFrfPhHxozxdV0kafvIbjLDfEkHZwNUAXBEyPAs+8tz18UenfEGQwwqSp22cvxjJ9e
	 4i1XKPrqBWsx5GYY+D6VDcoabjHUSRxytajX8091+Fpsj8qyBa5nqkuY/K/UrKbWFz6yf
	 JXl14dWmBsjgO5ebHUYnYbZ7HCiNFELuvZHoM6efYPCzwDXnzYWqPBF4QAd//mmj+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JPXacSicjIrz45kayH9Ps2mEPFeu2lgudz9hMx768U=;
	b=1pFu8oHpfDJYatt+a6Ce/RkQKhrrNva3j8K6mkp+TO8M0XUY5da9usjM6jUlmZF8MJoh
	 p1uHECpS+KHLSD31V4RC6aHrlDc2UyqlbRCu4O6PIeVYSB1IwAnBjALB/QBS988sQ8QLm
	 YI957EtjYgNnpHCY2Fd7pZ8dmTvKPw1ISG9BarItDk7WyqYbRa78xZAlkvRr4f4lZMeWb
	 dYC/kXBsk9RAhtYgNkd5E0nzoOEu4lzBkXenfWLsLGLypmQEqpIvK9funHMNhSxHIyk+N
	 KzUBlKHpDMopXBtLenmsMkZPx6iZpxjKpLLbVrC/Z/k7ybYnYFYVSfupITPgwo0SrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGm0VUn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFDC606A320;
	Wed, 16 Dec 2026 15:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yGm0VUn2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E961F00936;
	Wed, 16 Dec 2026 15:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434718;
	bh=7JPXacSicjIrz45kayH9Ps2mEPFeu2lgudz9hMx768U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yGm0VUn2bRyXCflSD9E1Hgj1gAhTKzLxALKFnPbk3h7SdP1UOwZSscsqqukarkux3
	 AhQomY/kGe8ytPR89pOk39CInJNK6w3C3FG9eX18Go10GExggdYoEFx8HM+7fq9TSD
	 Cg6yCoO61pALKq8pxMh+/+zDtxDotwz/CrzDtAMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Wetterwald <martin@wetterwald.eu>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gaston Gonzalez <gascoar@gmail.com>
Subject: [PATCH 7.3 0443/1124] platform/raspberrypi: vchiq: register bus at subsys_initcall
Date: Wed, 16 Dec 2026 15:43:04 +0100
Message-ID: <20261216145353.537172599@linuxfoundation.org>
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

From: Martin Wetterwald <martin@wetterwald.eu>

commit 109d5fda6c07649d4bb9270fd99f5c75e3e49fde upstream.

Since 6.19-rc1, with CONFIG_BCM2835_VCHIQ=y and CONFIG_SND_BCM2835=y
(both builtin), the sound cards bcm2835_headphones and bcm2835_hdmi are
not detected anymore (vc4-hdmi is not affected).

dmesg shows:

  Driver 'bcm2835-audio' was unable to register with bus_type
  'vchiq-bus' because the bus was not initialized.

Since the VCHIQ interface was moved out of staging, its bus is no longer
guaranteed to be registered before its client drivers. bcm2835-audio,
still in drivers/staging, registers at device_initcall level and now
runs first.

Register the bus and the platform driver at subsys_initcall so the bus
exists before any client driver, independently of link order. The
platform driver probe already returns -EPROBE_DEFER while the firmware
is not ready, so probing earlier is safe. When built as modules, this is
equivalent to module_init() and nothing changes.

Tested on Raspberry Pi 1B rev2, 1B+, 2B, 3B and 4B with VCHIQ and
bcm2835-audio both builtin and both as modules.

Cc: stable@vger.kernel.org
Fixes: aa125180c673 ("platform/raspberrypi: Destage VCHIQ interface")
Reported-by: Martin Wetterwald <martin@wetterwald.eu>
Closes: https://lore.kernel.org/r/CAFERDQ0FpdVvA5VJxOyRAE_pgxnPVmFx1tkZio5R272j6Bs4tg@mail.gmail.com/
Reviewed-by: Jai Luthra <jai.luthra@ideasonboard.com>
Tested-by: Gaston Gonzalez <gascoar@gmail.com> # Raspberry Pi Zero
Signed-off-by: Martin Wetterwald <martin@wetterwald.eu>
Link: https://lore.kernel.org/r/20261022082927.59030-1-martin@wetterwald.eu
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_arm.c
@@ -1462,7 +1462,7 @@ static int __init vchiq_driver_init(void
 
 	return ret;
 }
-module_init(vchiq_driver_init);
+subsys_initcall(vchiq_driver_init);
 
 static void __exit vchiq_driver_exit(void)
 {


