Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445284;
	b=lJjOCQh5hC5UJHPtgYMo/IxGbDadEV7dEbmwNYAdjHD0TIFY+YXvZaVBrVhiQj96fRGR
	 0aYME3tQjWDSTZhfESHNQ3hKSow9K9/9n/kY/56CRU4HfaT6cwbPNZu6KNl1UNF+BUMeQ
	 FbvlsXCPza2VvdYOnl9lOSk7sazX3TjnItSL6h3y/gG/YSnZjb1XQ8qTaQMMmXhk0uOY4
	 0SbsA+vf1keQS6zbtnslvrVmE6sG7F39s65vM7Eq9g97WxJClRb7iHa3G6/W6TamYc+MV
	 Qe2UTqQ7voHEm4IAzo0sE1oa3puP8MOVXEYLZmtO0lqqgKKxZs90YjdvvOaUwHzlOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=joYACDVl6HKM4Rm7DbuFnHbNXdvJMHgtGjv6gF1R77s=;
	b=STbcaCzidwhMs+cEJxHA7ROo7bK64dfNR8RO1iWOpob9BthpXEsGpm/y4NKiUd1F2nqv
	 ZqwR6OJ3NEk8QA1saD/AkkqhG5jbFDYS+s8H/wK2D4prLFdBxsIC39njebn2T+BWktsTv
	 l7Lh3NCWzZo6H8+qo805o6ZWRIM4sIUmNdaoQHdiwrutWiJRANUK4hn0CVpcbKF6l88e4
	 DfwseMAYj9xXmAqPGBZBNVrvDC2DKG2SCXG/X7KHxjtMaxGieF2/t/ye6PO7p8tc3aXt/
	 Cwmka0rtvP3iheJaFtoV7edOk0KEkAGvvz/a6fJ6nn8MzfWXXHd3hVl9lQxeuAfYpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Me/Wn+5x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A5C606A31D;
	Wed, 16 Dec 2026 18:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Me/Wn+5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889051F01562;
	Wed, 16 Dec 2026 18:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445284;
	bh=joYACDVl6HKM4Rm7DbuFnHbNXdvJMHgtGjv6gF1R77s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Me/Wn+5xKMlLx/ndiMLEiavLs06qXyF0f4i0UG7sBWFYLZKHDYNtivPW3pTld2WXz
	 ENU0XwEsZ1uYqVRUJWXSqyuCoPVkR6v0Nr1vYks7/FiGl6lEw2ImPiVZl/9AC9xVZO
	 9q9ZBWuHeKz9bGgpdrlx5QW2EjMZRuKPr38HoD9I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Subject: [PATCH 6.1 403/540] usb: musb: Disable the D+ pullup during system suspend
Date: Wed, 16 Dec 2026 15:51:00 +0100
Message-ID: <20261216145257.438111057@linuxfoundation.org>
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

From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

commit 37f9e28baa834d488095c7676c617dfa509c0bd0 upstream.

When musb_suspend() clears DEVCTL, the host sees a disconnect. But VBUS
is still there, so the controller can start a new session on its own
and, with SOFTCONN still set, pull D+ up again while its interrupts are
masked. The host then fails to enumerate the gadget ("unable to
enumerate USB device") and gives up, and nothing at resume makes it try
again. On a T113-S3 board the gadget link never survived an s2idle
cycle.

Clear SOFTCONN once the context is saved; musb_restore_context() puts
it back on resume. This is what the FIXME asked for, as USB can't wake
us in time with the interrupts masked. Platforms that power the PHY off
during suspend, like the AM335x, never showed the problem: D+ drops
with the PHY.

Fixes: 6fc6f4b87cb3 ("usb: musb: Disable interrupts on suspend, enable them on resume")
Cc: stable@kernel.org
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Link: https://patch.msgid.link/20261008155402.66266-1-tien.nguyenminh@embeddedlinux.blog
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/musb/musb_core.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/drivers/usb/musb/musb_core.c
+++ b/drivers/usb/musb/musb_core.c
@@ -2844,18 +2844,26 @@ static int musb_suspend(struct device *d
 
 	spin_lock_irqsave(&musb->lock, flags);
 
+	musb_save_context(musb);
+
 	if (is_peripheral_active(musb)) {
-		/* FIXME force disconnect unless we know USB will wake
-		 * the system up quickly enough to respond ...
+		/*
+		 * We can't answer a host with the interrupts off, so disable
+		 * the D+ pullup. musb_restore_context() puts back the state
+		 * saved above. Where the PHY is powered off during suspend
+		 * (AM335x, for one), D+ drops anyway; where it stays powered,
+		 * as on sunxi, the host would see a device that can't answer.
 		 */
+		u8 power = musb_readb(musb->mregs, MUSB_POWER);
+
+		musb_writeb(musb->mregs, MUSB_POWER,
+			    power & ~MUSB_POWER_SOFTCONN);
 	} else if (is_host_active(musb)) {
 		/* we know all the children are suspended; sometimes
 		 * they will even be wakeup-enabled.
 		 */
 	}
 
-	musb_save_context(musb);
-
 	spin_unlock_irqrestore(&musb->lock, flags);
 	return 0;
 }


