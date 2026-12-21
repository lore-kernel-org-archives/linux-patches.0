Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869543;
	b=I2N2UZNsdmKFJk+ExGJ8qCkyf160WpTmBkvJ7FrRmei8/ExqafSkFMvAmkR9MMzBnvT7
	 ecHYb/DGIhBlJ5smZYA3vmOKfewnPmLCE+CfCiHUHcmCH1Fk3NYjYZd5ktiG6ULIXGzT/
	 HmD5DHMAf8zyiB+dl6YarII/ma1G3L8zA9N6vtRdSZc2+LZcsuHzC35gRxBx9TGDCRoik
	 b4uxecVFJV3CxR00TLIXRX2rr1deVmh1fxp858lg/1QQbwLZXlXYjnor83CbmH7nGcNcS
	 gTUHOM7juIG/ceUezyaoaR35XECyP3p49J0M53XL8ARi5/a9Qr6QuTswPTgIHWLCHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+FN33g7BsLZPYthaX8SD8k1EeNuFrN05LsNouwkGV0=;
	b=xx4EE3ONZJvKtC7tKepdroLA/r0zUf805587CN+HOGU/P341P/Egofkix9ecfKgrSOY3
	 1wp2MzAelE90ryh4SHC0OkKcgohIF7cmTR2Z23bdwt4SW4Xedw7sqyHfEfP5mjZ2UQl/2
	 URYYyQR8Jv7s8TURzWy0skZOohS30gEKXWhdBsjjiHtFaWrH/OTN2EB52oOJ/7XIOPuhD
	 LqVOzScOUPzrV7lvjz3/tzhAkLwhVGQiZEI4UQ6jnNDSI3P+3Cu/PRvO5GUOm2f0oFUKh
	 7g/VImkOGtdzgZYwYy9hRNIgn2tVHjox1vRA7Js00uHppVqqlggry7Bmqnp9DgXVYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uEGTrRjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B23A606A336;
	Mon, 21 Dec 2026 16:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uEGTrRjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D091F000DA;
	Mon, 21 Dec 2026 16:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869543;
	bh=B+FN33g7BsLZPYthaX8SD8k1EeNuFrN05LsNouwkGV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uEGTrRjHARXmCax9e/dULVw7GiwXpuJjqWNM0ZafYGBPOu0wmRLgEhdyKWT3fuBIR
	 8w6o3sWQuG4uj3sNU0we/fxfU6jVN2p8gDwQ0H54Y1Ik4pU5PSxvm5T4VWzI9oT+i7
	 3OJN2NyQn/iy23TB4vFehVDgbZdEqJSAhUy3zzZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 032/336] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Mon, 21 Dec 2026 16:49:33 +0100
Message-ID: <20261221155104.067997619@linuxfoundation.org>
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

From: Ziheng Wei <zihengw03@163.com>

commit 567d998a3ecad398fdc3c2d9bdc9d2afdbd01379 upstream.

nmk_gpio_dbg_show_one() duplicates the GPIO line label using
gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
never frees it on any return path. Repeatedly reading the debugfs GPIO
file leaks memory on every requested line.

Use __free(kfree) on label so the duplicated string is released on both
the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
already included and the kfree cleanup handler safely handles
IS_ERR_OR_NULL().

Compile-tested only on x86_64.

Fixes: caf7e135c297 ("pinctrl: nomadik: use gpiochip_dup_line_label()")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261214132554.227855-1-zihengw03@163.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-nomadik.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -418,7 +418,7 @@ void nmk_gpio_dbg_show_one(struct seq_fi
 		[NMK_GPIO_ALT_C + 4]	= "altC4",
 	};
 
-	char *label = gpiochip_dup_line_label(chip, offset);
+	char *label __free(kfree) = gpiochip_dup_line_label(chip, offset);
 	if (IS_ERR(label))
 		return;
 


