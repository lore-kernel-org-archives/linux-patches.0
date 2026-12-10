Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917693;
	b=ff+f93ptPyff5UsUr7WiYdXTqxLbV00jMkrGi/ZEabT58K+bY7BUGsI67+VkQFDbliHK
	 w4c4okrlRZB8voTeCK/cKxaiBP2bBuNQziD8fBkaBv+1JHLOsDesJDZH+db8wPF62lGW9
	 L6RDV7iyXTapL6MfDO2fZ5nRaSB1/KwdDHVxPp5JKMZW4LtDzhuoEzkit0tLADYq8FYjV
	 3kJXPIcUM3oN4JyDj3v8joyOw3IJ/GMLxTambVrnre7roJHu/FUXMPFeLoF4mrZxuM95Q
	 H0elzC/Hq9HGqE93o4K2PY1QnYVbahPzXNU3UU/htIG07Vk5ym0Jyi3k2aRcPDPxang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0F4yEtT5BwpBS6PTt/8PPuy9E8i8tYRy9Z3+vEsmCHQ=;
	b=jOTv//zimNhfRGRaYg5KyKQwUIrly7u1u/9FWszBJxizxj/HOOUtNxImrIEL+n0W5fMo
	 FNNqG3L3FS9jZfNTiBM5iFuWd1Je8/uuPbG2+ktcy9uqT321n8ME8CUIaN8I/EO3nZhwJ
	 n8rjP3wAzqYXQyVCzqGvH32Lqerg9iigvHUOW2fdiU0g7Thlxlw6v7z/RIH9fbF6r9KS3
	 B1yjvhjXKoGvPUCCT8lcR9I7E4oT3wRBJwm503Zk1NkBos+h80b5czspdVnTFN/dU4XMx
	 O0/Hdu7dXcD8ol+XEkCrG97c+nGl6+TUqQ5IFCced+EBIyOYOVzLMw0+vm5bZqGBwXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PxSjKs/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728EC606A31A;
	Thu, 10 Dec 2026 15:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PxSjKs/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCC51F0092B;
	Thu, 10 Dec 2026 15:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917693;
	bh=0F4yEtT5BwpBS6PTt/8PPuy9E8i8tYRy9Z3+vEsmCHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PxSjKs/v+7ZRjEHgUk+CZDRilkkZlPt5TdwluotiJGLEGCTawV5KwSFLUrR56S4fJ
	 XSohrU48HzzzH8+lPUXgHEyaBM2ZN+EKSanw76NcMrqK8kEtG8khEt3rLsaPKZfnyt
	 QqO1wU6o4NxyKMRHGzBfFHlahRACp8uQcPdoEkmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jan=20Sch=C3=A4r?= <jan@jschaer.ch>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 321/443] gpiolib: fix inverted trace values in gpiod_get_array_value()
Date: Thu, 10 Dec 2026 14:38:44 +0100
Message-ID: <20261210134028.640760923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Kept this tree's older FLAG_ACTIVE_LOW name in the context line, so the trace_gpio_value() move is otherwise identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index f413a8a638022..965ae20611fc9 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2772,10 +2772,10 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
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



