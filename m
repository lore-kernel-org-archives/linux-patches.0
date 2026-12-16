Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434716;
	b=k79VtQGCJo46LU5qFwlzz//HQGkLYkCaHufOq2xOAtid+tK8NNp5AHRZOnRXrbpy067w
	 ur9Zv+QamC1tIrHblLCkjUwar75AH3EObZbNYC+29q4P5Z2vSHgwWd6uFB2J5KGDkRWQV
	 bc74BS9pPe5Mtf9/oLEQtMYOKMelXnnlPH1PydENb+7cklNkdgOt0rtUbMsfgRDj5sMID
	 ia6D4lFC/RD97WMpmsnzEbbQfQeva2DyoUSbSDWIa3ri/lDj13KtEZPKwgb+9ZqJcvdjO
	 pmpQt3LjmZGxNQSWAclPu6M5iIx/Ae+BGbcHqRwEALmjhL3CLpga5ML4gdArDS1A3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KOXxlkfZYHUNiTPljTHmNIYFudt89/CAn0xBBpRZRG8=;
	b=MObXCzapZiS1Kb4K11Mh/axiNCpiXtjIclAT+K3tsLbh0K36UR46pCOLAnS4b+7F3yt4
	 UbeTIcyJtThWa16M7tg/BTPfQ6BP1av010H1tmiTWDiNsKChq+0QCJFvd0NRLqFYneNWw
	 Il5T4FRlkUpY6h705LTiEL8LtTvnptMqwg28EAi5jHbXURoNfjUVa9NUK040Iso5fT/m3
	 hpkTCUjzIqN0vsiz6O+/IIt+1tiK0oUQbXzsE+mth1YKHTRYXPi0A+STnqez2peZm2uhf
	 tLl0REovBERF/GxHomY3YiG41kHldFXEeLSHUyPFhowCqsGosTzLZIEfZdzxa6PGPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nLWw8Uj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D3F606A31D;
	Wed, 16 Dec 2026 15:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nLWw8Uj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443091F00936;
	Wed, 16 Dec 2026 15:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434715;
	bh=KOXxlkfZYHUNiTPljTHmNIYFudt89/CAn0xBBpRZRG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nLWw8Uj5VAAgDYDM8yPjpJPwdeDMwhd3Pi9pGbo7XQfridr1hzgS6O0v+edPTe2KR
	 BDMHz3URcWN0CaEYzrq8g3t6C3qZoFoJCdyYR1TLe6mfjeNjMez+uNM3HreG26C8EY
	 tMld2pGHSGA0qmlv9+xxwMvB5jxLPuZ/o4Ky+/io=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Utkin <thesame.personal@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 7.3 0442/1124] ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card
Date: Wed, 16 Dec 2026 15:43:03 +0100
Message-ID: <20261216145353.511934549@linuxfoundation.org>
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
 


