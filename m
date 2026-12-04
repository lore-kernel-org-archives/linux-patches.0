Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381045;
	b=NoH/1NYxkqwgpUaVH7DPyBhGw+WHmEf23ZuBdIcOOxvwrLmVUoJeEGEVduPHTSGhEUzU
	 ljn/NnHeN9/GrN3BmkcQa7dtGbyzlLgEZ+0wqL4hacYOkE4tVw/KzovAwI7bK7udeT2s2
	 QRtkqho6qSEaWQNaJtpcjkagHaIa/LXf80/7jkqXUqoyfTMrgEPOea1VvX/pf2Ur51kF8
	 tyc+Zq6SIHvJIeZbNClDe+fsj5zSLGtOAsQyWQcamWDiBnQQ+hCU5a9zuGrX6mbxuvumu
	 fGxM6qG5evFH7WzJquF/xUrbM+mmNLWY9wsYuijPltQsTPfPX7VvtFDCauPFYTGfElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4rrGZYsJbm2wjPGXKi6MlVY5Zm3ujqtAp5ZXznizAu8=;
	b=temVxsGiybKRQEf/9wOnKyzq70AAMn4dLRTXRVNmRXhXx/ICXWIo+/myrYvHkLbAhxtD
	 mMflhbdYqAqtFV9ALrmOt39GIF66QFHNRtgkENI+iFz00U2uD53SrW15tTnqeuRZrfuwp
	 X1/oB8ojn5H7xuE6KKPNCW3NzbV/EZsvgAXtWUXS10uGV4B/G0Zd8WhjL1B0z4AiayVyx
	 Zw8TXEXhYBi4lkQ+ZYZW8LyCZzc58f8D9HTMSVsZ7ZIpdWrWHtiqOt6HXjLk3wbEwo/qQ
	 4F4mVCEqAbWHsLlbA/wIKeINYnpnxGstIsRK5WEVBkKETA0e4XsFIFLIHQzqvxok97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfekZYVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11091606A322;
	Fri,  4 Dec 2026 10:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfekZYVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEC61F00897;
	Fri,  4 Dec 2026 10:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381044;
	bh=4rrGZYsJbm2wjPGXKi6MlVY5Zm3ujqtAp5ZXznizAu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TfekZYVTVY7AO4BLGd6XdkwUjmZN9XRvcWOT5n4c5bITAM6mdxElQYwRaEJBrtP8p
	 hOfCUv8PzTb4ICw8chQ2fhk8ueC+xV4TDUnwjnXr/DOnfL42K2b1suz/9UU24cInzj
	 tlD480Hc7RBsVKOtoZCtLDam0rnP+SsOPoK+ikiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 483/742] gpio: shared: use atomic set_bit() for descriptor flags
Date: Fri,  4 Dec 2026 19:05:47 +0900
Message-ID: <20261204100647.973049435@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 7d1d799d6251bc8cd1d5cfc881b0c09060b6b90d upstream.

Use the atomic set_bit() instead of __set_bit() on desc->flags so that
every modification of the field uses atomic bitops. No functional change
as these run before any line of the chip can be requested.

Cc: stable@vger.kernel.org
Fixes: eb374f764a70 ("gpio: provide gpiod_is_shared()")
Fixes: a060b8c511ab ("gpiolib: implement low-level, shared GPIO support")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-2-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-shared.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -532,8 +532,7 @@ int gpiochip_setup_shared(struct gpio_ch
 				 * This is a shared GPIO proxy. Mark its
 				 * descriptor as such and return here.
 				 */
-				__set_bit(GPIOD_FLAG_SHARED_PROXY,
-					  &gdev->descs[0].flags);
+				set_bit(GPIOD_FLAG_SHARED_PROXY, &gdev->descs[0].flags);
 				return 0;
 			}
 		}
@@ -573,7 +572,7 @@ int gpiochip_setup_shared(struct gpio_ch
 
 			desc = &gdev->descs[entry->offset];
 
-			__set_bit(GPIOD_FLAG_SHARED, &desc->flags);
+			set_bit(GPIOD_FLAG_SHARED, &desc->flags);
 			/*
 			 * Shared GPIOs are not requested via the normal path. Make
 			 * them inaccessible to anyone even before we register the


