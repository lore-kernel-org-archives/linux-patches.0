Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436774;
	b=0oPj8mIA+25NKlGqXixt1Rck72nRmIE+coZUqOhVgV94KRR/S483D/l8Ku6zS67H8niy
	 5daCf2m3IOQWhtqYc2OTGmhhQqvlSYa/4Jx84m8R9DIOHrm1JTW4tW1spMvb5WW09FWVN
	 8YHHP7pwxGLLcdX2EtXsJ+F0kNt+ZnyNDGwTBa5nE5HPobgga4l56GF2uLkmfxN0TqAH0
	 JgXXJN3lZaYY4TqQ5lz4UfPSgX4Cx6sf1dBMdDNw0ik0bkxGiz0Ww1slCT1uUoS4h+sZJ
	 LhJDhO12+tI07DJwvTDNHHzfk8j1w7XNPX+X6hU0EJHNIqRh/7dgxiaYWo4nj7mYVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TknbN0hVtqN2AA2v+rTz+49NSO2YDZ32nqm8BEwI258=;
	b=Dk2w/MUa+rpLaioFo0W9pBuY4LvJzHnvrnxVE8iJGKmguFu2lW38gcwWYSbzc1CnYyPA
	 SBC5PR3TfLbtdCRpzy8r0YKVMzVfuQKWUBjMtsRiMVXD3u9BZWvFQDmzT8/puGnwwZVNS
	 uA0zR4oo+ixyuJ7sIg4Z+CIT1NyR4ZnHO5IfEf78U3ZsIEttv4QNKJUL/LlCuLOCMZEUk
	 9Gmo6xrk1ODzufFeCh1RCkzwT+HtGFNzrEuBMiGB7ZoZFcDySpinzCJ/bBTTHXBlZu3wB
	 lVW2RzaLogNXS+NOTh8tCII4noVPybcpV2ivYq4eyR3Jybwb3Q79NPHOI/cN0I0HxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y3ktlPPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6DD606A320;
	Wed, 16 Dec 2026 15:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y3ktlPPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 610E61F01562;
	Wed, 16 Dec 2026 15:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436773;
	bh=TknbN0hVtqN2AA2v+rTz+49NSO2YDZ32nqm8BEwI258=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y3ktlPPajDM+Hb/TnJAjMUBpPrQP1HnbIs3YjU1RiwxVyIoCW5R+wMrU3hrQNOXPZ
	 3THyvxtiDJd3JEgmkLA6wOxp/Zsep7V9EejMocgY1GDhFoA1oOWRow76ztEnduPPkM
	 RMrbGG3QQiZD8PVLNaXTCOyWT/G5x60o7C3spqJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	MD Danish Anwar <danishanwar@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 052/986] arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C
Date: Wed, 16 Dec 2026 15:38:31 +0100
Message-ID: <20261216145330.823893511@linuxfoundation.org>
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
index 0291cc30fac10..a96c0eb2d5f59 100644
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



