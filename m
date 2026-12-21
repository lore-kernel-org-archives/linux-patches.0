Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869548;
	b=WnYvAih95iyqU11R8g7CroPlRLiquD22PNw6w6tVYll2AVwJp+Z5rtbx8pUWssUpCFLK
	 HiGD4Du65fPp+3tQRiXVPQ1uKqS4N+6oivnkINqT4pX8PCaeWx2zuulWfFlXOoxFO2Yc5
	 eMEjrFRgKEuj/CC1e7JrY40uc91HuqUCr5VOaXM3sAm+bmHdKlfrC74XvMM1/NAmrdcd+
	 VHdvhJueoFIs4R0APbdkqzlytVd2i3yzEVp2fyjPkPA8+toxmk+/gbCwgHz2YM9OLzJKa
	 3JS5ZHjQ0ziG0IPR+WifU8FRYyaxRWV9i/sew3+vJt9dpWyXqI6x3AaEK1k6cKtKu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z6Xw9+ufP6ImI7WiuwfTA2MSbGBrvjIm7j/aeA5LYCE=;
	b=UkHhknM7tUTEqoAHxakzPnOcX8h5blohdPidHyJ8HJ2BmEW4BehYbNAJ6+dqrZse7fB8
	 1L1PAa6yGnN73u/Nd2d2uPY2Sfa10r4sg8rSwscyoKfPASRlUrl4+SeJ42erHyZb6y/1g
	 /U1ohQ47kEsIXOPrsx7bn5g+/qvisvor+0tKM+RU6Vkh1B6TH5jaPE+ixZlfQkS025DsK
	 i8RNOv2MXZEHOWwnIBj14zJbMLLND/EYBLw0pFkI/lV7KLLXNssfAiDVLrOesnZP6BJ2H
	 0frTf2juZT50fDy2yJ738yZATeqSEi+ASK8lQBvHzfzntox2EebuUsGovw2fdf7OLsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uGG2jkTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7833C606A333;
	Mon, 21 Dec 2026 16:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uGG2jkTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D998B1F000DA;
	Mon, 21 Dec 2026 16:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869548;
	bh=z6Xw9+ufP6ImI7WiuwfTA2MSbGBrvjIm7j/aeA5LYCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uGG2jkTlD2iW4hSe/2mNVWgwHMvnTrcSJTPKL+3iZ/ThmYAmSSSzkPB6zZ6uvv12k
	 x4V6UEoY4tUJxrWObFLPAC62nal73Z9Q3pGUvclvWNQKE5abJCW6Q7XuiIxKC3ZNkg
	 s4wmJHNB2YrdyMggvt4IBRp+C3NeqeYIuCSWqew0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 034/336] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
Date: Mon, 21 Dec 2026 16:49:35 +0100
Message-ID: <20261221155104.114473438@linuxfoundation.org>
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

commit fac1f0836597cb01e19d061df455af23b647429d upstream.

After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
directly when the parent pinctrl node or device cannot be found,
skipping the fail label that calls gpiochip_remove().

Jump to the fail label on both error paths so the GPIO chip is properly
unregistered on probe failure.

Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c27a1
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-5-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-rockchip.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -613,13 +613,17 @@ static int rockchip_gpiolib_register(str
 		struct device_node *pctlnp = of_get_parent(bank->of_node);
 		struct pinctrl_dev *pctldev = NULL;
 
-		if (!pctlnp)
-			return -ENODATA;
+		if (!pctlnp) {
+			ret = -ENODATA;
+			goto fail;
+		}
 
 		pctldev = of_pinctrl_get(pctlnp);
 		of_node_put(pctlnp);
-		if (!pctldev)
-			return -ENODEV;
+		if (!pctldev) {
+			ret = -ENODEV;
+			goto fail;
+		}
 
 		ret = gpiochip_add_pin_range(gc, dev_name(pctldev->dev), 0,
 					     gc->base, gc->ngpio);


