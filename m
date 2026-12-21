Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868539;
	b=0DfdEqY8uOsxXJ6+/ejKmpvH+3s9eQDpC+SbW61LJtpUWqD5amoeA3pEEvLbT3ZSczQY
	 C0hZoojNzKSFacWn/x7c7CJVqhlIBrdEC7clD8nniVhHd1Ig2QQqF6FXb2GCZ/dkGw8KG
	 C3a+Qr9q4XXN0sQ5ElmUTfEGCPE307T61GyQqC1PGsadnw443dr8+59ntB9quAD4GmAin
	 /e7UPc7Nbz75S/qfFQXxfmlLTcZSfAgF2wkQSisFog4jP9dNwGTVnaFL0VliJnTlGPDCc
	 PcXPaPKxz4OBKvliVqMeXL+2zXwvTJijzMplntpYtUIU+DEzU4MIAve9TIinH14F2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dKyR0MU2o1NC9zrK6mY5luik7HKT4L73wiPj+iG4tms=;
	b=jPRx2tRerkVzlYYT+0k1gwTlvH81SXqf4kaCu+CdFmydnDy+HQT9+O7jYdzqjkim5Bvv
	 RUUBWmKZnPOrfwPFDB3FiWvOde1qpHj7duV0szdPrtMfMDmdIS4LDTb0dPeBh9C02x6rX
	 ObWbHTbEafd0HcGuEKbW+jG1sVWu7y6usEEG9W1M4tgoeGRsRpdu5yhqDdT6ounAQ02w6
	 DzB5vPQIuAe3ud6troBTo0QugH99F6KWCzuvJbIbA8ZgYiW5+6DOsYKHSc9czLRlTSWI1
	 XBK+bBwCWfJJr9E2EnySvGd8m6f/TCPS/aDR0yh2+bIJhir3OOK6Nc/IFO4IG8aZ6+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=17EyKMwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24170606A334;
	Mon, 21 Dec 2026 15:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=17EyKMwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F92C1F000D9;
	Mon, 21 Dec 2026 15:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868538;
	bh=dKyR0MU2o1NC9zrK6mY5luik7HKT4L73wiPj+iG4tms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=17EyKMwXxz5E/pEsDFTynJ8DGhetX56NofsSSemwwoOhkNaW0sc+mApfo4xTC//QI
	 zouU8eh5wFOtXYijc5dTrG/fapbgws13o8EjdgPRRGWy2pkxrfz3Cg882l1WA1eCo7
	 yeuOPz9BSrDhLZEIhEZYk8/OUZxMZv/o4hFuoMa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Guo Zihao <guozh23@xiaopeng.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 038/359] gpio: grgpio: reject irqmap values outside the uirqs array
Date: Mon, 21 Dec 2026 16:48:58 +0100
Message-ID: <20261221155106.898702960@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -407,13 +407,17 @@ static int grgpio_probe(struct platform_
 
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


