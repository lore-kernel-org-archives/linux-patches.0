Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869463;
	b=Q7IQ0Y+T9SGxWb3rfwJ2u/A/+DUHTgIPcHk6w9HQ/Lc7puaL8AHOwOyxdEalwRqjinbp
	 +e63A8rkf4ksIN3jZpnDwg0WIupe+HAn4/VOInAgM8bYs4bi4GRIKzyecY7Uits8MEIvk
	 Sbx2lc4N2jtcPYkDwhGTiCgoCHDpn49DIow0kYvwxoTNPoMGPvKYTo+/lvPiuW94dFQgl
	 ceOMGtImDkb9hRuW1XzZGiMja7nUk5lkljvuoTUncKlM8VTfasyaJEAdDHFgqURV5lobH
	 dlsyCw6dEbl9VD0wFx6i0OMIby8oCeBCTLsXgXMuo1JtnD6jKGhgUvWuYNC7geIwbVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C53LSyJVBVqw1rwhj9yMWZ/ybUQh652Am6Kj8TFIqig=;
	b=maceX+ih/Qcb3jySorapQOC7vV+ZKMwXO6iMY/Zp4TajYosqmCXmk3tOM4xwhZTTBuUs
	 a8fh8rWyfG/wme6+bK9mARXUc2OMVxM7XRFo7IdavthZANRgzvSdJPOJjeRcUnqDvixYL
	 ETsDVtUPbxAxs5HxN2sVbjsdEe8TJXCyPLmly9RWRMigWVeQxa++OfVDByggtlCevEeWr
	 0H88Ixcn93Or3JhQc+Xtqvz8qrdx87L5uY9X70zP5DNTGEqXU6LplJmavZ8QT30MMDfcU
	 43VN6aLkErMA1f4/MUb2Tp12kYvDVWDZBmK9NJKRxz6Lf8B+FjiawAV/Ud0ND5KhA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XGRNOuBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2836F606A31A;
	Mon, 21 Dec 2026 16:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XGRNOuBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D501F000D9;
	Mon, 21 Dec 2026 16:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869463;
	bh=C53LSyJVBVqw1rwhj9yMWZ/ybUQh652Am6Kj8TFIqig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XGRNOuBtkenWGRNUqRVDA2YGvm673MyPx4M32D0bqlvaPykhAEXS1h6cZmiG6LBi4
	 KQEuxOTHFaVkmaEP+Cj75jEAgAfDcdjUSzVDJrYNcB1EkwU6z1x2aGX1ikbadZF/mO
	 X3qiioqDAtr2gocx9IX2E/TSG2s/6XW0cKC5v0AA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Guo Zihao <guozh23@xiaopeng.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 029/336] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Mon, 21 Dec 2026 16:49:30 +0100
Message-ID: <20261221155103.998867617@linuxfoundation.org>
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

commit 1538059fcfef8b81de9595a6171172b83b818ffa upstream.

grgpio_probe() reads the irqmap property and checks its length against the
lines of the chip:

	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
	if (irqmap) {
		if (size < gc->ngpio) {

size is the length of the property in bytes, while ngpio counts entries,
and each entry is 32 bit wide.  A property that holds at least one byte
per line but fewer than four passes the check, and the loop that follows
reads irqmap[i] for every line, past the end of the property.  The values
read this way are used as interrupt indices.

Compare the property length against the size the entries occupy.

A userspace copy of the probe, given an eight-byte irqmap property for a
chip with eight lines, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 8-byte region

Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Link: https://patch.msgid.link/20261215121136.1731486-1-guozh23@xiaopeng.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-grgpio.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -396,12 +396,11 @@ static int grgpio_probe(struct platform_
 	 */
 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
 	if (irqmap) {
-		if (size < gc->ngpio) {
-			dev_err(dev,
-				"irqmap shorter than ngpio (%d < %d)\n",
-				size, gc->ngpio);
-			return -EINVAL;
-		}
+		if (size < gc->ngpio * (int)sizeof(*irqmap))
+			return dev_err_probe(dev, -EINVAL,
+					     "irqmap shorter than ngpio (%d < %d)\n",
+					     size,
+					     gc->ngpio * (int)sizeof(*irqmap));
 
 		priv->domain = irq_domain_create_linear(dev_fwnode(&ofdev->dev), gc->ngpio,
 							&grgpio_irq_domain_ops, priv);


