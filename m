Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438591;
	b=nEc1bcBRGYxp+PkL5mWjWVnLp90zx/jKwodZIUB3yXY/x7N/By3nL3aLZHLvRqFF5FUA
	 /LjJTl9gz23xIt5WPfXfGGfPuvKyESdPpJ9FGhjtxSoc+dTDOjHDDQw40j+5vZzrpMzE2
	 XTDfr6vPq/ivJv9vlGPWCbuHtHTvn7EvoeAeXqCgYOmYRelhjXeyRinX9CMHmpnAsxhd6
	 8FWqEynj6rVlIgGSzxhkHhIn/bmlyL9hQ+BcJQl/Y8T7I06yaDXjROeP6n/uPqu64GcCV
	 hYhrWDIByCJ9Ecfn23CR6GLXXuEg0l7rUwbDYiq/d01Y2Ifyo9m8O0BgNlKaZXCTppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u++fY5BP/Is2mpNBdGKGC2TygfcgXd8RKOvXB14rD0c=;
	b=T6TW2/rgu+wYE7J7Z30KCB62yZ4l/+oPxftquDe+TYCIIS8lkWCEFbzDV40QH5N5UElv
	 gqT+LYZfMNwQdf9mO91yfwb0vn4QUnQuqdsp6e7X9dN5R8l3cwvfcrGd5cJZabwQPtO+Y
	 SfbMQgSAFExiDYMASos9BBVsKdIB96pvHuTU2DgeHTJO2or3nbD3xuZnPZzEtFcC6mY9b
	 gfwm6N5Z9Bviy6Z676t/Ax8ZQ7t8L6DlHCVSBmImyQiv0Sibz1T/878G2Aq2ubc3MFoZY
	 tAYbC9ANITli9yJaAiGCGeTYSufVPFbWqGDD8gzb2KHNhE8EM3ZVTZl6U35tCPE+FwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X00CXRi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1E7606A333;
	Wed, 16 Dec 2026 16:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X00CXRi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744C31F01566;
	Wed, 16 Dec 2026 16:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438591;
	bh=u++fY5BP/Is2mpNBdGKGC2TygfcgXd8RKOvXB14rD0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X00CXRi7AOIt8y00GdEyVH+iBiv3x6jTpPjV0h4p2+ucJZutasPsnMRjssBacZBfo
	 3CEUsh7UcocsZ24XIZqC5hwzfesMSxPUKMGz6NTNLqStdw1dycz1SS4vdYNy6c/Pap
	 JEuCJ884ZV5Gh6F2SuKjwQu0zSO7kK8TySklUxoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Utkin <thesame.personal@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.18 390/986] ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card
Date: Wed, 16 Dec 2026 15:44:09 +0100
Message-ID: <20261216145338.539117093@linuxfoundation.org>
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
 


