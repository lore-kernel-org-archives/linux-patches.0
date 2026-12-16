Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432939;
	b=BlMgc4GJKpqhwKICLnUrVjH4uzZiuCAtjQBXzLaRDxZ6EFdCZCy+S0/Dtzowuo5FMKA7
	 L6nWoNEHzvzFp9rB4YTUqPghhQu8pfb4FBS5kGEHoBtNDiCmeI7SSn8tgV01GiqAB0Lb3
	 6ijnz4lQT3YjPRd+VDatmivAnhMrMSnhvP2u6RkhMUHXSpz8135CyqCAd0C7kPjSfasTV
	 QcU2aSd5r8tAXpeRzMtBEttwvfslv5k+pdOdPqLgz4jV6CVhCgngs/5wcwMRtnxXLkQ3S
	 MRshaMqhzR8R8XrroWb0O+qi2TFacIVwnpYmQ3pavi1Rof2suvpK0wxjefxbPSeKnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qy9hRy1I7e9zlEdqfHYSlbhncZCHYi9JUSGwcCh3lFo=;
	b=IeH4CetC5Z3e0rpYY+byOFY457hPGwxWLupcfAEwIQqKS+00/WrNOKb4nsYuCuhZGFLX
	 0BR4xczXeowgN9spFF5ffiCm/FT12LfHPhG+HpJDT3R0P+M7rztlhdBhGg7bSSv/T8nLY
	 7HyS65aNrFe+qtXFsfThOPe+s4NNsBr/W3wQ1Ogfv7gKlRg23ar4yNLkJaKYc7x6cLB71
	 aU9VszWCEsSof4zjwQv2y/F4V4UTpC5cWlO3QvumMQEiekR/7U8+AAkFHwoRocXuB0fKG
	 RyhBAq3G23qY24szTEXgxUZoOreCJsQLsc1v24oi95L25dYt0UEcArtSrQg+qK6oZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEccivtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C8F606A33F;
	Wed, 16 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEccivtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D6A1F01568;
	Wed, 16 Dec 2026 14:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432938;
	bh=qy9hRy1I7e9zlEdqfHYSlbhncZCHYi9JUSGwcCh3lFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEccivtq3P1EchNA7TRcaglV7xKfz+qf2Bq6srsKlV81mVQbbM1JZqmCdRECn7/GW
	 oZTBzajaevPz85B4CV4Uv/KodgMjpCfSiGrcncOf0QxH5omM9Q1eI8nor2xqBKoX0U
	 4gcXW8CkxehSL/GUw6aosZ7TK6JNaU1Vg+TyJNvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0027/1124] arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled
Date: Wed, 16 Dec 2026 15:36:08 +0100
Message-ID: <20261216145343.382327768@linuxfoundation.org>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

[ Upstream commit 1e9f76839b196718c48c2429b859c5c39fe21e94 ]

DP_PWR on the DisplayPort connector powers active DP cables and
adapters, which do not work without it. Keep it always enabled, and mark
it boot-on so that the firmware, e.g. U-Boot, enables it at boot,
whether or not a display driver is available.

Fixes: 9f748a6177e1 ("arm64: dts: ti: am69-aquila: Add Clover")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Link: https://patch.msgid.link/20261103105137.2393416-3-francesco@dolcini.it
Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts b/arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts
index 3e2377160d82a..552a1a792342f 100644
--- a/arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts
+++ b/arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts
@@ -28,6 +28,8 @@ reg_3v3_dp: regulator-3v3-dp {
 		/* Aquila GPIO_21_DP (AQUILA B57) */
 		gpio = <&main_gpio0 21 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
 		regulator-max-microvolt = <3300000>;
 		regulator-min-microvolt = <3300000>;
 		regulator-name = "DP_3V3";
-- 
2.53.0



