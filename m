Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438882;
	b=LJP9o47CFZ+o5B3WuXjT93Ylg338NVfbUpMxlLh7Fab85qAhdC2NrBgUUXe0Hmrm6+aP
	 wpdcmn9lmF6gPv0feH+TEGptvcwmsRsBlrh/txHulu+pG6qtBoa3HIdl2rWK7q6cuOoFr
	 qL39yM2zBzW5/cg1lvJ4pt2LQXgpOTSxkSso2TVQzaYYmsxFC7zfwFbgQwZ33owqQJEB1
	 DjCR3GYQ75LGX0HriibdI7Oo1gjbeIFaqrgIw6cl++i404zlF7KDxiEUGl3RtH340OVtl
	 qu0DuC6rtk1VBUwpgFFRrU//DFmihTDvW4KGfmUkLUG7fdFLnSZ40nPDfjZ+7N9Z7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FPxca/56IrMyED37dHi+tuI9LsMkCDGHexgo2GMOcYc=;
	b=1dD/43vBBJcqah/lhGeONfm4suSHoke2Eq5ItRpNq+UZkgZ+XBZQhKCB0Q2UZu5xeQWh
	 /IBqvbetfkeHo80nB4OGa6Hanph2e188mUOZIHLVFO21As7SFMigxXADrdXem6KtOTKz9
	 xLEo6dJ1hVAHTyY6+mohcdNXbo210+d63eGpc8iMhGToMMaUysZwyAKHjuLMZ7q7D8Vqu
	 uN5DS0OHh0LgTTdGeTJGxGqMZK0bgy3JfP+4xbEiW61edhV/YEA5xmhjobcKCW54uR6h5
	 aSajhQKTYpp8jq6qjA8Yjk0OLAsHI3B2NoBQrmUKwxN1VanKGStp5TV/LKKESpBsedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQL0jXiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE5606A31D;
	Wed, 16 Dec 2026 16:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQL0jXiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402F51F01562;
	Wed, 16 Dec 2026 16:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438881;
	bh=FPxca/56IrMyED37dHi+tuI9LsMkCDGHexgo2GMOcYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQL0jXiXqwCdZ7ydb+F1uY5buxkzr7hH1lE7fS9N2kWlnfJfBZR6V5IXjZEdbjQiT
	 ZTMT70Vo0ruBNoWot23TFSBa1yMfCJQ1JRkwTEtpS4/rxaAPyYt2AwpaV8C4xqA4AS
	 KC7kuwTI0nJYaUz+D7p7KKfUI/XUX/Z14b+rSubg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 500/986] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Wed, 16 Dec 2026 15:45:59 +0100
Message-ID: <20261216145341.002901375@linuxfoundation.org>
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

From: Hiroki Nakajima <3na7nanana@gmail.com>

commit e78236a3cada1e34587aa9bc6e31130b91827ef5 upstream.

Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
this over as guard(gpio_generic_lock). The plain guard leaves local
interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
hold the generic GPIO chip lock.

cdns_gpio_irq_set_type() takes the same lock, and the IRQ core calls it
with the interrupt descriptor lock held. The GPIO interrupt flow handler
(handle_level_irq()) takes the descriptor lock in hard interrupt
context. If a GPIO interrupt arrives on a CPU that holds the chip lock
in cdns_gpio_request() or cdns_gpio_free(), while another CPU holds the
descriptor lock of that interrupt in irq_set_irq_type() and waits for
the chip lock, the two CPUs deadlock:

  CPU0                              CPU1
  ----                              ----
  lock(&chip->lock)                 lock(&desc->lock)
  <GPIO interrupt>                  lock(&chip->lock)
    lock(&desc->lock)

Use guard(gpio_generic_lock_irqsave) to restore the original locking.
cdns_gpio_irq_set_type() already runs with interrupts disabled, but it
is converted as well for consistency.

Fixes: 76045e90400b ("gpio: cadence: use lock guards")
Cc: stable@vger.kernel.org
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
Link: https://patch.msgid.link/20261206032608.4004905-1-3na7nanana@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-cadence.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpio-cadence.c
+++ b/drivers/gpio/gpio-cadence.c
@@ -41,7 +41,7 @@ static int cdns_gpio_request(struct gpio
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) & ~BIT(offset),
 		  cgpio->regs + CDNS_GPIO_BYPASS_MODE);
@@ -53,7 +53,7 @@ static void cdns_gpio_free(struct gpio_c
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) |
 		  (BIT(offset) & cgpio->bypass_orig),
@@ -87,7 +87,7 @@ static int cdns_gpio_irq_set_type(struct
 	u32 mask = BIT(d->hwirq);
 	int ret = 0;
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	int_value = ioread32(cgpio->regs + CDNS_GPIO_IRQ_VALUE) & ~mask;
 	int_type = ioread32(cgpio->regs + CDNS_GPIO_IRQ_TYPE) & ~mask;


