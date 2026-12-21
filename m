Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869435;
	b=XYWz3kmuks07pNFamfVrpa16F3qTE/kpNDjsvOEebRJPaARyTMcRqdPk3SPp6gZ7pRJr
	 PywkA/KXgUpyGuzKVY5SATiVld12GVrjGjXPMi11C7WLz/TcEjduBDr7OtkhBaKg0ua1s
	 P8Zxp3j5EPXuitKvpFGmio1ktbAWzoDbvKZUZFVYggCABKwL0fJ9h0khoRoJ9DFN/iERS
	 8a89h/YcBiAlxFX4oVV84/vriMP8piAqBn24dpEA4tEgNBgYHM9kYmKepBobd0zc+jaPx
	 RGpMaMIL+CQlsUqzPIP3tyoKttDrjezDya9HZj38PIUiEWspWdYCcujbDxEmOPWh0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vWCpLEPu5ryDHk8wvgP84BaSgPN/DELMZG9G3JDpsxk=;
	b=WtNszUFaob1+2RjDyQNMV4YgPb99tfPORiimXOYy55d2cllFXQbxooS/vdMUFmSx0xCI
	 JyYslpl+qBlRuTJaq4mUgYGXWZOWxtwO8MHDavpXaI9h12QBPtQbr7YaapNbpjF4bvVXV
	 L5i6HvU1TYkV1KzB42gy9vVZooeL7Y+KInB7jdIThsdbIwbnvdj0LORvnstIcttlWGOkh
	 rNJta8VF62EFdkQxf6XVfc0kb39r8obhDa3Yb7kvgpK+n4f6jhl2maXue5qj+7hqP0lfv
	 Rh/rzIDi5nYLh4OT65q+dSFZ0RmYr3me0CE6vQz60f6ipnAkcL11AtolbbPJePaOrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01r9nWJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870C6606A682;
	Mon, 21 Dec 2026 16:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01r9nWJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AD71F000D9;
	Mon, 21 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869435;
	bh=vWCpLEPu5ryDHk8wvgP84BaSgPN/DELMZG9G3JDpsxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=01r9nWJCqU80xoVM17FkpcJjqNYv4Zsab0Xu8ZO+u/avPNbn0w5WCbNGem+XKz45D
	 0x+MDGR3KS44DnJrb/rDlUyoe4J3zp7Mo/z5vQXlKy22mId+0y7Dt7nYyUrytqlW8o
	 K7L9cMffoVpfwKO6yKyMVOwdZNVwJyAFBvlAQeGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 028/336] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Mon, 21 Dec 2026 16:49:29 +0100
Message-ID: <20261221155103.975146382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

commit 05a86b7a2153f94da495e48f5c57fa67c8a0039a upstream.

davinci_gpio_probe() validates nirq against MAX_INT_PER_BANK (32) but
never bounds ngpio against MAX_REGS_BANKS (5, supporting at most 160
GPIOs).  A larger ti,ngpio value causes out-of-bounds reads past
offset_array[] and out-of-bounds writes past chips->regs[] and
chips->context[].

Reject ngpio values greater than MAX_REGS_BANKS * 32 with -EINVAL and
size offset_array with MAX_REGS_BANKS.

Fixes: 8f7cf8c65746 ("gpio: davinci: Remove gpio2regs function")
Closes: https://sashiko.dev/#/bug/linux-59cf1b6f-2241-467c-a82a-93a3d1bf5d16
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-2-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-davinci.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -42,7 +42,9 @@ typedef struct irq_chip *(*gpio_get_irq_
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -162,6 +164,8 @@ static int davinci_gpio_probe(struct pla
 		return dev_err_probe(dev, ret, "Failed to get the number of GPIOs\n");
 	if (ngpio == 0)
 		return dev_err_probe(dev, -EINVAL, "How many GPIOs?\n");
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of


