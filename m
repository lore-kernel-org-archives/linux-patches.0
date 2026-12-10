Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916428;
	b=dOXmap7wdA9qu1CYwpzL8mAgWoWkhlsmHwe4bZ8m91jiGXzcVvdlE5sTjQhbD6aID3h/
	 j2n4ZTPrbsfvPYC0CM2bc7EEe0l1T+HL2JVlaaHPUDOCCcWZCWyF08shnwlRqtBF6H/qC
	 PKycA0t9P6XJi589KHHJruvwAMGXm+Fs4BwuNS6vo6oif3uCBWuMKfijgv8vsf4zejyPT
	 hnM33H1kFspzrccmMTVYo+v76dw8UoxxdcrzB0DhQhgAn0GkW+K45roLEUSBrah7EA+34
	 g+rN0S88Od/kXmsJtzwA1nxpsrX0v4uEVqmepUoAVVWiLxH+rSyz+Wc35EHjUWHFgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SU7sBKgL0iE5rhJfoRXLUHExm1vkaVwi327psL5uba0=;
	b=m1lpHDejQgFdtIj/ezqfA9A/80kXT+ywQYinLEiNukpJPzqU5nSe8tZuXm83H9yGIP/E
	 BuPJheLdA+be2u93TKMN8NLO3u9FWLr1vewoEFtvQy4h/bltBzkfoW4LEfigbL0YsTavr
	 HOk7LmII4iiqK57PjjcqxD60tAu/XuT6kqXILKO5p3ASwcZh8fRb5pqKUFRRliuc1tSfO
	 JS2Y/9eauFb4lXe9tSOWaotyBIHsqN2kJw9CPRDL8cW5ZqoQdxTtpXhVc6/0woDRTW/k1
	 VVDaPXQeCWF080//dVG0kj2/2ug0WcnNxuEGyn2W8wvhwsJI52myI6+m86Pzujpkiaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pl+Chets;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD0E606A31A;
	Thu, 10 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pl+Chets
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236111F0092B;
	Thu, 10 Dec 2026 15:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916428;
	bh=SU7sBKgL0iE5rhJfoRXLUHExm1vkaVwi327psL5uba0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pl+ChetszAEQdwE7hEgB8b2XKejy4xxoXt3xDLHuBDgcjGfaZGMxVoUKc0fQ8TtlX
	 bP8EjprvAAQHsl1mmvkVPQnxJTFJPX2LIphPH4vxg156jwZhNpi/9/3CT7kVr1noEW
	 TN37pRn+lwU84SQ5U+QrpXBd576vgpAOF4ekwoNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jan=20Sch=C3=A4r?= <jan@jschaer.ch>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 372/502] gpiolib: fix inverted trace values in gpiod_get_array_value()
Date: Thu, 10 Dec 2026 14:38:40 +0100
Message-ID: <20261210134033.023994708@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jan Schär <jan@jschaer.ch>

[ Upstream commit 601acadb79b62ee52edbd29ec69d8f677dc32dcd ]

Almost all trace_gpio_value() calls report the raw value.
gpiod_get_array_value_complex() is the only exception; it reports
the logical value in traces unless the caller requests raw values.
This inconsistency makes GPIO traces confusing.

Move the trace call earlier, where the value is still raw.
Now, all GPIO traces consistently report raw values.

Fixes: eec1d566cdf9 ("gpio: Introduce ->get_multiple callback")
Signed-off-by: Jan Schär <jan@jschaer.ch>
Link: https://patch.msgid.link/20261120130208.89621-1-jan@jschaer.ch
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted the patch context to match the existing gpio_chip_hwgpio() helper and FLAG_ACTIVE_LOW flag. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index d53ebe9b2aed3..6e4a305f25163 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2940,10 +2940,10 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 			int hwgpio = gpio_chip_hwgpio(desc);
 			int value = test_bit(hwgpio, bits);
 
+			trace_gpio_value(desc_to_gpio(desc), 1, value);
 			if (!raw && test_bit(FLAG_ACTIVE_LOW, &desc->flags))
 				value = !value;
 			__assign_bit(j, value_bitmap, value);
-			trace_gpio_value(desc_to_gpio(desc), 1, value);
 			j++;
 
 			if (array_info)
-- 
2.53.0



