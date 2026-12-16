Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443176;
	b=xeepca67xG6xFntujlcHwo1IOYnU9qu4/khgVdmcW8V2IFIfwfi/bY8cOLFgQRImM0zk
	 ti+gLXPcCv9sLs86ngvjnjoEBofq/k7DQHbDUJCF1jP6wSHYP07dvHivExXyKJU+oOIs/
	 ghgMLAqzdI4baikQLfKhuPiyzWn/dTponJVVWorUkY4zTQVu8WANn0lHabqZwYJdh/Hon
	 2M15Yu/K980e5f6m4r/axGFW3QJMwbclzwjlXjUyi6HJCPwHCjQNe+LN/4FqZsxm39rD8
	 8oaltaQjCiTfHcxJf9GKwP+g+MtJ85c/q4Dte73zG0FRahrJzw2xQUi/gVw+cxW4irQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llviNMifpXteMH5GFeAS9UrjkaHNqm93pvLleWfkjKQ=;
	b=lbXU2LoQXmFLygq9wI7qmMRQrN062uhc9rt9VMrAAHrx5y0cEMyJnOPcJuGF+NJQd5RE
	 y2OJwFVd34KhBhzuUc8AfEKgibOvJRz9kF6dbF4qajFfNc3kLAcS4o1QYVAfR4N2kzF/O
	 fOoO1osaH66TZDp2pp3x8faAoG7odtlei9Za1WzakWn/C1p51W0Qr7zGHtLQHcITnuTC9
	 qFatCWOJIjR/i9tyU6nYYafE/E4kmyYEK3pSZXKZdGNlTWDrXfWOaGMFKrCMTPmTCNvEJ
	 yzz0k0db7xpsoBVpAsv5TRRm3Yv6UcCWklJBF5YV9gnDKqS24ZCVEaHhZp9WjUITNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lX9YCbTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4806606A31D;
	Wed, 16 Dec 2026 17:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lX9YCbTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAAEB1F00936;
	Wed, 16 Dec 2026 17:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443176;
	bh=llviNMifpXteMH5GFeAS9UrjkaHNqm93pvLleWfkjKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lX9YCbTU0bSU05qedqw4TRYgBR4PXuSpA5oGqmzrBg4AJN+2YQmo7Ip+Ut1GrUs66
	 xN114+hwAQfzVa/KX/M3LCEtNEHyOAUvvWqKeAks0j4Pvk+pY6RXDyvrXtvF2Adak5
	 mqpAz2RZuf/TAzqroFj59+m+0Fo5kwc+gdI30JhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Utkin <thesame.personal@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.6 294/631] ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card
Date: Wed, 16 Dec 2026 15:47:50 +0100
Message-ID: <20261216145301.891239583@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1181,6 +1181,7 @@
 	#address-cells = <1>;
 	#size-cells = <0>;
 	non-removable;
+	cap-power-off-card;
 	bus-width = <4>;
 	mmc-pwrseq = <&wlan_pwrseq>;
 


