Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382652;
	b=yGN/ZESnjEdbnqJfaiMdXy5TA01hmBKYoqnQn6dJmPWN5QgipTq81HCMDZFIwikMkZzk
	 JAyh6672tRIBzwBfCx7p0rpa4uYzA/4J2dszfUEnRdVvptMuRNFx/X+3fQHd97tZuoVRA
	 R5D1260CKgJIKTW0LgJP0jEVehBtbS+ZDLaVzvAMvllMAIehDRmmA5zVE/xBHkjxY1tSf
	 Bj2TbcDTFe1cLt0N26zSGCDtrZ2WSxsTyhb4nd7FRkwsvQqEGctRZVHSkjyTr7d7y9D3P
	 frHvMff7gGjAQmdstxTrSk6ajxBcxS1xV5kebfEtM+z+KhxRBoubskxuWbpZF60Atdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Bhou/jBu8eL/Dx5QrYkfB5o4t7VoVrTu2V6gRZzGQI=;
	b=niVQLC/UES5Rj1SMgPg5afsQuKGpFL4B4lusJK5IspvqoZi9MGrVULzH/kRVZeDRaPoH
	 uU3v3rvoI3ldOUFkp3DlT+G27sEqT4r9iDhhQthQU7Gz22Ddfdi7NiMoyDAdeeVFKiK5K
	 rmMqA7jkWqJbZ+DRH42UtBdwC4YXv+WpB1EWIoziMeyijBAv8qDgRlFBksMTU4XPSPH+O
	 PHkBnv3Nxei/5LqkjwTcYG9l+0/6o4v2M/I7lP4GUbzrGmrhKY972e/PfYCQ6HEaSiZXw
	 S0ZdzI9OH5y50Fp60aaKtAgRl2/bWEoJQWqc+ZT4NQqVgLqLgPfuViS9r27jXMuihxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CMyo+/Eg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE8A606A334;
	Fri,  4 Dec 2026 11:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CMyo+/Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D8B1F000C2;
	Fri,  4 Dec 2026 11:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382652;
	bh=0Bhou/jBu8eL/Dx5QrYkfB5o4t7VoVrTu2V6gRZzGQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CMyo+/Eg30jcKVDAG3cMt0zlNc29B2grAFq6OE9ykW3P9fnvs8p30tS/VCmKjLWyI
	 Pdes8UkUZ7/bd+KLh05uuIFTnaazr/ZZfP/0WvldyAzWCdchD7xkowBeDe7fP3EQSw
	 Z0NfVjZLc9EKCWbQ/9/FLyApX+WB8oEfuz0RjeEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 539/703] watchdog: stm32_iwdg: set driver data before requesting interrupt
Date: Fri,  4 Dec 2026 19:07:18 +0900
Message-ID: <20261204100642.125525054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Antonio Borneo <antonio.borneo@foss.st.com>

commit 25c38ab9e6b69cfdc13aeff19470f7d0893b1702 upstream.

The interrupt handler accesses the driver data, which is currently
set after devm_request_irq() returns.

If the watchdog was started by the bootloader and a pretimeout
interrupt is pending, the handler can run before the driver data
is set, resulting in a NULL pointer dereference.

Move the IRQ request after setting the driver data to ensure it
is available when the interrupt handler runs.

Fixes: 3ab1663af6c1 ("watchdog: stm32_iwdg: Add pretimeout support")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261106163429.618392-1-antonio.borneo%40foss.st.com?part=3
Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
Link: https://patch.msgid.link/20261116132416.1184447-2-antonio.borneo@foss.st.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/stm32_iwdg.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/watchdog/stm32_iwdg.c
+++ b/drivers/watchdog/stm32_iwdg.c
@@ -356,15 +356,15 @@ static int stm32_iwdg_probe(struct platf
 	wdd->max_hw_heartbeat_ms = ((RLR_MAX + 1) * wdt->data->max_prescaler *
 				    1000) / wdt->rate;
 
+	watchdog_set_drvdata(wdd, wdt);
+	watchdog_set_nowayout(wdd, WATCHDOG_NOWAYOUT);
+	watchdog_init_timeout(wdd, 0, dev);
+
 	/* Initialize IRQ, this might override wdd->info, hence it is here. */
 	ret = stm32_iwdg_irq_init(pdev, wdt);
 	if (ret)
 		return ret;
 
-	watchdog_set_drvdata(wdd, wdt);
-	watchdog_set_nowayout(wdd, WATCHDOG_NOWAYOUT);
-	watchdog_init_timeout(wdd, 0, dev);
-
 	/*
 	 * In case of CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED is set
 	 * (Means U-Boot/bootloaders leaves the watchdog running)


