Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869159;
	b=pcsHTmaBgpZVZOYgIB2rvCClimRr/4+obiNfKjxO4kaQQqr74vkaU6AZVOHot5mEe73q
	 Vqt1xkK3Lzvp2oMEsPSd92y0vPh6y30MVYkvkYMEHq6yJutmcEMqSLI7r5I92NZqt+A6R
	 EXnlVSMflLADF+UCsVcE4oV+IzLEUG1Mv+UwcQb1Gvg7H/d2zmcDgR6moPpBJkjeEZDxU
	 3RWjmOQ/5DA2XlccHvijBxsu2nWbwEQhUI9ccumkiXeX92Ltg3nDJAfHIgtrkt6VbqoXx
	 r2SaMEhCHVzzdQALTO8FFZZNJ5LKlKdN8yQydMOZgCFlGSuk6AP5/u4uJ0lPuv6V2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhnOIkn2puIv3WFoE1GxUixH8on0Oul4xMetO3wGqSs=;
	b=hwigbj8KBRNEKqnpUxqC0aLxCp4akuSbzfY5xaBWoQJi+btK9VzYKAdrDvPZbCjIg/hG
	 A6uRZbKePvg9KN+rusgvCVMTAdgzVKUk4vlWz/a/huXAu/cINcdgCj26JLaD14i+yuatl
	 ZMUMOlCf5szdpndVaLSuefHw/8xtbboFtKJ08FE5SZ6fb4BjtfIx3g2NMSvb7SVdHsngW
	 Q7Ka1TnvJOKU8rJE6e13eMyRhvXjm8MN3llIWVB1uJjfR94HhYzZvS6DmcYEeQSoGkSRZ
	 ZG/Owt+4YinzOQBv6q/qgg0aX2uLyQ7Cs4afQpflrcrNyFOIiluQCjDo2Efg/LyWDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s6ZMEUCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA161606A31A;
	Mon, 21 Dec 2026 16:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s6ZMEUCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2021F000D9;
	Mon, 21 Dec 2026 16:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869158;
	bh=nhnOIkn2puIv3WFoE1GxUixH8on0Oul4xMetO3wGqSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s6ZMEUCE14+EoVhojEPHtNRoUInk0s9MsKBkyVJlChLa2WMpEuCZGR/QsYITKp01A
	 9WOSo3+wmxcEhyuC84keEvvcXVb70AiHL+xf4fiO8xb9amkYzFXCxS8Gfma5/iiKlE
	 b+4mk9etjePVY6UcD2Ce6y+pXRIlGqQg/oTPfK9g=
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
Subject: [PATCH 7.3 268/359] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Mon, 21 Dec 2026 16:52:48 +0100
Message-ID: <20261221155112.273806575@linuxfoundation.org>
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
index 85ef492ffeae7..fc4d714a96eaa 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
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



