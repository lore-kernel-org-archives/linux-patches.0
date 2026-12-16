Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440003;
	b=4C8TnCv5ZYWV3xs+oFuXr4pelfzqBaK2uHKUVZ4Xi4S3ksn3UjiUPWK0vZgVlXH90X66
	 r08E7RRm29LgUZeX7SrN2lMqN0AOZ1In0YK2FBX2k3mbFwIYKCvHlJyypgIuY5mElUCrq
	 MWbCs61kjlW+Hnk2OODxQcGuNCohR4+8DSYiur2zCd6T5EyH0hcPNjMdAFtcxlW28h1qq
	 /J6+4kQ9fBxmRpy5XOhQ+CH0ktE5JXoqZhTNdcCIuB3t7zUUgH9WJJvqWT2IMCkk0M8L3
	 8MXcxvKgCnAz88kOIbCFN5tm0c6g32hnDDV16gK9o/jTNuM2aVCdAxgGJWOx3skUAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ZNQPF8tFqccYHfggOTzCCDKVe0PZTyIZ/nf3t98hjw=;
	b=ldRMCgWOcKh7Nj3IuCHG/3mtMEQGG8OJMhnzqauqDy2Je1MYf6yoWdgVZVDIp24dFA2v
	 1jTowBJEocdcEaus3xOk+aVvWKnT7LfD9kk/TAzxgCqYWw2IbzBgKfYjkT2t6PUdSvDVJ
	 rNYlPQKpUI4eApzik6ER1Ebb2Ej45a3SJPRW9eIaa7z1+uaGG7wMjBKK1+W22fpREysAG
	 qDQktWYSFeh086OTonSMl53bXOBlVO1QgTMO6feKpwxzxN0UZOIQqRT3rYdeWiWYFGp1r
	 SzmCHiW/DTzsXHo4yIjkPJvWTMiXUYwkkH8s0NwdWLbPXm9wYCd6SuYnjkpkL9+R1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fGIk0X7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48910606A31D;
	Wed, 16 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fGIk0X7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3191F00936;
	Wed, 16 Dec 2026 16:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440003;
	bh=5ZNQPF8tFqccYHfggOTzCCDKVe0PZTyIZ/nf3t98hjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGIk0X7ZQHiqqFsaEXgK7JP2aB7xjl9xSmf1dCxoy13jXtEHa3gzSqYKQlMKkXEvf
	 8nfY2TrdZ15RdT7/a2prnx5xgAekJ+xWHeErz9lgQngg7yUoan8zamfHYkN/y2DYMU
	 8cV/OOfdOFRLaAWo8uduvp09tIqIxYxxAGFxPz/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 881/986] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Wed, 16 Dec 2026 15:52:20 +0100
Message-ID: <20261216145350.070751920@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


