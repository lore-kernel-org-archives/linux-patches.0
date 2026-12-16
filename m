Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443355;
	b=YYMiH7yemadRBCMzEe6Q7kuEhonDqOHT2CMkVBx2JBXg77qgg9KqusD7iHkHmhT7ngSU
	 t5WBR7GDbQLx13SjjdA+7+eblXKtQ+O4YwOrHCWFSRed6zNnROLhTnNLUMVyLhDc1fKbL
	 fjtinJBefreocynhZTmPhiyEUGFXiSUAZUgBWyrs8X8K6IMygTcLtQdzBIIjGYKvYCjJB
	 Vc9y9Na6byqmO3ItR5tKEPh2wYHL/ky6DhjWTLWI1Sa/fJf88DgEffl5ndN776Q4uYX6d
	 +U5dqyP/e6Cn8+ONO8kRUv6tawyqFAwwcXu/U/8o92ZT9q6zzFS9pesZCVGApL2lEHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DJt6rR/Bz5CBVAfWyskY3ZYRfxj7Q5/lulktvtsUgk=;
	b=XrtHYdbfKdOkxfn3mlGl77hEP4yskEvmBpsAd9z/G6+EdGZ8knp0HQHW+zSYiVtwSM3W
	 dRoh9I+vOfhx/b8K+ZeZBoft+FfvV587EWFNbPB1bKFYrsGagI4iZd1TwjEbXxYBOYbdz
	 meyKXNl+Ihbu+REK2OPN0fqTAlavpSII2TbxWrTagV+Kdsfb7pCPay1MQWPDMJF8/0K+K
	 vRFGju+17DY1fGYLAYeOEP+3S64jGs29XFlkEWj515Iefi0SDDuLFsAyQ+5rYtFcv9F/E
	 9LQEiyitQgCSW6bkSijKQJT70ojMy+MNAb+ZyaZ0FWJaEprvChoeMR/OIYu3SaDWxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AJMaStgW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D52606A31D;
	Wed, 16 Dec 2026 17:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AJMaStgW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D091F00936;
	Wed, 16 Dec 2026 17:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443355;
	bh=9DJt6rR/Bz5CBVAfWyskY3ZYRfxj7Q5/lulktvtsUgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AJMaStgWckuErhviaphht0f2Qw+Hh7xi9dQxrQ7PzGcfQBwPO3pRLckWtm4LQLIgR
	 UaTGf8irYYPfJZEcLGejBZ7RWBPsnLG6vcUt1JXKR+7roLSLBuVxqGq9lHmuMu4aRH
	 kxTwvaju3gcpU+7pYgLenCRCbYQ3MC+PFp2CZnVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haipeng Lin <jimmie.lin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 355/631] pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag
Date: Wed, 16 Dec 2026 15:48:51 +0100
Message-ID: <20261216145303.524662046@linuxfoundation.org>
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

From: Haipeng Lin <jimmie.lin@gmail.com>

commit a67b4f18ae1c0c8597e2e4804c6f5460450418e0 upstream.

Wakeup-capable GPIOs on SC8180X use the PDC as their parent interrupt
chip. Like the SM8150, the PDC on SC8180X does not support dual-edge
interrupts, so dual-edge GPIO interrupts only fire on a single edge
unless emulated by the TLMM driver via wakeirq_dual_edge_errata.

On SC8180X boards with a gpio-keys lid switch (e.g., Lenovo Flex 5G,
Surface Pro X) this causes the falling edge (lid close) to stop trig-
gering interrupts after the first suspend/resume cycle, preventing the
system from suspending again when the lid is closed.

Enables wakeirq_dual_edge_errata for SC8180X. Feature tested on a
v7.3.3 tree for the Surface Pro X with this patch applied, the lid
switch on TLMM GPIO 121 (PDC pin 89) now works after the first resume.
Without this patch opening the lid raised an interrupt but not on
close.

Fixes: 97423113ec4b ("pinctrl: qcom: Add sc8180x TLMM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
Link: https://patch.msgid.link/20261114-up-sc8180x-pinctrl-dual-edge-v1-1-aaa31ad633f3@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/qcom/pinctrl-sc8180x.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/pinctrl/qcom/pinctrl-sc8180x.c
+++ b/drivers/pinctrl/qcom/pinctrl-sc8180x.c
@@ -1600,6 +1600,7 @@ static struct msm_pinctrl_soc_data sc818
 	.ngpios = 191,
 	.wakeirq_map = sc8180x_pdc_map,
 	.nwakeirq_map = ARRAY_SIZE(sc8180x_pdc_map),
+	.wakeirq_dual_edge_errata = true,
 };
 
 static const struct msm_pinctrl_soc_data sc8180x_acpi_pinctrl = {


