Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869990;
	b=SoOGDO3o4Sv7vD3P2/m/vzTvaSIL4nKq32mBaAHUgT31i+wX3GZTQWC/yYyQNW01IwGB
	 FJT/+4TMxYEaMWIIKKaEgGdvMTDcuVuwtbzetXEHaNB2r7pA+SJwD9BrGV+6zbH3iyonL
	 q/HU34fijuzBfme4T2j3mBFDKGeFDR6EsVklIk0KkeIXnM+fVmEy7kjIAR2GfGh1SuMGZ
	 fby/0k7ls/tIpoXbjVWXo/rKMG9fHkJti8bMZly9aqPRosOZrQqPiZ35oQBf/anNMh/tk
	 n11YLmkL1SKBx8XncSjwS1p1XIpc9znkxBjhykWByyzR6p0BSNLx9jYABVo4ROSSb1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rO140tg/jCyCM2inJa8/zG9HSHJlNNNWIonuE8XN1iM=;
	b=BW5DVXU0piXGxvl0okY2JYLisf3KB2fM5YO7GKu5jl5cMs2KLKkxwKE8+I/k+6whKXMo
	 FZy9rGTlyoGfMioDE2bnXYhGNCc0jS8ru6MwOKQrw21uP/suG+WkJUu4s3jOgeCdpiWaE
	 6pUc6DR+OA2KBjibn4xeZF4qZYmIxgWb1raEaaWOULBU+xiGRgECzlCW9QZBv860T6+tV
	 u6Dh8gmxkGWG+dBcI3xvDHstu5ngIJIrN3FyigP57ixOM593dP1iRPAuJ90/La+GIkvox
	 6vT1hl10kDZ6/Pup/dflbE+DzlJNZOyi3J/tEvrZSRc4W42ezEzD6YDgDuaTijLr1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iscJu1hK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F3E606A31A;
	Mon, 21 Dec 2026 16:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iscJu1hK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965031F000D9;
	Mon, 21 Dec 2026 16:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869990;
	bh=rO140tg/jCyCM2inJa8/zG9HSHJlNNNWIonuE8XN1iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iscJu1hKuUehjFS6/xA7zQAKPVDH246etjkI824Cd0waLSU86/gApMzyeoMCC7EE0
	 Goe2OzjicFy+NRp+XSTD5hhY1CLRM+tPOiKxXf8jdmuty0p9VbVUHJXfvUjhPxZ4On
	 ovGlnqHHfesGagJJ5qI75+YuyPXGi0p2SL3Onxm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	William Breathitt Gray <wbg@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 256/336] gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction
Date: Mon, 21 Dec 2026 16:53:17 +0100
Message-ID: <20261221155109.322514118@linuxfoundation.org>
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
index 5de2fa7e040db..4411a34e40a10 100644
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



