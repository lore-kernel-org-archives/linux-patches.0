Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432936;
	b=ot+TJC21sJdkWlN/8iJ6P7usPwtuMizHX6ItvW+MHNSSebfs4dD65NbP1TYVMm609faW
	 66XkF8rvbRRUjTADuxYdnPvYXv/dlFKvOtUfnudIe/BXDyAd9eqIEW28oR6jDAvYj/TsQ
	 nD00F9V12EreyLS/WYnotJ2MKuPTyMGDJ2e/MxFbsvnbtdlVutUxgWjkHQq24CgcAwD45
	 0pbhtm3ak4+mnSr2EDaahJ6PstPrWNspkOcsaK6u6e3VC5ilVZ6iLIjLvD3FRYfXHwqNW
	 3BGHnd3ZfMmkGRDZwGK37bd48U7OuazwtIV5oBVyeyDBvJIBPwYMbfJe9e1lRil+uqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ughmGUOTvIc7C5Uzv8envB2m2pCj07HRXKQiM+sjblQ=;
	b=2bfNMyrj8Iw7xGYDRjuzpI17jNuX+6j42KNp6jk5rkATL9CYR3DdDw4q+2yqN9ziU0RM
	 tivgfqhCwD2KTVOATKrjMxwWtDEFWQVcAnoU9f7AV7eXlQd2HzrecEskB41+NG3moTUwc
	 t7YzlLrLdCGxJHYNDWh7als6bQPienVAWtolA+XBCssfcf8B1YOSWV7Wo+/iAB8tsm9uT
	 H68Dm+lE7idlFd5JRMZNsd6QLf9TFOSSsbWaXaWailohddazMscKRZzqtPq/kmTWhwuWs
	 HZhs9uhZf5EDDOZ9X9AuVAICAt8GmTZ+ViZ0TzNqMyrpku4ZLaxGOO6Rgfq7KD8ziug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="V/iU4ysG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37063606A32F;
	Wed, 16 Dec 2026 14:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V/iU4ysG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0201F01566;
	Wed, 16 Dec 2026 14:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432936;
	bh=ughmGUOTvIc7C5Uzv8envB2m2pCj07HRXKQiM+sjblQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V/iU4ysGLZY3ao7B/Ixe+TYXaNCo2JCN3YC/jUSDALj0urd6l2QnMwIUA+4l9gFtC
	 3akFqZd/DtFEVMSrTWHl96k+CQGk3+hLDJ5ATrYIeA1YJS48jTgQu+gN6xM7ZPTQrh
	 9gqNujD6Xy1L9tNciErWg6A2DyblGCYNKUo0ztLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0026/1124] arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
Date: Wed, 16 Dec 2026 15:36:07 +0100
Message-ID: <20261216145343.358044602@linuxfoundation.org>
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

[ Upstream commit 379d5b31878d9b258abdccccdd8e21e831448439 ]

DP_PWR on the DisplayPort connector powers active DP cables and
adapters, which do not work without it. Keep it always enabled, and mark
it boot-on so that the firmware, e.g. U-Boot, enables it at boot,
whether or not a display driver is available.

Fixes: 39ac6623b1d8 ("arm64: dts: ti: Add Aquila AM69 Support")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Link: https://patch.msgid.link/20261103105137.2393416-2-francesco@dolcini.it
Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts b/arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts
index d3677c2c25473..5afd7b8062654 100644
--- a/arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts
+++ b/arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts
@@ -35,6 +35,8 @@ reg_3v3_dp: regulator-3v3-dp {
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



