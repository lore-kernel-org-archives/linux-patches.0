Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445024;
	b=iebVb4CdgQaObjaVmJ6KGPOIpH5GC/y8LePjvD9pOZNrcz5lhqcpIMJwCqC35h+xmvF/
	 hzIfaZTzFAO+nsxKJlmBt8aZ3to+soTe5+FAmsTZgWUHhw58cAX1fu3ElKRkhEwwY45Cy
	 qb7HsbJcuDRKZ0WHF0XfUF0ZgOOFC8DYmt/uQ5xtkr9AzKH1Tlvf7krdzGvaGRQDgnrLJ
	 3zN4LUdQVyYWxTyRLQhu97L3EcXVzPs2YumX0uTb2ui0k2pSuKumjF0q1dUNxWIOS08Nl
	 7V7+M/OoXEcURgHlE62yyr8HNQ2REITKh7xMPncLNHAkZHRlrqmdr+kIUotWTb8QaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WB1nJ+Ah9ueORWiLCjKlekp0ZH9tp4yfHpZ+RkuEvuo=;
	b=vjmyEMQGPe8JoAic+Qeg6RSztjxUVlm/40ejLoPZ56gyGM8mjvKYhPhl8aUXcj1W00vF
	 qtsvXO60VhMrHGUlg44+RoeiOsM3XqZqtoEmIlrPWukJG2VGgz2Evcut3J9luWUqoEGPR
	 cQaO13T3ZdZNKV6XNkS9ymo8Oabn/T0Wx3yZf35XXaCX+hrmVm14y67aE3m2S/Ut5xa1/
	 aBvLS1J/pYHrHTLnriJGXGycYZeGuiO1YYAbrv+htYaGzeu0rRwOP9Yja7EyUhjs0UmHc
	 YIbCYeBp30KdsLfxSHemT+Kgr2BX3bNAnxKFOpd5LN5KOTbSPfnC4eXAFvq5+OQT2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yizV2jNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEF3606A6A6;
	Wed, 16 Dec 2026 18:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yizV2jNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FA5C1F01568;
	Wed, 16 Dec 2026 18:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445024;
	bh=WB1nJ+Ah9ueORWiLCjKlekp0ZH9tp4yfHpZ+RkuEvuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yizV2jNRn2jo40m+/lVZAaT/KqTngidB+jb0fZkQl62v3Drdx5x6QG/eCPQMrKwaZ
	 hNW6MMaHhsHGq/Om1u+e2dcNi5ufKjLswzqwEC5zV+Uuyw9aIr9mN4VaZxv9/M6LIH
	 e5VvOrwVX96REuRV/NzT3eCkcfcwM5nPS1OzDnC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haipeng Lin <jimmie.lin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 315/540] pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag
Date: Wed, 16 Dec 2026 15:49:32 +0100
Message-ID: <20261216145254.956066001@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1608,6 +1608,7 @@ static struct msm_pinctrl_soc_data sc818
 	.ngpios = 191,
 	.wakeirq_map = sc8180x_pdc_map,
 	.nwakeirq_map = ARRAY_SIZE(sc8180x_pdc_map),
+	.wakeirq_dual_edge_errata = true,
 };
 
 static const struct msm_pinctrl_soc_data sc8180x_acpi_pinctrl = {


