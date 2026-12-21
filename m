Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870032;
	b=cAJPSf92i/AoJvj1hPfCWw14tlY9D+XfX/ec5demBRXesVUhBvoHpMFoYy2VqGfABOBo
	 tgva850gHw3ScLxTLY008/g/TNHHIa/b4CnSY5Q76s520J+vYVOEPUAdMzHAt8t2JbPdz
	 P3o7Gj1ePHhxjxoxAH1ktv5nSGgQEoW06UUyL9Bsv2nvSTLE6OkUrdzq9MyoFzVB+cmaO
	 bokJKJtBiVkfTwh8AXZJwcYp4WSWlgUR6Yl4t9UdzEM0d13RCGi4w2pHSf5+69iuT/iVQ
	 pT+YMOSHdHWKE0ixbvWNtUV6NxRendEdzlrmD+SJTu47B1weG9AZVJumKN5lRYU45bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yn8xwu1WmTbMrEBDjKwMVzy5sjI5YPPtdoGIeBbkAV4=;
	b=4CLKoD8e9+oZB9tE/fvUYFzbN8RLAO7vBt3YnTYDMwo9XgqT9+Z5bSM8FQDpswhWwgFc
	 15Dhp317//76ULf70yiSlP1BpQQC6OwoLNcoIupPLAqCHZveYzlsGXIqMcoGIIlDS6DeX
	 H8bm/LSlESwT8DXI05rQL6stxdoEBe48/tEgBw8nyTkalpfrYLR6PA9mUU4ZsDk6niwXy
	 /7X10P8hMxfcWM7ig20Pfv6/zpKN3GDyYAImkSQq9kRCUxEljkC2SbewXfnK6MAed/pFm
	 RvsaJBfnK29qHt6x1V5SO3nOaaSZxTYYp1KU9YcnX4ikswjeRyDU1iYvfZLcu/RufJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujEDM1Md;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69219606A31A;
	Mon, 21 Dec 2026 16:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujEDM1Md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE731F000D9;
	Mon, 21 Dec 2026 16:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870032;
	bh=Yn8xwu1WmTbMrEBDjKwMVzy5sjI5YPPtdoGIeBbkAV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujEDM1Md1ZrHrGd8TkJR9lyLaV0SCjn++g7qNtJWjOOW0w1dmhb9bCTDF+2O330i1
	 wvCXdR0TKGZ5ltaDPrVDLMJuA6ofMtz7XotKS7cNLjl07RE5yPVjYUWtepk65dgsWa
	 Rq7/1yqrzdVOe3DXwfbCatkrzXLCTHy2EzEfS5a0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alastair DSilva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 229/336] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Mon, 21 Dec 2026 16:52:50 +0100
Message-ID: <20261221155108.699828921@linuxfoundation.org>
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

From: Pablo Mazzini <pmazzini@gmail.com>

[ Upstream commit 05145f5fac8fabe80e20ce7e4163f0ba71a0d18d ]

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 95cc70854ac51..7b36c47a3a139 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -128,8 +128,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.0



