Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435138;
	b=ctDjxgVJvLJRyio57kSdBPT/wsK/CRH7c2uM367UzIMD0J8iTMy0P3dCLI2Qnl3MVrtE
	 0K+Sibug2o1MJVMqc8954bk2YtFA5JHQwtS6ODGhXxkQomuk8mnDDo9nWl7nKeDMHKs4P
	 n0FQSjeKuWwORreFmuA7p+GtMZP5CfmnI7WigtiVASOHT/vW8vRMclHitfmTYuO7vSyYE
	 lM/s4Gq5sX5jT5Qpj9wyBXhTQ6QnNsWlQ+QBD3n0nPpndEucv90y9F8/CF8rnb3Ba1+Pt
	 eGI3O1KsmJVDL+avIGpVSmmknlWCOzQx4CAZXOhkQy2VkvHfXpzV1lLWjIaFVDT/O6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XroQZih8ishJ66H3y8c+/piKYBpmq2E0NCxA2Vwj2W0=;
	b=ha8AjLquf6aDu/yrvPxnOc5SpRw/k4EyuKNSkzOayoCRoZ/Nb0ENXC7TqkL1/+ZXaIsa
	 /A1ErFrQSJILMAQpjOxMiOWhcvR1y7LxdprNmIAjLz6ibm0OdOhKDdIqOl1gFFDQlxlfd
	 0LbwKm8Me9VqCSuX0Bd0j1mWsCNpaHQkzHlhHZZs0pE/VJpY2XNeCRx532EIKCWZoI71e
	 ++m5ImgAIo5j6gqijmf8TDuUjqZM8yyJcB68WaMdAugje1PO1A3ZBdlcwbRL3PIJjaXul
	 z0dLyLIn/WvARLUxZQL7rIYDRu+Ml9DDNopCp6dyX/i72aH8Qy3g92UKLJ9YSh4QSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMidx54I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D88606A321;
	Wed, 16 Dec 2026 15:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMidx54I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026231F01565;
	Wed, 16 Dec 2026 15:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435137;
	bh=XroQZih8ishJ66H3y8c+/piKYBpmq2E0NCxA2Vwj2W0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kMidx54IdfoNrbd/8EbogSqBYBBUq9bSenvcotUHVjohXtIt5+tmj6RWAXjKdLa3T
	 KwUTFb2vGMF39/VB098OdgvV/Edot4J78cgGvbcwvOZZxpn1lg6ABYhPrEZ0Vg9UWU
	 rrbC+f9uyubAKwU7GVfWomIW0iGoIosKVAWwDW6g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0593/1124] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Wed, 16 Dec 2026 15:45:34 +0100
Message-ID: <20261216145357.461234504@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -55,7 +55,7 @@ static int cdns_gpio_request(struct gpio
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) & ~BIT(offset),
 		  cgpio->regs + CDNS_GPIO_BYPASS_MODE);
@@ -67,7 +67,7 @@ static void cdns_gpio_free(struct gpio_c
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) |
 		  (BIT(offset) & cgpio->bypass_orig),
@@ -102,7 +102,7 @@ static int cdns_gpio_irq_set_type(struct
 	u32 mask = BIT(d->hwirq);
 	int ret = 0;
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	int_value = ioread32(cgpio->regs + CDNS_GPIO_IRQ_VALUE) & ~mask;
 	int_type = ioread32(cgpio->regs + CDNS_GPIO_IRQ_TYPE) & ~mask;


