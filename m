Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439540;
	b=XFO94ZqlsPhXWLWUB2H2Cdtsl1G4UE5HMCMrxXQ+/MQm+6fdLv6cwdMcFZbbsV/R4nmY
	 En53znzcnmP3kEZ8CPoJPx+pBMDmHViDUMZqpjn4vP1ZIqRQxcsSyndmJzsyrw2Utu0MC
	 X61gYGh5xeiUx+kOAsRCh92PV/pAILrOTyQYrkj6mdcrNNOZjBHcC7652Zv7nSoAeFdT1
	 9CVOh6Fi7U+4Qey14UJ9bhETsxDPKEYiJ9IMDP9/UxGByq3znGMkFFdjGKEKSgDpSOhXp
	 jhE7BnTqzRvPJ5lgHadXRRTninxezKcyuegCr3F3ChMxv1JORiXntBRwzOMXsGXQG/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3h4vF4BdYDV+JnPmzCt0K2NHtFHJO67jUtZlP7jsTyM=;
	b=JLcVKkF89PhWsZ1u8BT8R9ylmWL0gcM6c9QsPqAYl0ZcWPY01cW4wqf7J3fDLjWZNJWw
	 xTA+O9JcfUUvF0rDcxE9k4749AytkTNvODMVCy6T5dArAMQ++3iNUxMPfz7rbY45VA1Lh
	 ZMBL6DHtBmHlQcQ7RH4Ad37zb0aoBtBxvw4Zx+0acts34Rj3SkFNkFU8HeY/0uovBaPur
	 N1FFeJDG3QdfRlIEIKvKx3ht6Qoj00EQkQb9DUmxcrVMxg707AYWe7AZ0Gm7ID/ZaVk01
	 SeCS/yUi3FCKcUuQWrybUxRYlYoUBVvngfmzDjVKSAmkqmsxR5MWyBOE5AyEdKidXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKCEhKxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B8606A31D;
	Wed, 16 Dec 2026 16:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKCEhKxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B27E1F00936;
	Wed, 16 Dec 2026 16:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439540;
	bh=3h4vF4BdYDV+JnPmzCt0K2NHtFHJO67jUtZlP7jsTyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gKCEhKxbjlTJ6LUIfbIdcttnv7Q7+ZR+HAISP9p9DyGFckfW68tYmmsWVO7kYGT43
	 sqmtSMBodht30isjchedOYfKJ4YmJHTOE9r1Rwk8Xu0yrb9jV4xBysDSAXuZDKIA0O
	 /+CzCjmUejaYIZ+ptFATsQr+HI5AkZFmZeaL8O3E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 734/986] Input: axp20x-pek - skip IRQ handling during sleep without input device
Date: Wed, 16 Dec 2026 15:49:53 +0100
Message-ID: <20261216145346.512027620@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 47d4cbbeb51254e809e0cfd358db2552f89d1d79 upstream.

On Cherry Trail systems where an ACPI GPIO button device already handles
the power button, axp20x_pek_should_register_input() returns false and
axp20x_pek_probe() skips axp20x_pek_probe_input_device().  This leaves
axp20x_pek->input NULL and both irq_dbr and irq_dbf zero-initialised.

axp20x_pek_suspend() and axp20x_pek_resume() nevertheless pass irq_dbf
and irq_dbr unconditionally to disable_irq(), enable_irq(), and their
wakeup counterparts, manipulating IRQ 0 (the legacy x86 system timer)
across suspend and resume.

Skip interrupt management in axp20x_pek_suspend() and
axp20x_pek_resume() when no input device was registered.

Fixes: 8a78050ee257 ("Input: axp20x-pek - revert "always register interrupt handlers" change")
Closes: https://sashiko.dev/#/bug/linux-5ae6851f-784e-481c-900b-2e1686578c89
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-8-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/axp20x-pek.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/input/misc/axp20x-pek.c
+++ b/drivers/input/misc/axp20x-pek.c
@@ -331,6 +331,9 @@ static int axp20x_pek_suspend(struct dev
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	/*
 	 * As nested threaded IRQs are not automatically disabled during
 	 * suspend, we must explicitly disable non-wakeup IRQs.
@@ -350,6 +353,9 @@ static int axp20x_pek_resume(struct devi
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	if (device_may_wakeup(dev)) {
 		disable_irq_wake(axp20x_pek->irq_dbf);
 		disable_irq_wake(axp20x_pek->irq_dbr);


