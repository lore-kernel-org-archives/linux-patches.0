Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441260;
	b=pVXUKRx+64nA+HI+OjNmQUJ6mkB9Sy0AELUAGob3B/XB3CpXKSgyK1I4DpLdhPG0BmVQ
	 TET5A5wYYeYGZVUv3/HY7CNwlFxhQE14NJfWjmpN6jzH5Q5ujG4Axhpba2gB/4lGGIuqF
	 6YHCqX/nPyzk04xThWIUwWM9UZYbKGayeUDP8QP+aUDFpqzau+bj07kp5aax+BoHr7Sgy
	 ew7V4zOEy8YfmxTZS07r0bOKJTNfdzW2sjRxHSlOfXmrimYuFK14+sjwIco7uQLKtZyAT
	 TNLVUgi78V7yrnaMOi5s9NHuTyBprBddH6xClS6YD/2QKYbu2clQrk8jg7DaDw3OJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=meNchkxpjtvzqL6AweA2lQsepe2Y3xu8CdRk6YVnpPE=;
	b=reOE1pRa1upNg1YyvwkltJA44zjFTsdJKuJaTQIJ3vujdEdEBbQAPchiBsJZ98ed8QeA
	 sklAuhzquElAtiTftXRRsLYFcrazAm/ly/1gGF/33grgtfwntHaPzjRTpKanicQQvFR09
	 bdxNHGbZ9+1b42/9RgY0mw/11LqKXN3uL1oagVhVFEw+L9mh5WPyHCq8BrHiCJ5rhEGRq
	 FWXwMQAsQycIz1/6gX0CmaWkL1JRZyRZg6AgLcvm3Poa5rEbMLZKV6+/g4VgxaaGpSUIQ
	 lwKlo3T1uJzeAafudA6kLTh6wPT33wXOUVx+uDev9uyHOGhv76/RFyJk12Ze3e4uXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b+gPQqDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88E7606A337;
	Wed, 16 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b+gPQqDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053881F00936;
	Wed, 16 Dec 2026 17:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441260;
	bh=meNchkxpjtvzqL6AweA2lQsepe2Y3xu8CdRk6YVnpPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b+gPQqDX76gQ2PwrmDTYksYALBPMR3m/juWxl75hsOaP89/MdnrRFkHazQLy3iRV0
	 d17xTzUwVXxp5fuhYxodgk0+65SyuvBC2L6fex+AwwMd0jjtqrNdryKIVRAblAdrXh
	 MCJwTFm/4QLTQmx0gfIgYvdbVoO8mgNVp1a0Btw8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Utkin <thesame.personal@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.12 362/747] ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card
Date: Wed, 16 Dec 2026 15:47:12 +0100
Message-ID: <20261216145315.784019085@linuxfoundation.org>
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

From: Artem Utkin <thesame.personal@gmail.com>

commit 41fb0e8f340f5b883b67786549a48ff60bcecca0 upstream.

sdhci_3 serving BCM4334 was missing cap-power-off-card.
On my N8000 this resulted in the following messages after sleeping:
[305.759883] PM: suspend entry (deep)
[306.514698] brcmfmac: brcmf_ops_sdio_suspend: Failed to set pm_flags 1
[306.671504] brcmfmac: brcmf_sdio_htclk: HT Avail request error: -110
[307.127267] PM: suspend exit

The regression was triggered by commit 8c3170628a9c ("wifi: brcmfmac:
keep power during suspend if board requires it").
Midas already has a fix in commit 2ff147fdfa99 ("ARM: dts: samsung:
exynos4412-midas: turn off SDIO WLAN chip during system suspend").
exynos4412-p4note.dtsi does not include exynos4412-midas.dtsi,
so p4note did not automatically inherit the Midas fix.

Fixes: 8c3170628a9c ("wifi: brcmfmac: keep power during suspend if board requires it")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Utkin <thesame.personal@gmail.com>
Link: https://patch.msgid.link/20261026-exynos4412-p4note-brcmfmac-v2-1-14b372972163@gmail.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi
@@ -1232,6 +1232,7 @@
 	#address-cells = <1>;
 	#size-cells = <0>;
 	non-removable;
+	cap-power-off-card;
 	bus-width = <4>;
 	mmc-pwrseq = <&wlan_pwrseq>;
 


