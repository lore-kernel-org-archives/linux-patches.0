Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869490;
	b=f4PgYGq1kgtacmA/x42p+ULyydz2uPMBHnTRHgJ5XDsHwx5MhXcXZ1PDHYmTavcAcjPY
	 khj5blC3n1HpQFukncZ8kSYnG5taZIt+TJ1TUTdLzDpI5zXCAQNRJH5m2XBVSeNpAylrL
	 0k0b8ps1tBKLa2zpJOPkzfl4ku2bzxOBZeFM1OmMlOqARU+Ls5SjwYca4XBcMblq07kvK
	 dWoRqtHNmATUFHd+bN0Ek9EvN7nizwm8kin3iFghbEsxRtedGZcSj/MeiMPzsecWgU1ak
	 tyCNLoYQQsjoRYJ5YcSqAqVlknaYGYufDBwJOYrAg2EwZWj2jwpzXa85aWrp/V/dlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ly4EMLRbldqA0u2TjNvNGSNTIHBI1IZNl3uCDlbAB7s=;
	b=qNkkylbZqZr2Di793g6X/22fzimex7QttMnb+iUway4bDE90qvA3EjnauQ8uuAuqUI14
	 JzTILY2k4eTx/TVDQUThGBKapDKfSOKHV1QL9CZRNobURGhOYLlq1nmC/sTWiFZOhpnTV
	 9SbUE1qm/BeGaK4FI4XJJKpD6wSEvjp/ki+92dqG5T0i/IK5uEMQmDqjIEcrJz75qqSgI
	 GN3FFObumsOYQEPF9ANtv4lun3GmMladSw2WMJy5kR3G2FxF7OqtW9VDYHmeESp1rCl9b
	 GRyKFiuKzntiUNcp95y4XSrROhMzzji6s029TF4kWG3kLvZ2Z5xqqthE2J+5I7H7vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J4yFgWze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E61606A31A;
	Mon, 21 Dec 2026 16:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J4yFgWze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7571F000D9;
	Mon, 21 Dec 2026 16:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869490;
	bh=ly4EMLRbldqA0u2TjNvNGSNTIHBI1IZNl3uCDlbAB7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J4yFgWze8SfalT1kYs+PZB1d3U6eu6PTRoujIQ66K7pLujHoc+rXkisUcQQQsQ0UU
	 AVHyp+i6NdaFD9r/R0KAyFRdK2R/MUPzniQdvavwhibIQ9H+8hUVFxOeWDDaljIebA
	 g8QccC/2x9ce5YoVGBWEMFB8Vc2bRO/DbiewVijI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Guo Zihao <guozh23@xiaopeng.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 030/336] gpio: grgpio: reject irqmap values outside the uirqs array
Date: Mon, 21 Dec 2026 16:49:31 +0100
Message-ID: <20261221155104.021154239@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Guo Zihao <guozh23@xiaopeng.com>

commit d001dd2545e790e3c193cd96899c611b7ac3ed53 upstream.

grgpio_probe() takes the index of the underlying irq that serves a line
from the irqmap property and stores it in lirq->index, which is used to
index priv->uirqs[].  The previous patch made sure that the property is
long enough to be read; this one bounds the values themselves.

	for (i = 0; i < gc->ngpio; i++) {
		lirq = &priv->lirqs[i];
		lirq->index = irqmap[i];

		if (lirq->index < 0)
			continue;

		ret = platform_get_irq(ofdev, lirq->index);
		if (ret <= 0)
			continue;

		priv->uirqs[lirq->index].uirq = ret;
		atomic_set(&priv->uirqs[lirq->index].refcnt, 0);
	}

uirqs[] holds GRGPIO_MAX_NGPIO (32) entries and the property value is
not bounded.  A value between 32 and 127 passes the "no irq" test and
both assignments write past the end of the array.  grgpio_irq_map(),
which a consumer reaches through gpiod_to_irq(), takes the address of
priv->uirqs[index] as well, so such a value hands it a pointer outside
the array.

A value of 0x100 fails in a different way: lirq->index is an s8, so the
store truncates it to 0 and the line silently moves to the first
underlying irq.

Ignore the values that do not name one of the underlying irqs, and leave
those lines without an irq.

A userspace copy of the probe, given irqmap = <100> for a chip with 32
lines and a platform with interrupt entries to match, is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  WRITE of size 1

uirqs[100] sits 800 bytes into the 256-byte array, and the same input
makes no access outside it once the values are checked.

Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Link: https://patch.msgid.link/20261215121136.1731486-2-guozh23@xiaopeng.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-grgpio.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -416,13 +416,17 @@ static int grgpio_probe(struct platform_
 
 		for (i = 0; i < gc->ngpio; i++) {
 			struct grgpio_lirq *lirq;
+			int index;
 			int ret;
 
 			lirq = &priv->lirqs[i];
-			lirq->index = irqmap[i];
-
-			if (lirq->index < 0)
+			index = irqmap[i];
+			if (index < 0 || index >= GRGPIO_MAX_NGPIO) {
+				lirq->index = -1;
 				continue;
+			}
+
+			lirq->index = index;
 
 			ret = platform_get_irq(ofdev, lirq->index);
 			if (ret <= 0) {


