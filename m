Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440507;
	b=N0HV5cpIsjdCblSv9KY/fk1QW2JtNbC6/EO9zl4Y/7QZ7ICuimg+/Rib7/DpHqLfm4QA
	 +yAx0f5ViF+fxNg0uwBXWhU59CC4d/Ymc53Y7VQSFCuXZvmmhwcXYLyVNSZbiTUgF0Zu+
	 uPZudXg9qYYXOSTwlj6j4J0+WjTwclNJt7N3MS6FGiEJJY+CPHbDousRn7y5FA+we3jKd
	 trpViSeevLGujf7+SexVx11yRu4nV1C0qgZJIXGODZlFGugv4rETPxMDYAVygCXTQS5tb
	 pq6lLupdlGETecGdHtCUgX6uInaoWLi1zt2E33LuER74KlthuZaIAWApO8eLXfpyssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pZzeA6GxI5tOXTl8Xhv9ob6Dp1mzHif3nmgH/h0AM3Y=;
	b=Np3jU0vDk8KSAmSCMbvcuwmJVqUhks+e8LG1Ky2maTVlbsvaAoB3NrZkvq4ae7InmQYG
	 nZJkvPjvqc8Uiw/y+EXe5tdhIJzMyv2Gw148vOI4jpn8apM8NBqBEMPzVXkIdjwodEmYP
	 IDt7Oyuut79OA4L4qLVSImdyEazI0XuxxHOZDbRp9jmwJagolgaL0VxBsBSWArteFyfik
	 o32seelfk/wpXuhwSk3iMJzSG9EmVfxBN93TBqGG79Pk48GXOXWXOabcXTRlpP3TK2+0I
	 8aR/Djl5O2VRK+cnIFyKkBiyI9eaZ4EvIVPkHB7+rOvD3XiN+zDqFrLj9w70ComaQcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FoFzR6r4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB32A606A327;
	Wed, 16 Dec 2026 17:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FoFzR6r4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABA11F01565;
	Wed, 16 Dec 2026 17:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440507;
	bh=pZzeA6GxI5tOXTl8Xhv9ob6Dp1mzHif3nmgH/h0AM3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoFzR6r4ZnnOi9+8KXaSx/Bb9rJ9QVyAgIMHoEOqpiSE1K4NdvcrJIfLznqcfllfR
	 yUGhrJjlvg8koQQiDSTcAVhpFxGTBD9vc2hd5AoEbb0HuvvJb5+BOfve6ZiqmA1LfS
	 Cql1k/LyHbwnU2k0sAOridj5cBl2Q6KPr0hYhUhA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	MD Danish Anwar <danishanwar@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 092/747] arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C
Date: Wed, 16 Dec 2026 15:42:42 +0100
Message-ID: <20261216145308.160793549@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 8286ce75a5744..a38bec79c6fcf 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
+++ b/arch/arm64/boot/dts/ti/k3-j722s-evm.dts
@@ -603,7 +603,7 @@ exp1: gpio@23 {
 		p05-hog {
 			/* P05 - USB2.0_MUX_SEL */
 			gpio-hog;
-			gpios = <5 GPIO_ACTIVE_LOW>;
+			gpios = <5 GPIO_ACTIVE_HIGH>;
 			output-low;
 		};
 
-- 
2.53.0



