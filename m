Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915853;
	b=CMUFpYRfHoHZUbOtMsOTWQb05thIkQQKPbN3x7rBp6kNBRuMq4L1kJ8vqC4BISqapnlV
	 OocclJMYh8gj1Cy9GQR4FeiuUJBYou1VK/6+dUAh/91X6T0II4gLORgwx9qnryln7oj0M
	 jEfKv0gj3P6KeE21JRKxJQfi3Uvf/YL0t02Ud+b9ZU/7WJ174Q8s6+njgbM07Xf0Dsmcy
	 ikjAfa7AE7Kqjx7S2MVA2pHOxgaJ2iVDmK0yRxOdtjQkrrTYhuIuVJuFp69qkDSjNTQK+
	 YfmV9ig7nINH13oUdamdeJwou2QlmHDUuDKJIjMemGSTutp8v0yrurxq9wY+vpFQy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuyVMCyZSXLmR9QRDUs+VnGJRe+oxUsWRBn4ROcQgGE=;
	b=PUlE39So85I6ao2j94+zSibxt8L8+FXe0QbER/Pqu8OquE6ctxVGwERyoomvrmXtsY3h
	 95vXAZ2lUBW0dKn7yRsHrcjGCU+RvD3EhwzhugXn+1d2iAm6tspzrzJK+oLNqDOAK4C08
	 kv/J4QznRdsXyvTzRw9tcXaQD9qwJxyH4usJeVKnzvAgwQ9BfKQBWq6KzSDPKuQ5LCpO3
	 0odsj+h6BimIYQ5Qvq6+7W39jYXiuVGwGDC/HsXyt9j5dWE86lcHCTF/3Qr4KOkEo9C78
	 APQhP6bWEFzHpZguoobXOBeZ9O/hsVMaU0U7gyudiB/aDoFQXQ4o4+vBToGH/Q/BtYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIWoRL0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71471606A6BB;
	Thu, 10 Dec 2026 15:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rIWoRL0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840611F00A17;
	Thu, 10 Dec 2026 15:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915853;
	bh=SuyVMCyZSXLmR9QRDUs+VnGJRe+oxUsWRBn4ROcQgGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rIWoRL0Sx0HK043vjA9tFDbls3AWFJEiu0YsGN++6/kIcipb3oh7WeqPPxQNkEur9
	 FWsPjwrPSOzdwRStEBC4P7NybdRRjGeXjQIq04/L9QI/FQCo+N9xIDMKiRQJCbInsx
	 4l9QqblJEGYYiyToJV9mFcAcnwipQDzr3bb4S6DU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 176/502] pinctrl: meson: meson8: fix I2S pin group names
Date: Thu, 10 Dec 2026 14:35:24 +0100
Message-ID: <20261210134027.868448472@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

[ Upstream commit 0f85a905e756d149e65a7f0de821334145321ad5 ]

The I2S pin groups are registered without the _pins suffix, but the
i2s_groups array still references them with the _pins suffix.
Update the group names so that the I2S pin groups can be referenced.

Fixes: 64f6d07ba74c ("pinctrl: meson: meson8: add support for the I2S and SPDIF pins")
Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/meson/pinctrl-meson8.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/meson/pinctrl-meson8.c b/drivers/pinctrl/meson/pinctrl-meson8.c
index dd17100efdcfc..022165b7a3750 100644
--- a/drivers/pinctrl/meson/pinctrl-meson8.c
+++ b/drivers/pinctrl/meson/pinctrl-meson8.c
@@ -923,9 +923,9 @@ static const char * const i2c_b_groups[] = {
 };
 
 static const char * const i2s_groups[] = {
-	"i2s_out_ch45", "i2s_out_ch23_pins", "i2s_out_ch01_pins",
-	"i2s_in_ch01_pins", "i2s_lr_clk_in_pins", "i2s_ao_clk_in_pins",
-	"i2s_am_clk_pins", "i2s_out_ch78_pins"
+	"i2s_out_ch45", "i2s_out_ch23", "i2s_out_ch01",
+	"i2s_in_ch01", "i2s_lr_clk_in", "i2s_ao_clk_in",
+	"i2s_am_clk", "i2s_out_ch78"
 };
 
 static const char * const sd_c_groups[] = {
-- 
2.53.0



