Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438904;
	b=taSh0qZuLr6qMHaT7yKTn2Fvui0nJ9nuZiYS5i5J5G2sx9pX17CfLpVVmuNCx1+N2X7F
	 IFh7KNEl0p4dDjqD36Oj5bTQ0YD3eplJRpTr913vDxqv38148W/UhzXTz47z4tNfg2SCv
	 +UnMLRGunrbo47Ygyu79//0/lltn2yuCWnm7vpRydFVDWOhB2gfm3lSQeA81apH4iekre
	 7e/C17a56r5AbluKMwXlZ7wg8ZJ2fGdg2eqPsOCX6ilSPNF4+UhNsRQRvIcdjLtnOf/Ck
	 QS2n4mk1Yhklb853UMRDnPAsQoPKl80EJxQvjjB7FLepp7T5YVCF3W5L/sDJ56RKasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkMwLl/M/s5fS7IsVoBU6pYIcd4AW0wIRPVlGA5eL+0=;
	b=X9MCLhZarGGa0fTuNyexjn9iUVXnfKtIB4hUBmwrNZr5ou/M6xNABX1PNX06xs28wjp4
	 TlD+QjZJr7FqlqEtP4SnS6vt4zmET3HCBsMC3uWaO6Xb5W4Hze2pvjt7NdFYH8SX2trVw
	 yY/PjALZd0lTjExJ7+qAXCwB9viRtmR3yOT7LGdfP1OytRgcvZOAqcOYBhGaHWI2JO/RR
	 CrJmncYQdK3I45TX8B3Ew/EM7Jmfqjso/trGAxASNnkylpnDqDNgWcfHT14mT2SD2eJHF
	 jJXvlBIN6TSsRpzNouEM3HNhTW6v56b1hXTlsAGPgpXz2eKXuYE6y9k4y4LlAtHLYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hb0H+RFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728BE606A32D;
	Wed, 16 Dec 2026 16:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hb0H+RFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E291F01565;
	Wed, 16 Dec 2026 16:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438904;
	bh=VkMwLl/M/s5fS7IsVoBU6pYIcd4AW0wIRPVlGA5eL+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hb0H+RFV6Zkk/seqdfHUCi4Np8McfdxRwjplMnVU5xzc7XTqLbQmoCzUFGq2nWGuS
	 +o3mOcO2rJIfBepC9udPDgnBxXd/pPKa291dH4Zaj6mdw56C4S6wDy4SDF/1wCkKwH
	 hanQghSbVYAKR90Ka/KMvmvoXOVQTkE+Tq1MB0ME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haipeng Lin <jimmie.lin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 507/986] pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag
Date: Wed, 16 Dec 2026 15:46:06 +0100
Message-ID: <20261216145341.156420449@linuxfoundation.org>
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


