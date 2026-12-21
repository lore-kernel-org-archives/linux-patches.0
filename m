Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868574;
	b=POt63sHNreHb36koW8ppLCCooa2BUNRMGqoNcG6rdnwyQ1oT5ih7v91+LP+x4P6bJ53V
	 hTggCT2K5bPcRGAFPDpLIjjq/PM0qO06CIYdQYTTl61t1YesiQcdsZ9vHmQImOj7l0sL3
	 BE6JjuYOzdkfk0rzqryMO50HEfcB0xaor5vNvvTn8tZExX/Uqmx90dcQNNuY8mOCdPuqj
	 lurNBCouY7Vakz3GBSFl/WHUV8WLPhyRdzd12dZzfmC+Uek3CsKhoG/+fh6cjSyDkQQtT
	 4cseycJlRy/XQ7GZe3bTSQna+PEjlKkscL2ZTSrvcSH/4iQJfOHamJuRGDC8fOyVEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q5Z1UeuSQydTYcL7kKU1RVMUHmtE9K6TGSX/B8YIJoo=;
	b=QG1l0MHrl2cegBuZ04OA7WXo6EHcdtpL+H9bb92VFLD6XOg7/KUgeue0o+yKWXo1Ks2H
	 8GZJLUjKbWTm1YtFPRo+ZtlgXJGj9Jyyu0cHgAsGeoGodBpPrfLG9deVtVAjfCgUYZCMh
	 2chn9juJlDnU6h/vJommKHaLW6je0MYitTsEjTspZ5h0vI9z1ikAVk8oRLJ1+s6Czxvgk
	 8+Xa+rjiMlWwTZGPHSlA9BoXIJXYSgYCfXJR94epwndlKNs8ES/7CtG113KiTHS/A45Hb
	 CjZpoY6h04ti2i6D80HUxPBlHmMANNpfAazvir95/Zky0yzXwKv3bCoIP/p3RmwiJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uhpc3sTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A92B606A31A;
	Mon, 21 Dec 2026 15:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uhpc3sTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7801F000D9;
	Mon, 21 Dec 2026 15:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868573;
	bh=Q5Z1UeuSQydTYcL7kKU1RVMUHmtE9K6TGSX/B8YIJoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uhpc3sTfQGeTQcrhR0KuO1S6ceMAZU7VYMHDf+2aV2KHerftdYFBHPB8buzldplir
	 qEC4u/aX0NEnz4QxrnFCWfwfPwRJSx71UbUmNK3CL0T37AafDqx+TKYUXRLmAWBo8X
	 HYupmzaf3qQIROV/v4fqkjP5sNauvmzcZgANyq24=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 051/359] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Mon, 21 Dec 2026 16:49:11 +0100
Message-ID: <20261221155107.197548361@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Bart Van Assche <bvanassche@acm.org>

commit d6353831588bdc225e0657a2c7b39e540c36dfa1 upstream.

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/npcm750-pwm-fan.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -932,7 +932,6 @@ static int npcm7xx_pwm_fan_probe(struct
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -987,13 +986,18 @@ static int npcm7xx_pwm_fan_probe(struct
 	npcm7xx_fan_init(data);
 
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret)


