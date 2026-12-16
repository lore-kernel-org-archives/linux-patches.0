Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432941;
	b=RnngGLbJWSmIeHbf0w38TTu1JV+6Arso3v7oZFMdMeCW0BEAM83XrsOVAlEh407KRZxt
	 zEoTWF3MzRJxPMV1qCS3DUUJEtMd7hvd1KwmR/bNc2F8IA0Ns0LhKLGQB1COnVsOaoo2e
	 YGVBUqgg+0jH2YWAJO41oZiI0EFJJuSHytI1HK6nkZjsPa+Xqyk5UFIoO0mxcbcbScLS1
	 iyIGUEQ/rs+76JkF6YVfE697lzQITsVkSGvnJ7m4H5e4XG+yti7Wrms4YPlveQBkmDj5J
	 j0Nck0W6/f8/mFtR3Fy+xji8TZan3T7iTbyjmYpVfHY9g6AADQFq8132YoaBnJiK39A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w0cDZbTCVOJQrDoXVhesZR+nklz60NFiqXh9XnGze5A=;
	b=jFcODlxaLmZ63o0I6lVR7B1HFtqR/PgSvx9vBIGbo6fiZySUi7RcJvgU/g24DusHln03
	 RIg3Zq2IoCK6tRcaiSaACt7OOOwycn+EwxGgTZZub06dy8Ftn8GqMPLY4VCvC/p7d1M3x
	 EPQTYWmdysrUGUIwWfIZVlv/fec6m9FnwXcb7VzR617Bo8qUWO08325IuLmV58hn47MaN
	 jb3cFPnZ4ULxCT8otKoMn4RiigWuVKwXEwesv6cuKKj2JBtpDQmcszFqmC6a0UVm1Izwy
	 jCc9nx/YG/keYDIoju6pHhhDFhEgHx3MLzwPWSGEwU7VCjGIzeSClG/8rFw6dncIA0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNxGxcH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F86606A322;
	Wed, 16 Dec 2026 14:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNxGxcH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166E51F00936;
	Wed, 16 Dec 2026 14:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432941;
	bh=w0cDZbTCVOJQrDoXVhesZR+nklz60NFiqXh9XnGze5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vNxGxcH4dYkH8we9TtGF5U62qpImEh3FEzgyKz/gNHf8S5JVty++Gy2b5hYugeGI3
	 sEKuadsA+x5izWNpYpWIqRbVF8eVGvj6HHTIu+OnQl50hxLhw0i1MlVdyFHHM7Rsxf
	 XcRpGvLtyxgwJOE1q6/YhG/nd1SuXCff1wOEyPPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	MD Danish Anwar <danishanwar@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0028/1124] arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C
Date: Wed, 16 Dec 2026 15:36:09 +0100
Message-ID: <20261216145343.405844762@linuxfoundation.org>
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

From: MD Danish Anwar <danishanwar@ti.com>

[ Upstream commit 566085204d669ed4bd0d8d230b10f94f963e2481 ]

According to the "USB Type-C Mux" section of the J722S EVM Schematic
within the Evaluation Module Design Files package [0], the Type-C
connector is connected to USB0 when USB2.0_MUX_SEL, Pin P05 of GPIO
Expander 1 (I2C0/0x23), is low.

Commit 65ba2a6e77e9 ("arm64: dts: ti: k3-j722s-evm: Fix USB gpio-hog
level for Type-C") changed the p05-hog from output-high to output-low
while keeping GPIO_ACTIVE_LOW. As the polarity flag is applied before the
level, output-low with GPIO_ACTIVE_LOW drives the pin physically high.
USB0 then does not work on the Type-C port: with the gadget bound, the UDC
stays "not attached" and the host sees no device.

Use GPIO_ACTIVE_HIGH with output-low, so that P05 is driven physically
low as the schematic requires to select Type-C, and the devicetree reads
the same as the schematic.

[0]: https://www.ti.com/lit/zip/sprr495

Fixes: 65ba2a6e77e9 ("arm64: dts: ti: k3-j722s-evm: Fix USB gpio-hog level for Type-C")
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>
Link: https://patch.msgid.link/20261120122303.38795-1-danishanwar@ti.com
Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm.dts b/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
index 90c3e3c9c496e..a3bb4a52b44ad 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
@@ -585,7 +585,7 @@ exp1: gpio@23 {
 		p05-hog {
 			/* P05 - USB2.0_MUX_SEL */
 			gpio-hog;
-			gpios = <5 GPIO_ACTIVE_LOW>;
+			gpios = <5 GPIO_ACTIVE_HIGH>;
 			output-low;
 		};
 
-- 
2.53.0



