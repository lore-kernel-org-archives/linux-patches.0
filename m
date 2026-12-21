Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870167;
	b=gqdiwAUjcIPgD/Oc8QV0V2pafpUylODppSKc0M1q2yD/qDs2PFvnNygnB4ScjzldI7WH
	 SfCQDruq2GwlJCoTmXmH9METuNKSCR4wXGVE3Xg3ZtfvDHbCxHU+bghHWw2lozUJd+wHF
	 NjZP0iaexAlOgEumpdmXAK3HL+mOuU3YHNwTju0HgO518lXeTjtw7Ef/Vbxc89W3Lgwm/
	 sqd+Itvf4j7UXsWbEBW+veMtyT52YP9rMZn6FjSE9UBjsLjlgSQUOkdL46xBrkiHh7gwO
	 ksVKDhycxy/p0EtEcUiK0vtkd5bWEZ+FQ0z7JfUwuvFBwbnTzhzPUAEzHhav22S9skA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HMGjDbu+dM9JzXpRBnAw5DiPes1LTZNYlWXn8y6jVPw=;
	b=w/wb/bIxmVD9g4XgCFiwYHpf59i7FqCNOsW09OYjAswFo43VIukcH4qaSrNlsRiUbieO
	 /b2OJs+eQjIFAjs5j/FfpN++1OrtcNSe8/wSLbTNoOBqCnUHhwL9dWE3VmMS+oUTj8mfM
	 SfUN3tyfQFyDoYQAHzKSzJsSTk4Ghl3h5PBcx3OsAEUazsFPIhDsY6eFpUtco1NyFYrR7
	 jP5RPV/9VVbXEKuGmJW2fGRicXqNCJcqBEch5VSwmJ9D4Lpb0UC9CZQXRCeNz+IIPNHHQ
	 JSP2+mKdzaDAXW0joZJGGjw55qQmX8uly+JH7x+k+Biq4mwwpdjZBbJEBSE/3jCqYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rplr4uxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A49606A31A;
	Mon, 21 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rplr4uxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268EB1F000D9;
	Mon, 21 Dec 2026 16:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870167;
	bh=HMGjDbu+dM9JzXpRBnAw5DiPes1LTZNYlWXn8y6jVPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rplr4uxFxeRz/b+Ia2r1t4dekm17iSW8hehU5gFXPD5GUWgxroPBbroz95AQbZpPn
	 Qm6G9VRz+fLjKilUMFkfobRw1okthNCN+BXW6ajQrNRGCfA/zDau+Wlq3kkTyVMh89
	 Ubf2Ius8dylH97UDUrFPw4P05v4x6fkajy5DtxXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 329/336] hwmon: (npcm750-pwm-fan) serialize PWM register updates
Date: Mon, 21 Dec 2026 16:54:30 +0100
Message-ID: <20261221155111.038126051@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit e1b3c2630d5b8bc755fe4ba86d20d08c734eb504 upstream.

npcm7xx_pwm_config_set() writes the channel's CMR register and then
does a read-modify-write of the CR register that holds the enable and
invert bits of all four channels of a PWM module. It is called from the
hwmon pwm write path and from npcm7xx_pwm_cz_set_cur_state(), the
set_cur_state callback of the thermal cooling devices the driver
registers for channels with "cooling-levels".

The per-module pwm_lock serializing these updates was dropped on the
assumption that the hwmon core serializes all attribute accesses. That
only covers the hwmon attributes: the cooling devices are registered
directly with the thermal core, which only holds the lock of the
cooling device being updated. So a thermal zone update or a write to a
cooling device's cur_state can run concurrently with a pwm write, or
with the cooling device of another channel of the same module, and one
CR update overwrites the other:

    CPU0 (pwmN write)               CPU1 (cooling dev, same module)
    tmp = ioread32(CR)
                                    tmp = ioread32(CR)
                                    tmp |= ch1 enable
                                    iowrite32(tmp, CR)
    tmp |= ch0 enable
    iowrite32(tmp, CR)              /* ch1 enable bit lost */

leaving a fan stopped or running at a duty cycle that no longer matches
its enable state.

The bug was found by code inspection and has not been reproduced.

Fix by restoring a per-module mutex around the register updates; a
driver lock is used instead of hwmon_lock() because the cooling devices
are registered before the hwmon device exists.

Fixes: abfb05085177 ("hwmon: (corsair-psu) Rely on subsystem locking")
Assisted-by: LLM
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/npcm750-pwm-fan.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -7,6 +7,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
@@ -197,6 +198,8 @@ struct npcm7xx_pwm_fan_data {
 	int pwm_modules;
 	struct clk *pwm_clk;
 	struct clk *fan_clk;
+	/* serializes CMR/CR updates from hwmon and the cooling devices */
+	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	spinlock_t fan_lock[NPCM7XX_FAN_MAX_MODULE];
 	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
@@ -216,6 +219,8 @@ static int npcm7xx_pwm_config_set(struct
 	u32 module = (channel / NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
 	u32 tmp_buf, ctrl_en_bit, env_bit;
 
+	guard(mutex)(&data->pwm_lock[module]);
+
 	/*
 	 * Config PWM Comparator register for setting duty cycle
 	 */
@@ -983,6 +988,12 @@ static int npcm7xx_pwm_fan_probe(struct
 	output_freq = npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
 
+	for (i = 0; i < ARRAY_SIZE(data->pwm_lock); i++) {
+		ret = devm_mutex_init(dev, &data->pwm_lock[i]);
+		if (ret)
+			return ret;
+	}
+
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		const char *name;
 


