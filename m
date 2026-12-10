Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912410;
	b=Fix2zYw5GhQLXlBhh1A4vZKD8DXzCJ0UfW3UNS7W+IGLe9vwvjsaK4ADkmRkmqyiTjFb
	 UDFLXsYME6DGi68kVHs30COybcD5BASjkR++G326ocrRcI3yxyW96fP3itNWLpBL0vX0o
	 WtY7DYSEsr+9qjjSaheYh63VXPy9Z+1/56aCdaCfP7AXO7an7UFQRcle3whzESoSNFXn8
	 WcId3rEaKM+xosZbZbuoDogLAEND5vP0jbAmNtThXqFEBLOzfOTCvWbN+EkT1Bkqaj0Sa
	 J8vd4V+TY021kwdkMlqFEVnrAHHM7KOJw4dBOG7NvXggn/753xII/lx2uREVOjQl83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PDsoQzXY6gpO0vOLOpaGQpP23og2y5GM/tsUDXzhA7E=;
	b=PyexOTEn0G4e0uAbkKOThmXypVaLxpovpsTgAqzJMFgEBllGh/pOnFvGLjY+Glu9oQ20
	 Sf6k1dnQHcZgkdygQe2KAkEeXiJM/gbdxBnLiRFO/AmauQB6BP4TrlxzorhKVdU+f+pNt
	 tfEyrys+IZpeYtvhS0Aw9aFea9IydIO6UDBT2yysbsdwMwdJjiGM+0nGwluhNpzLPYXYM
	 +jJGbT5n7d9j7Vb0E0a1n2PUOIGjfNq3nOrXVsuaFOOfNWD8bjxdwFBpRDwh2pq4cwxdB
	 F7W5XDLM72BMem84cjrsDE+yhyMYjNUX9XWRriXjBJolbpxOpQOuz0SLF+4p7l7XDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vqFDbT2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21444606A31A;
	Thu, 10 Dec 2026 14:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vqFDbT2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748631F0092B;
	Thu, 10 Dec 2026 14:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912410;
	bh=PDsoQzXY6gpO0vOLOpaGQpP23og2y5GM/tsUDXzhA7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vqFDbT2ncWfLddQz+TeQ+FKnsnfD6hoF+0xnMi99pEf90TFNXbHirN06KJD0vlP04
	 J+7cp4CRTXfmEm5liC1Lun8lb366G5KH2ulB4qRB/qipbAAwTXQAf4HekUZw3w10KQ
	 ardIglxtU8cFvUT4kS5fIeSAXLFubJcLdQNSWGwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 303/588] gpio: virtuser: refuse the atomic attributes for lines that can sleep
Date: Thu, 10 Dec 2026 14:36:15 +0100
Message-ID: <20261210134039.824496474@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit d6b9cf7be9315cde6470a760d047c3b358625dc1 ]

The *_atomic debugfs attributes run the non-sleeping GPIO calls from a
hard irq_work, but they are created for every line, also for lines on
chips that can sleep. Using them on such a line, for example one of
gpio-sim, makes gpiolib warn and the chip driver sleep in hard
interrupt context. Reading value_atomic of a gpio-sim line gives:

  WARNING: drivers/gpio/gpiolib.c:3689 at gpiod_get_value+0xb4/0x128
  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  [ BUG: Invalid wait context ]
  cat/108 is trying to lock:
   (mutex_){+.+.}-{4:4}, at: gpio_sim_get+0x30/0xb4
   ...
   gpio_sim_get+0x30/0xb4
   gpiochip_get+0x78/0x150
   gpiod_get_raw_value_commit+0x10c/0x2ac
   gpiod_get_value+0x74/0x128
   gpio_virtuser_get_value_atomic+0x34/0x9c
   irq_work_single+0xb0/0x1e0

and value_atomic writes and values_atomic reads and writes hit the
matching warnings in gpiod_set_value() and the array helpers.

Return -EOPNOTSUPP from the atomic variants when a line can sleep,
before queueing the irq_work. Lines on chips that don't sleep behave
as before.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Link: https://patch.msgid.link/20261201144950.901806-1-rongh7426@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-virtuser.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpio/gpio-virtuser.c b/drivers/gpio/gpio-virtuser.c
index 2735a9e711eea..917f57b16f5a4 100644
--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -118,6 +118,22 @@ static void gpio_virtuser_dbgfs_emit_value_array(char *buf,
 	buf[i++] = '\n';
 }
 
+/*
+ * The *_atomic attributes call the GPIO API from hard interrupt context,
+ * which only works for lines whose chip doesn't sleep.
+ */
+static bool gpio_virtuser_descs_cansleep(struct gpio_descs *descs)
+{
+	unsigned int i;
+
+	for (i = 0; i < descs->ndescs; i++) {
+		if (gpiod_cansleep(descs->desc[i]))
+			return true;
+	}
+
+	return false;
+}
+
 static void gpio_virtuser_get_value_array_atomic(struct irq_work *work)
 {
 	struct gpio_virtuser_irq_work_context *ctx =
@@ -139,6 +155,9 @@ static int gpio_virtuser_get_array_value(struct gpio_descs *descs,
 						      descs->desc,
 						      descs->info, values);
 
+	if (gpio_virtuser_descs_cansleep(descs))
+		return -EOPNOTSUPP;
+
 	gpio_virtuser_init_irq_work_context(&ctx);
 	ctx.work = IRQ_WORK_INIT_HARD(gpio_virtuser_get_value_array_atomic);
 	ctx.descs = descs;
@@ -217,6 +236,9 @@ static int gpio_virtuser_set_array_value(struct gpio_descs *descs,
 	if (!atomic)
 		return gpiod_multi_set_value_cansleep(descs, values);
 
+	if (gpio_virtuser_descs_cansleep(descs))
+		return -EOPNOTSUPP;
+
 	gpio_virtuser_init_irq_work_context(&ctx);
 	ctx.work = IRQ_WORK_INIT_HARD(gpio_virtuser_set_value_array_atomic);
 	ctx.descs = descs;
@@ -346,6 +368,8 @@ static ssize_t gpio_virtuser_direction_do_read(struct file *file,
 
 	if (!atomic)
 		dir = gpiod_get_direction(desc);
+	else if (gpiod_cansleep(desc))
+		return -EOPNOTSUPP;
 	else
 		dir = gpio_virtuser_get_direction_atomic(desc);
 	if (dir < 0)
@@ -378,6 +402,9 @@ static int gpio_virtuser_set_direction_atomic(struct gpio_desc *desc,
 {
 	struct gpio_virtuser_irq_work_context ctx;
 
+	if (gpiod_cansleep(desc))
+		return -EOPNOTSUPP;
+
 	gpio_virtuser_init_irq_work_context(&ctx);
 	ctx.work = IRQ_WORK_INIT_HARD(gpio_virtuser_do_set_direction_atomic);
 	ctx.desc = desc;
@@ -524,6 +551,9 @@ static int gpio_virtuser_value_atomic_get(void *data, u64 *val)
 	struct gpio_virtuser_line_data *ld = data;
 	struct gpio_virtuser_irq_work_context ctx;
 
+	if (gpiod_cansleep(ld->ad.desc))
+		return -EOPNOTSUPP;
+
 	gpio_virtuser_init_irq_work_context(&ctx);
 	ctx.work = IRQ_WORK_INIT_HARD(gpio_virtuser_get_value_atomic);
 	ctx.desc = ld->ad.desc;
@@ -555,6 +585,9 @@ static int gpio_virtuser_value_atomic_set(void *data, u64 val)
 	if (val > 1)
 		return -EINVAL;
 
+	if (gpiod_cansleep(ld->ad.desc))
+		return -EOPNOTSUPP;
+
 	gpio_virtuser_init_irq_work_context(&ctx);
 	ctx.work = IRQ_WORK_INIT_HARD(gpio_virtuser_set_value_atomic);
 	ctx.desc = ld->ad.desc;
-- 
2.53.0



