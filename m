Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915219;
	b=LbjasdFtMFOOMbidSiHghzUfAtyLM1Oism+FNKs8hdJ+L29gGXUT/spvAwHUvpkYymJ6
	 laCAOSKbQ9vHB7o6Y9EPYxOpJOxHB02dfETyfABHvNc++KJYJa1cb5jQj6r0/oNRcObTm
	 SOfuhlN+6eIqmshQ97M3zPzv7HpePS5x0uEB6uCdOMjo6xnOdhvZkpOdxqxvCRTp++R9t
	 THKHGltL3raE0c0Kzf3z5/z5JLeZCaP3OHqmhkYYcyI4Tc6XDmobxhR9+/smV7uDsny6c
	 Vq8XbAbTF7Z4tMYycJ74Wj3mVYKLp5H5vl3SNOnYmTuV3rrLzIwBsHPmeU8vaIr1L8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HpqF0fqCW4JyEbeABDyzQ2uRZ1f02g51uqVyyG269bY=;
	b=ceffqwFGqVGKkchucmZnvruNbq/ms4pJ1HmgrQqZywTuYeQtI+Qs/Q+5X6/nGH2DfqLc
	 t8QJN43H3EWa1GKQsUcBs8QrwuMI1hyuoE+6er5zIsn6y4UKwpEnPgiyWNTzK2OxTXtp4
	 lNpySuzrsvZgTKH2/0UFwovc1at62vTr16wq1xtBJJdlpF/p0OwsdoBkUl4Rvpj30mSfl
	 Q+7i22PBUVZr15Kbl0JzCZL9o9LQrA0NwzXypkrGbhewJDzrC13jkkYPpc+bTsVnW4mFZ
	 L/w56abzpHk1zqMk0DYTUruOY1jZMknAvEpdO4XEQCSlQxjof1oAMiqTotQG0h1ggDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pm/WzD5Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C87606A31A;
	Thu, 10 Dec 2026 15:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pm/WzD5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D081F0092B;
	Thu, 10 Dec 2026 15:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915218;
	bh=HpqF0fqCW4JyEbeABDyzQ2uRZ1f02g51uqVyyG269bY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pm/WzD5Z2MA7z8eXmina89Wr2aX27kq/+Sj2x/JwNOaUj3A6eIrf8xf7TjfXvEY+l
	 Z2O01Fr1lOGoYUIiHrm3Csx4Zk7jfcYlDo+MG7auWBatEDB9SCmdmNckePZVv4lOWs
	 P16nyG+EX931nkgM9mecfzNc4e0b1UyDVMoyROsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <clm@meta.com>,
	stable@kernel.org,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 544/592] usb: gadget: composite: pass the validated interface index
Date: Thu, 10 Dec 2026 14:40:15 +0100
Message-ID: <20261210134045.985079373@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>

commit a26bd9acee2f35f9d9d7e8772740c8c8329adecb upstream.

composite_setup() validates the low byte of wIndex as an interface
number, but passes the full 16-bit wIndex to the function's get_alt and
set_alt callbacks.  FunctionFS reverse-maps the low byte and then uses
the original callback argument to index its fixed-size cur_alt array.

Pass the decoded and validated interface number to the callbacks.  This
matches the callback contract and prevents an out-of-bounds cur_alt
access when the high byte of wIndex is nonzero.

Fixes: 2f550553e23c ("usb: gadget: f_fs: Add the missing get_alt callback")
Reported-by: Chris Mason <clm@meta.com>
Link: https://lore.kernel.org/r/3984c9bd-2ac8-424e-9390-7170fdab3c03@meta.com
Cc: stable@kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260915040947.2426239-1-qwe.aldo@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/composite.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/composite.c
+++ b/drivers/usb/gadget/composite.c
@@ -1954,7 +1954,7 @@ composite_setup(struct usb_gadget *gadge
 			break;
 
 		spin_lock(&cdev->lock);
-		value = f->set_alt(f, w_index, w_value);
+		value = f->set_alt(f, intf, w_value);
 		if (value == USB_GADGET_DELAYED_STATUS) {
 			DBG(cdev,
 			 "%s: interface %d (%s) requested delayed status\n",
@@ -1974,7 +1974,7 @@ composite_setup(struct usb_gadget *gadge
 		if (!f)
 			break;
 		/* lots of interfaces only need altsetting zero... */
-		value = f->get_alt ? f->get_alt(f, w_index) : 0;
+		value = f->get_alt ? f->get_alt(f, intf) : 0;
 		if (value < 0)
 			break;
 		*((u8 *)req->buf) = value;


