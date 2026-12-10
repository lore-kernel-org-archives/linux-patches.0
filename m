Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916555;
	b=Zyi7E1X6T+TV52f/erdZh4msaKK9Qecew6BXIIsgqiBpisdXSMasOqxMxU83hS/iCD+s
	 XjGSkLeapkqOoAjQNphwZ7nP4naBp7P2IPWpwlzGDsiUUNqRhpa1Ote3PsAwHFE/qdtIB
	 Oq75N0psKITTHXqHAN7lZgpglB9LMBaPpgku4xPZNYMctcCYvBDjrd7yjNdRz5xUy1JGl
	 RNkLH5iiMZDgwqhOxiSXoGC9BJL3LX5EpcFNqp1ZeaT/qutsWWuFKg+008igwoJtBGDhb
	 GEOdk3x1yVXoJ6liUldOAMJhZgaRTJRUIsnSevwAnrqjDbwmbfg9eIrAyL1NfX2gltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvm1NZZHUX9altAzwzUvJA/n7L7Z30f8GHixPKMTI2Q=;
	b=4LF+fN+6NcQ2G1vF5wIYGlo/xp/3C/9vrKAIT7EU7khhsWO+8bzCwdrG1zwaiUMQL14r
	 V5Cu2jh6NkupjaRZbxkJNn7kLxE5WCtRUu0MbJ28RU90LoCYVI7hAmX8VUvDs2HZWCh+S
	 y66653EXR6Mvo9+pc17cUAsxHvjlfgMaaY2zdyGDJXSMoz2yp6xE4hE8WX/W4dfCnP32N
	 CzPdbWQGqYScS2xm3mOZfTsg+pyyB7BHrjoLVxGBst7A4Q3oQAWsz4D2KqPszIEyenIpz
	 9EulAQ6ljVX9bJdau75AoyqBMFQjY9qkqKe3yZmfsX+DpcaImvGwwW2BlNR2op0oklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hKUIY8jX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0150A606A334;
	Thu, 10 Dec 2026 15:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hKUIY8jX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5226F1F00A06;
	Thu, 10 Dec 2026 15:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916554;
	bh=jvm1NZZHUX9altAzwzUvJA/n7L7Z30f8GHixPKMTI2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hKUIY8jXMJj0T864Wpg9RlZ21kYi9UdebeEIY6NCDbLei9tqqISz6OhUVo8Vsfw0T
	 HD4Dhn+pJvtujDwrkICQvZH1j+KhFCAuJsc1i/Eg9yCp1er9Fke2vnxGA0ARddVDkc
	 xXDnP48QFmReRjUmoLJj0w6wSTgZ4WJ30RandPp4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	pragnesh <pg.radadia@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 417/502] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Thu, 10 Dec 2026 14:39:25 +0100
Message-ID: <20261210134034.234886580@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bartosz Golaszewski <brgl@kernel.org>

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d upstream.

Currently the pinctrl GPIO helpers all take a number from the global
GPIO numberspace - of which we're trying to get rid of as argument.

These helpers are almost universally called from GPIOLIB driver
callbacks which take a pointer to the backing gpio_chip and the
controller-relative offset as arguments.

Let's provide improved variants of these functions that match the
GPIOLIB signatures as the first step in removing the older flavor.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: Backport only the <linux/gpio/driver.h> include hunk.
The 6.6.y GPIO direction helpers dereference struct gpio_chip, but its
definition was only included indirectly when CONFIG_GPIOLIB=y. This
fixes the build with CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n; the GPIO
helper rework in the rest of the upstream commit is not backported.]
Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index f8d084f9fbfc0..66dbefcb5dd5f 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -23,6 +23,8 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 
+#include <linux/gpio/driver.h>
+
 #include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/devinfo.h>
 #include <linux/pinctrl/machine.h>
-- 
2.53.0



