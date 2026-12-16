Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441499;
	b=jPsQL+evqIxKhnaTufVCx+sz0i07uDz+BBOgO61OwkZH8CMiw9KFl4/vFTNFI/Ym7kIC
	 kPm1iUb0oKGnPQZSNDamOt77vPHN/B+1odZHC9mMkn1M9J0TXwCtK129O4PkxQmkazOql
	 hpkRunh3Fq7MpmTx0FOE9B20OUneiwvwnBxWz7rLA9tNpWDyTq1/Tedd0/mjzq5cBD13p
	 /8lcMVGXanebrkcVvplL7vr+7XGAHsWdJzT3vcRWHq+976j/fmJC86modETQcUfGeKJkj
	 8Vg4a1W9wWq+MvrYaQlq84rjJi0BHNKhMwwC1pMxKLZLiw8Dx6Yllcdp6Qtgr1G4LwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+bn7Nla7iizsXhzrh0IhHjBIG9Fu27B/rJ5zlBIrSA=;
	b=3JsTq/zbDoskBpGCGt5LhxoMd1qCsG/6cijq28oOemksld/9UXeUZEZaMm+pWER4Uhgg
	 vnuJLt3qw7TiPLzo9sLc0dmzwF5i0ZtYepRHaJoPH5cUF31jDK7E3z+3vAo97kg9zwbI/
	 yUGOhY0x8ugZVyxNMxqDCIHM5f82+OsyGZNWwpkIuOmZJovl+j5ruuj90juNrw5A/eOL1
	 0QYPzQq2P3xr2GODtWJ+oa5BOsPXS30DNPoFw+bcQCNHbuNCxMVjDJjsc2xjs+pJKArSE
	 lznoCn//+wpwDjv3/I9QYd5JxV+YA410PLSZFFL9RFtYhKoAPfm/b+1zzolgmhyuRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYm+zZxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92711606A31D;
	Wed, 16 Dec 2026 17:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYm+zZxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E653D1F00936;
	Wed, 16 Dec 2026 17:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441499;
	bh=J+bn7Nla7iizsXhzrh0IhHjBIG9Fu27B/rJ5zlBIrSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NYm+zZxcEEphDvfxB13Mpah4fiWHNE8PVPo748+poy5JNFk7fo76YIGxv7O8ZuNoq
	 KXgNSRkVNrjNbfOLYEtBrOeYAS56LIrLX/Wo6MntaJxfpmX5OZfTlES/fAgonmbU6o
	 DH2E6GmRVjLGlDUAqVAs0/RKCl/u/WzRmoXtawbU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haipeng Lin <jimmie.lin@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 446/747] pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag
Date: Wed, 16 Dec 2026 15:48:36 +0100
Message-ID: <20261216145318.150457638@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


