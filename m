Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380360;
	b=Tt00JU32PuO3yKKh92V3Pm3ARSDBhe0v1jyeeukC7wKvWDOrjzkL4KWxpp9l4e3emqvD
	 rKTQyc2FXtx7tB+lPynmRLK0w2D/DeoxUQQqfNRaiXaU9QNWXYgS3T0/OqAaBdXzWs0LQ
	 qEbJCaFLymdXouxhHRtfJrV5GqIn7xOR4gxAzISfcF78yD7fcNsneMWIpLLhpj9UUir2Y
	 vS1W9wEzmb1ObKKTRVlIZSpgvDxZUj8hFA7GLeyjFtxgt8NxFkm1RIq2yQ+qsCgRXbwtH
	 9gMvwL+JjrtYHvijFcsaw0gu3zNTjxqRHrCooV0dYyQXA70grqFCdSQKzuA6mTw07fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OMCsPYaxWEihqgC73fo5J07OkZ1K1cta8bBLUsAMbDY=;
	b=VN58diTpG93A0D/8Uv5M1DtxYJ1Lmqp9JhGR7NTb/4IqeIOzPNufPJuJvFzTzM/sQfFW
	 94UIESm+taOQLeTXkIYOZ7yrgtGljm1iwELINmF852HeDVLFg6d06Lt9w1I8g207PonzP
	 Sj0RoSlQBl3INqzCQeSKobBXIapVXsTOB1NzZToU21IuCpX3ywWRtQreOHP4DO6P+sQmL
	 krK37LVM3AV9huwaXp9SN2Ef1HxHSEdJgBmiFG5xOF8WEdks3dWGXT4mnLW8mIKnD0bb0
	 zUau2iU2B4mZDIq5j3wkMcur2jCM0Hrn7gqd1ofNsgFjCM3u6V9yEs1HxNYBpPAnrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dtqn1smT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FD2606A339;
	Fri,  4 Dec 2026 10:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dtqn1smT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13A421F00A17;
	Fri,  4 Dec 2026 10:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380360;
	bh=OMCsPYaxWEihqgC73fo5J07OkZ1K1cta8bBLUsAMbDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dtqn1smTrAYRUmLFtN25ASqAMIAkyCgfgdAhEMbCZwQ0hUMGbiKZ+nredIm4hoyiy
	 eeFiYAtUD7sm03GdvTBKMatABvwVZc0gdFM1cH6CccRcaAHC5z+mNgonYyI6d40ncs
	 hAoA3zeIeswockDHSBS7kPu4nFvtUompB3n+VH5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Vasut <marex@nabladev.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 240/742] ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay application
Date: Fri,  4 Dec 2026 19:01:44 +0900
Message-ID: <20261204100641.444509687@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Marek Vasut <marex@nabladev.com>

[ Upstream commit add40017961d3f07b36bad48840aaecf57128150 ]

Generate the combined STM32MP15xx DHCOM SoM PicoITX and overlay from
PicoITX instead of PDK2. Fix the Makefile to use the correct base DT.

Fixes: 77a5fde00b9a ("ARM: dts: stm32: Add DT overlays for DH STM32MP13xx/STM32MP15xx DHSOM")
Signed-off-by: Marek Vasut <marex@nabladev.com>
Link: https://lore.kernel.org/r/20261102052306.868349-1-marex@nabladev.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm/boot/dts/st/Makefile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/Makefile b/arch/arm/boot/dts/st/Makefile
index 10c5d75f6169c..f699d37254e24 100644
--- a/arch/arm/boot/dts/st/Makefile
+++ b/arch/arm/boot/dts/st/Makefile
@@ -94,11 +94,11 @@ stm32mp15xx-dhcom-picoitx-overlay-548-200-x2-mi0700s4t-6-dtbs := \
 	stm32mp15xx-dhcom-picoitx-overlay-548-200-x2-mi0700s4t-6.dtbo \
 
 stm32mp15xx-dhcom-picoitx-overlay-553-100-x2-tst043015cmhx-dtbs := \
-	stm32mp157c-dhcom-pdk2.dtb \
+	stm32mp157c-dhcom-picoitx.dtb \
 	stm32mp15xx-dhcom-picoitx-overlay-553-100-x2-tst043015cmhx.dtbo \
 
 stm32mp15xx-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh-dtbs := \
-	stm32mp157c-dhcom-pdk2.dtb \
+	stm32mp157c-dhcom-picoitx.dtb \
 	stm32mp15xx-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtbo \
 
 dtb-$(CONFIG_ARCH_STM32) += \
-- 
2.53.0



