Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869181;
	b=aVQzKAIJkuEB935NEubmyRpbM90X8PTy59IgTlfSmze8cFkfIeWe9TbKySJmAV0awci9
	 Vh6XrKokKUmn2b+LPwZlQIT3ezLul8zsNeQEa91y/guGYf/rkPfOLnLDo5tHK3RjsGHkZ
	 BB9QW4NXKwF0AHphU1UnYvbuo/B8Won03FRiqvkfWlTW6ZqVV9Q4jxUsvuTPgJS57MZgz
	 fvrwwDmbIc6NzUks/p4UVkGF2D4yNNzQ4wSQwTR5JxlDDF/RBd7KlLzan62xTwuTmCEMy
	 x9GwIrUs1jmm8w9Ufoavk9sL5sNw43fvvR6XSqz+mFtXuY8OJbEwiXPG9GafSkmsG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVHrlCsTQLge2WNm92UhRw3tMEWR32ahb5OhvOVBJLE=;
	b=Qoc8El1Kz55RUhJkfpQWfy26yHFqUV12Ml73U7iq6EkkBTbvp7WXgis4kDfbVTo71+1y
	 dxflnfpL7LCa8buRTXm01ROzLLhke7bgOlXDl5snoE+5zH1F9XDZQg6mIMHXhvGjSC2Ug
	 J6I/IQ8AiVsraLuCV/+C7PW7wyJnl5hp0AsbQqP66EMnt6Z+tDO8Oe2nNapuvUARpOQmB
	 A0T7ueVyqGt+zUIL35t61nLmogqFZoNDzA/26JQcStnYaRwl4nUXeELmckVdeoe+TwvOn
	 H/dXteUCVerc1ViAytqgcyNLwCKgqBVz3J4acIXe+B45jaQFB10u5RMjvxg6m+A/Tmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVgCeZ8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C180606A333;
	Mon, 21 Dec 2026 16:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVgCeZ8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDE61F000D9;
	Mon, 21 Dec 2026 16:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869181;
	bh=LVHrlCsTQLge2WNm92UhRw3tMEWR32ahb5OhvOVBJLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVgCeZ8z/12IhiHMyVHAqbVAYfKKhgZGKNg4kqA3pFDp7NBqw7IgU3WfrIU2eMooH
	 Ry6ZLmgP8vJv3e546bPh3GLZw9Tr7gD5QIn/iN/P9YGymFjSO/qM6pXp4llkrN6Uaa
	 fNJfpHGwC+ab/1o0bscyKbn7juWIUx3fdS+W0stk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	William Breathitt Gray <wbg@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 294/359] gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction
Date: Mon, 21 Dec 2026 16:53:14 +0100
Message-ID: <20261221155112.872768824@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit aee7ddf6f8e25e94717d50afbfaa8bc19d8f854e ]

Since the conversion to gpio-regmap, getting or setting the direction of
any of the FET output or isolated input lines (0-47) goes through the
control register translation which only supports the TTL/CMOS lines and
returns -ENOTSUPP for all others. This breaks requesting these lines with
an explicit direction.

Declare these lines as having a fixed direction.

Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
Acked-by: William Breathitt Gray <wbg@kernel.org>
Link: https://patch.msgid.link/20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-pcie-idio-24.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-idio-24.c
index cfa580dbef434..0b9d22ae3d526 100644
--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -6,6 +6,8 @@
  * This driver supports the following ACCES devices: PCIe-IDIO-24,
  * PCIe-IDI-24, PCIe-IDO-24, and PCIe-IDIO-12.
  */
+
+#include <linux/bitmap.h>
 #include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -298,6 +300,8 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	const size_t pci_bar_index = 2;
 	const char *const name = pci_name(pdev);
 	struct gpio_regmap_config gpio_config = {};
+	DECLARE_BITMAP(fixed_direction_output, IDIO_24_NGPIO);
+	DECLARE_BITMAP(fixed_direction_mask, IDIO_24_NGPIO);
 	void __iomem *pex8311_regs;
 	void __iomem *idio_24_regs;
 	struct regmap *intcsr_map;
@@ -378,6 +382,12 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	gpio_config.reg_mask_xlate = idio_24_reg_mask_xlate;
 	gpio_config.drvdata = idio24gpio->map;
 
+	/* FET Outputs and Isolated Inputs have a fixed direction */
+	bitmap_from_u64(fixed_direction_mask, GENMASK_U64(47, 0));
+	bitmap_from_u64(fixed_direction_output, GENMASK_U64(23, 0));
+	gpio_config.fixed_direction_mask = fixed_direction_mask;
+	gpio_config.fixed_direction_output = fixed_direction_output;
+
 	return PTR_ERR_OR_ZERO(devm_gpio_regmap_register(dev, &gpio_config));
 }
 
-- 
2.53.0



