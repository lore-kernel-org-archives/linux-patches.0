Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436573;
	b=UR5p7dwy+OxmBn6rgPArRLE8giWhXEsAduBtxUUzfsl/Yr0t+cjnD4h/sdntqYLAAU3C
	 PPT5hJ3g9Kxm99/Lk7HfvkX0cp6/OO1VLDBZw2G+r9ZXdjcwRuDarntZF3dD9QgpqSRcg
	 3w9r6gbOuQas4YdPW5Es4hddvikG4P/tiNxIGyyqn2exB87N5miDDRQvW8R9zbZzFL/hm
	 NenwD2ybM47JSnyy/doNmmjCiJRD8TupWNyHd5iXl/IdoNP5zBKoJPXveeExZTIo/yn2f
	 2dSPQiEuVqOAJ95P2hYOWFdEJi5yVWvxqHc/xQg3WfITyLesXlu11zVQN9D6Wd42yHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jO0ODKOH+dibLZqCbgEAMsUFMLRtLk4KVLfk917PYwU=;
	b=dDqh0DrWJwyTUtpGMbyM2EBGOzGzUVbGw4tA2SNkghMjtve3ub3Dmpjsbvk6cIcwsiOh
	 iE4kd7aa9oFiHf/KMr3CV/iERsTAeZXkKBhq+BCpGcwbDBjmMsX+ZX4B/+3fbbar5lr4d
	 R1L6rkwe8a/0yAsxIfajnaskdjjl+34Xqf81G5X9L/1/gWTCSJydlAk/cpDXGsmjhiFZQ
	 pkfwoiN97dMI9AK5ppnT88seH8bi+p+lfJZehYUWtp+9j5JxKZJdPl7cnwD4mVmfYdn52
	 cBTtLaxW+kQGCCV68FtHxnf1ljt2MenFxWvk9AtYAccI2jA48GTgNXn3rqsU1h0huFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pO1JPShb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5682606A33E;
	Wed, 16 Dec 2026 15:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pO1JPShb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4A8D1F01565;
	Wed, 16 Dec 2026 15:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436573;
	bh=jO0ODKOH+dibLZqCbgEAMsUFMLRtLk4KVLfk917PYwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pO1JPShbuy//CtJJpZQqnC70hBJCwlgR4Bzk97cCFQVCG9tA4lSeUnze4J+ZmlzU2
	 GW4TyK4JalLcTghqN9X5fWYssuNM6ZXBHh2qoxsopjWjJ31Z/60LUnTHk/o8SEwYct
	 90PWMiQUaMWZSS/JaozrsOG4qvyYF9FkD0VK6qkU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1067/1124] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Wed, 16 Dec 2026 15:53:28 +0100
Message-ID: <20261216145409.522026838@linuxfoundation.org>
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

From: Paul Cercueil <paul@crapouillou.net>

[ Upstream commit b47faa6004d86ade16b90d24fa1e1f179e6f7230 ]

The BCM4330 Bluetooth chip is capable of doing 4 Mbps over UART. The
Exynos 4210 however, can only do a maximum of 3 Mbps. Add this
information to the Bluetooth nodes using the 'max-speed' property.

This fixes extremely choppy audio when connected to external Bluetooth
speakers.

The BCM4330 is connected using CTS/RTS too, so add the 'uart-has-rtscts'
property. The driver does not seem to check for it but that still should
be there.

Signed-off-by: Paul Cercueil <paul@crapouillou.net>
Link: https://patch.msgid.link/20260918212923.148505-1-paul@crapouillou.net
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Stable-dep-of: 78d082e4eb60 ("ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts          |    4 ++++
 arch/arm/boot/dts/samsung/exynos4210-trats.dts          |    5 +++++
 arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts |    5 +++++
 3 files changed, 14 insertions(+)

--- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
@@ -877,9 +877,13 @@
 	pinctrl-names = "default";
 	pinctrl-0 = <&bt_en>, <&bt_res>, <&uart0_data>, <&uart0_fctl>;
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
 
+		max-speed = <3000000>;
+
 		shutdown-gpios = <&gpl0 4 GPIO_ACTIVE_HIGH>;
 		reset-gpios = <&gpl1 0 GPIO_ACTIVE_LOW>;
 		device-wakeup-gpios = <&gpx3 1 GPIO_ACTIVE_HIGH>;
--- a/arch/arm/boot/dts/samsung/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
@@ -541,8 +541,13 @@
 	pinctrl-0 = <&uart0_data &uart0_fctl>;
 	pinctrl-names = "default";
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
+
+		max-speed = <3000000>;
+
 		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
 		shutdown-gpios = <&gpl1 0 GPIO_ACTIVE_HIGH>;
--- a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
@@ -634,8 +634,13 @@
 	pinctrl-0 = <&uart0_data &uart0_fctl>;
 	pinctrl-names = "default";
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
+
+		max-speed = <3000000>;
+
 		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
 		shutdown-gpios = <&gpe1 4 GPIO_ACTIVE_HIGH>;


