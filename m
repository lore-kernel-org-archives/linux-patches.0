Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439761;
	b=INS0x1ha81ROdtdQtNKA7PIqG38vJTDqP9zIJfil0omfc+zp0+sdY5D36IQzwURFJVXb
	 F/g+JcTkYFBiLodP0/GCJ5P+uRVWpKm2KX07kwoJ7AfN1qURJ5Sd4MEEDwAWo476ZHQpR
	 cWb7eiEBH5mD6fvbfN9Lheb7frC6NGEFmxeEIzXXEMExc/A/1lOaYleWV9lDAHeu/6N8u
	 RQDfn6KZgNJWhHOmVfQzap/UU8HqlmBF5IXZG2FAl50vOiTGBN0E7TzBVJ9z5sgFF2QiS
	 hnsVgD0R3nPgDAnvDcNWdnxC4fUXWbmQ0ZHFOOjWXULcfi8j4WU+J8hx0nf1Db2quyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14QaxxDsECL0ppLgJj15SV9Qw6uzBMfKPn4yqmP2sHk=;
	b=mKfXTJWur2mc0K2m869njCx412GKeR7E+uduYga+HwVBsKR5jBe9ZQiPfI6c7gjb6aIO
	 /+x8udnD+FYfnzdKdiiIhnKG0BYKynC8+AA7hKVc0GEVm7R53vrrNFlPXXAORo4gpUrne
	 /nZs1MdISKNvN+KE6y8DlvT3Sszy6834tLxu6h+qu4BDTErUdv0lo84enQDoL363QJPsK
	 bPgQPp3Adn9py6zNVZaMfax1I5LWZy22+4uV27kdr3HfIWJhPiV3OrAGtxemV7249zHiE
	 ZZcE0Rqxy4Wl9wT7as+xYD6i9kpA+OEIfOFBRIzY0dBHq/6/2jF/A800/DaKqgXoAYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfwRN4tc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE27606A31D;
	Wed, 16 Dec 2026 16:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfwRN4tc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CC21F01566;
	Wed, 16 Dec 2026 16:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439761;
	bh=14QaxxDsECL0ppLgJj15SV9Qw6uzBMfKPn4yqmP2sHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WfwRN4tct8PQrAJBcpecanAWnkOgm2uDDVsskKYLnYVmaF7JbtXs5TrIoRYMKMS9g
	 DF3IAytH7yddhqJb9mfWozWXikxK1sApNzObzbq0jFpwJ2s4GCG5HQeSYqC1nEZiz0
	 qWadQfVDmiq/HZGUleyABrD8RbhgE6YhNOgSzg00=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 813/986] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Wed, 16 Dec 2026 15:51:12 +0100
Message-ID: <20261216145348.410499059@linuxfoundation.org>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

commit 0161945c64b04b824e84245bae0c1767e3493520 upstream.

imx2_wdt_probe() requests the pretimeout interrupt before
clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
interrupt left pending by the bootloader is delivered as soon as
devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
while the peripheral clock is still gated.  Registering the IRQ before
the devres clock action also makes teardown disable the clock before
freeing the IRQ on probe failure or unbind, leaving the handler able
to run with the clock off.

Move the IRQ request after clk_prepare_enable(), the devres clock
action and watchdog_set_drvdata().

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://patch.msgid.link/20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -304,12 +304,6 @@ static int __init imx2_wdt_probe(struct
 
 	wdev->data = of_device_get_match_data(dev);
 
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	ret = clk_prepare_enable(wdev->clk);
 	if (ret)
 		return ret;
@@ -341,6 +335,13 @@ static int __init imx2_wdt_probe(struct
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
 	watchdog_set_drvdata(wdog, wdev);
+
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);


