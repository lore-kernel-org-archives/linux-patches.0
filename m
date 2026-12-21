Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870125;
	b=U97xUSSxwmwQA/+KirE7wHfJvQqzdVq+D5NcD8WYlBpBYwo+PeFYmQF2nYhJT1TvWjol
	 hphzxAwyaoPQBhii6u6LaT1fFBEZhFSP4XiCXE0zFtPhnRKXXJb/MxeExbBOifJ7qqbLr
	 Qzx6mSF0F4VORSJmKyy/cbwcrV3cJo9mclRzO414ksG07BJlNWOjObx4IRuujIXqacqDM
	 OdMLJYwb6hbtpJZsajC0Libu+5CSbtg1L94AVKN3spOdBtIUHvMW1GTlaCc7CILha02ly
	 cyLWXRc2iwo5a31KaQa1eANRshJaW4q2cTr9xFs1MeqDX2fo9ZJsnq0Jvn7EhIo0C8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HPY6bF2JryU1an+/L9z9Mruaivx3VgnSjI9nQAFG+hk=;
	b=Ih1s33VdWJxCpupGJguXO2uzthInW2ruB9pJH4kUnH4TFjOkiHK5UoKA1kQ80E7ycQ5R
	 XaumuGbbPJshpPk/VDfH7dxo4ow+evTEnbyYGYRbYuI1W7YH5ggKEAjj0XBrNVh6oy0uG
	 7ZVlpPqVbwFL54vIrKDv3H5NUdWXvlQU/aSvD61A27TEVoJeKDvgChnCJjQe4MPbA0byj
	 aBXwDGWxTjnK/eD1XxuWhgjfuhUlOfMdT/vJek+BjXAkdINGpjyXM2RwVsmj5AKIOPxKR
	 8sJmevC0ybdrjotP12NpWM7hyvVNrbBTeeYgRm3/enrKuZS0djJkJIGKWYtvUT+OHhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YyZl2yaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD3D606A31A;
	Mon, 21 Dec 2026 16:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YyZl2yaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828F11F000D9;
	Mon, 21 Dec 2026 16:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870125;
	bh=HPY6bF2JryU1an+/L9z9Mruaivx3VgnSjI9nQAFG+hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YyZl2yaQnfojU8Iwv0aZFNO3BSq9kfMKNNqcZ/tWkGKEP3plDlojGLad+OtOzbEMR
	 LToOfuc8ryKi9WU3jGuKrs9Ue8YY2UtzP9At2PGQ/tUI/pbeLNkN+mYQ1Gbv0yvuFI
	 iklCWJvUIR+R+JhMMYyxefXUP1nliHzOGExjXJcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 309/336] hwmon: (corsair-psu) Rely on subsystem locking
Date: Mon, 21 Dec 2026 16:54:10 +0100
Message-ID: <20261221155110.563198060@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit abfb05085177df84125cd93f357e48376a4a68e6 ]

Attribute access is now serialized in the hardware monitoring core,
so locking in the driver code is no longer necessary. Drop it.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: d6353831588b ("hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/npcm750-pwm-fan.c |   11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -4,7 +4,6 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -198,7 +197,6 @@ struct npcm7xx_pwm_fan_data {
 	int pwm_modules;
 	struct clk *pwm_clk;
 	struct clk *fan_clk;
-	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	spinlock_t fan_lock[NPCM7XX_FAN_MAX_MODULE];
 	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
@@ -221,7 +219,6 @@ static int npcm7xx_pwm_config_set(struct
 	/*
 	 * Config PWM Comparator register for setting duty cycle
 	 */
-	mutex_lock(&data->pwm_lock[module]);
 
 	/* write new CMR value  */
 	iowrite32(val, NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pwm_ch));
@@ -245,7 +242,6 @@ static int npcm7xx_pwm_config_set(struct
 		env_bit = NPCM7XX_PWM_CTRL_CH3_INV_BIT;
 		break;
 	default:
-		mutex_unlock(&data->pwm_lock[module]);
 		return -ENODEV;
 	}
 
@@ -260,8 +256,6 @@ static int npcm7xx_pwm_config_set(struct
 	}
 
 	iowrite32(tmp_buf, NPCM7XX_PWM_REG_CR(data->pwm_base, module));
-	mutex_unlock(&data->pwm_lock[module]);
-
 	return 0;
 }
 
@@ -937,8 +931,8 @@ static int npcm7xx_pwm_fan_probe(struct
 	struct resource *res;
 	struct device *hwmon;
 	char name[20];
-	int ret, cnt;
 	u32 output_freq;
+	int ret;
 	u32 i;
 
 	np = dev->of_node;
@@ -990,9 +984,6 @@ static int npcm7xx_pwm_fan_probe(struct
 	output_freq = npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
 
-	for (cnt = 0; cnt < data->pwm_modules; cnt++)
-		mutex_init(&data->pwm_lock[cnt]);
-
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		spin_lock_init(&data->fan_lock[i]);
 


