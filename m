Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435157;
	b=wfWfGSNNLna7NZ/WtwoTUfLwlMvNIDb/S133W0arj40t9fJQyCJdlAGNmwdZ2QqVEEen
	 EwziW4IPVzQH7aEwFmWz6mzfjJUtU4+ZitycZPsThlTnS3J5RzmMAGWNT5PxZbuxkt8Gj
	 MHXcRQcDN5PXwnpjuDNQZo/JfunF669PvTWTY3DkDaNq0C0qCnevPmE/qmyjDCYxKg/iG
	 FN5n2cIt+QpTLhcFbb/hUSrCZqJEnWFim5nHyHgCGavA1/HoI18+7IkuE2GH9a1/9Goll
	 cXdonlWlGW3j5EfN7ZCH866XF0QuwEa5Am+agEhbfHL0i8qL4Pm5v+wOpCKlQ0Px3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DmBGm5BjvYBfN6XfmUXjllnTcfcy7wSX0P/XsmorOcI=;
	b=mr7Q6Y04ECOWsgJ20ISBOkFiwrNE32frezl0T7IM7xTX72CrUJQw7R8Y5kOCkL+LWz1W
	 QNJt26o5PuX4kH2iP665Idy/ZKS2Pq4eamrRweKMtpQbO27Qt7tjt5Llrj6Ip/AuTO7P2
	 GGH2KRvgDtSYtIUKWsoKNH4Dwo1WFTduqfNwiG2QE9TugM3+vIwPj2CtIdSOqJ/DI8565
	 RA9hIXF1oOho4JNjz34cfuyxOoParcdWbA7zX0UCe66FM378/RHg2XfeKP7gWvtH7jry6
	 hD6QKBwfqF/QTnaaw3E+TkhlrbPcAVbwD22d/kPXvGV+GojMt7+DI17rdrt1xGglygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aNR/S4Bw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912C4606A31D;
	Wed, 16 Dec 2026 15:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aNR/S4Bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B973F1F00936;
	Wed, 16 Dec 2026 15:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435157;
	bh=DmBGm5BjvYBfN6XfmUXjllnTcfcy7wSX0P/XsmorOcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aNR/S4BwrksekFgjJj707pGW5N2E0X2GN8MTiE+HfjLfEr8miwXfS5y4sSdjvyQvx
	 FJbaZa+SElJwd2KEvX/qRF4kY7SYaD6bdIMJkW64V85Wju7pRzATkMfvzmVKOLTvpu
	 WDZJtVthCHw/Ea+az0b5C+8jtI3gPxA7+M87TmU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haipeng Lin <jimmie.lin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0600/1124] pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag
Date: Wed, 16 Dec 2026 15:45:41 +0100
Message-ID: <20261216145357.643149141@linuxfoundation.org>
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
@@ -1597,6 +1597,7 @@ static struct msm_pinctrl_soc_data sc818
 	.ngpios = 191,
 	.wakeirq_map = sc8180x_pdc_map,
 	.nwakeirq_map = ARRAY_SIZE(sc8180x_pdc_map),
+	.wakeirq_dual_edge_errata = true,
 };
 
 static const struct msm_pinctrl_soc_data sc8180x_acpi_pinctrl = {


