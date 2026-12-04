Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379860;
	b=YM5v1kGd/u93yZIuqV5AK6as+o8kdn+E9+Gk6klu/Uai0/fkdAn+jKgCg2rQElsDWN/0
	 wfvhH0Too3Z+HeonI8pky9NG295hz7KzRRWnrZCMJXx8KjGBohPdKjGepcoQIKLqwWGvE
	 ObK1SmxRQM/rE+7ZN+UpKZlz0+CXvz0TeQOh0rDVK7Lx/EEWr2/JY1w0+jkohj5vTQncB
	 GVx0wQrR98q/Mrwylii8HWASHfFrcBvyXlPh3AFkxZiqYiQ0GqZJcGmUbRvEyTQu4MSyB
	 q0G+s+JL8TN680FN+FMJjQGefpULQyjjIHDRyJFK+cvf5abkQGjsbiKLaJ7EC3pomiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/aPmchWv7qGlp+P8EhY/QoHcvVSlpSAS7TPlPv9+Rm0=;
	b=teVkgMayWN2oeUXUw52S2MBiVrWyGQ9lL+iGhTvsQ9/2QcJu4HQTd5eFfiXZsYAOzCRP
	 7hZkQjwBvO3t8nDMlPzZqvuUSlImsOIFXI1kTKgrqM1qcDwAlsT0KGZT19Vj+Av49PnWK
	 7zgmdhtgeWWX9qZUO0ajlpG4Cm3cPMLQ4D2nBnp1FpAnQUCe5L7jNTo7JLJc+AwZ9yJ7t
	 HNIRsOqjgks7daH1WuyXFPBpd0OeLj0v8DDHc3S/EKETOpNndn4CV1mxi4sfIyXJaOQ6J
	 kiowB0E4lbZqU3WsQuGDzVikq4MoT6El/hHvu9QxJJEvGYJWx8pjpeQHHpFIAn2SbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXcJNoCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDEF606A32C;
	Fri,  4 Dec 2026 10:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXcJNoCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C101F00897;
	Fri,  4 Dec 2026 10:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379859;
	bh=/aPmchWv7qGlp+P8EhY/QoHcvVSlpSAS7TPlPv9+Rm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uXcJNoCT6QpEbR1638PuFZYHa6PnkdtupLG/UNKp33SWfktZL9nclv9XimbopaTia
	 87j58mNf5kKuvwPCzS0kOe9WseRPN7JFLZoTS1kCT7G64o/KINjDRrrCzYdSEeZQI9
	 +HdOp/6f1P54Y298tJKcYu6oUS5KNd2DpX4uSra8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 060/703] gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
Date: Fri,  4 Dec 2026 18:59:19 +0900
Message-ID: <20261204100629.277769758@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 42269cdb3d3b46ba6e80f31d0e00d0bdcff1d8d4 ]

mvebu_gpio_write_level_mask() is called with a raw spinlock taken but
the underlying regmap uses a standard spinlock which can sleep on
RT_PREEMPT kernels. Add the .use_raw_spinlock attribute to the
appropriate regmap config.

Cc: stable@vger.kernel.org
Fixes: 2233bf7a92e7 ("gpio: mvebu: switch to regmap for register access")
Fixes: 4d305c227312 ("gpio: mvebu: name regmaps to fix debugfs collisions")
Closes: https://sashiko.dev/#/bug/linux-6bee0c4f-384c-494c-868e-07c420195d13
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261109-gpio-mvebu-sleeping-while-atomic-v2-1-41f070421e70@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index aa2484a8d8af4..7ad2b1fe95d5e 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -603,6 +603,7 @@ static const struct regmap_config mvebu_gpio_regmap_config = {
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config mvebu_gpio_percpu_regmap_config = {
@@ -610,6 +611,7 @@ static const struct regmap_config mvebu_gpio_percpu_regmap_config = {
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config mvebu_pwm_regmap_config = {
-- 
2.53.0



