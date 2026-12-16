Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436579;
	b=r0YDDV9m/k9gP0Dcw+FjKI0Tae6oapV5dJXT+PSiDOZWD5RxUTY/qjdOqV7TWrGrMemC
	 UZ10ksa1/CijFme9cQ7WauhhpAQLMHk1vSnuXXj8uPJ2JzBv3qGr0t4staHNiOeKExcMB
	 z2uucfkePqX7Z6UXB5tW2a6JN8HYuTVk/B7JsnfTzVoWuoqAwnldumcTYblkI61yifHX8
	 Qwoqcg9Q0lS5iLTrjhVIckdi89QfSWelL/sDr+u9eLaevqUheHktl7SX73FX9OJ9nbicE
	 QapAiBm8uATDwi1trUuORhi851WGZq9RUMNLlJrQVxQaY7U/0Bj8FLJxtC9UOULIbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7A0KWC/RCtgS7udt/JT4/FpHrKtzybbw9HdXfFvA7/k=;
	b=oUPyQvd86OlxhEkn4MjOBWchZVMkSWzy3o41hDXHj/kW75xknedi43ge2gqvj+0qfRv1
	 vEYawf/1Lb6WTdboUB/58Fu2jKYQ1s4hx/lDMB8Ensmzb/6QneW0Fk1cBX+kvMv9aGnVa
	 O7aErcOcVujYbgqJT6orhrRqqNNvEViZoY1H+S5t2/kfraBe7tglcXazX2fSgICBk+YIn
	 lzWIRfySVy+fw16jF1UILU6NNpW+w21600U4++sWb6yf+7YpoxYC9CBTT0yktlnWjrze9
	 JFzPlE55+nQ6hYQz6hYilwAL6pPafn7FmBRSC052YystOrUr3mlFsdZiPHBTLfAzZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=otcPI+gx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C38D606A338;
	Wed, 16 Dec 2026 15:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=otcPI+gx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 651751F00936;
	Wed, 16 Dec 2026 15:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436578;
	bh=7A0KWC/RCtgS7udt/JT4/FpHrKtzybbw9HdXfFvA7/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=otcPI+gxBtfptwyTFFVchGP/Z6HLgT/2M6GgLn5yYJcwT3j6QNhVVGbXQAc7aXn82
	 4UVw3j2kP9f86+CuCX8PFAXBzPFV+jpY+Vu0bHcZoX5AtJAuZQoYbXY9dYiW9bzH68
	 UuWsPxHHkzSv1P0fn01HQKgZ/9aYwPcEOTixZHKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1069/1124] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs
Date: Wed, 16 Dec 2026 15:53:30 +0100
Message-ID: <20261216145409.572771051@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit a6b33da67ef16a4bdf359d4e76870b1ba1a1360a ]

According to the board schematic, BT_REG_ON (BT_EN) line of the BCM4330
WLAN/BT combo chip is connected to GPL0[4], while GPL1[0] is connected
to BT_RST (BT_nRST). The Bluetooth node however used GPL1[0] as
shutdown-gpios and left the real BT_REG_ON line undriven, so it was kept
low by the default SoC pull-down.

This worked only by accident: the internal regulators of the BCM4330 are
enabled when either WL_REG_ON or BT_REG_ON is high, so the Bluetooth core
was powered via WL_REG_ON driven by the SDIO WLAN power sequence, while
toggling GPL1[0] only released it from reset. Once 'cap-power-off-card'
was added to the SDIO node, the MMC core started to power off the WLAN
part (asserting WL_REG_ON low) whenever it was idle, what cut off the
Bluetooth power as well and resulted in HCI command timeouts:

  Bluetooth: hci0: Opcode 0x0c03 failed: -110

Fix this by using GPL0[4] as shutdown-gpios and describing GPL1[0] as
active-low reset-gpios, together with the respective pin configuration.

Fixes: 132e900a47b8 ("ARM: dts: exynos: Enable Bluetooth support for Trats board")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261102125811.3111427-1-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
Depends on <20261215155933.2466-1-sashal@kernel.org>

 arch/arm/boot/dts/samsung/exynos4210-trats.dts |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/arch/arm/boot/dts/samsung/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
@@ -469,6 +469,12 @@
 
 &pinctrl_1 {
 	bt_shutdown: bt-shutdown-pins {
+		samsung,pins = "gpl0-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+	};
+
+	bt_reset: bt-reset-pins {
 		samsung,pins = "gpl1-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
@@ -548,9 +554,10 @@
 
 		max-speed = <3000000>;
 
-		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
+		pinctrl-0 = <&bt_shutdown &bt_reset &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
-		shutdown-gpios = <&gpl1 0 GPIO_ACTIVE_HIGH>;
+		shutdown-gpios = <&gpl0 4 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpl1 0 GPIO_ACTIVE_LOW>;
 		device-wakeup-gpios = <&gpx3 1 GPIO_ACTIVE_HIGH>;
 		host-wakeup-gpios = <&gpx2 6 GPIO_ACTIVE_HIGH>;
 	};


