Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916796;
	b=gM4ziwOe2NK40WDnMnBB1Go79OyL7M3Rf1DOibT+8oUrXJtKrQLixIEsYQ+yJoP8+XHT
	 Zy0EpH+EMhkgXIA04cwIldv1EoitSkIt4QX4lOIFXqdi2lxCoxBJVNV64HBwgEVZPTz+s
	 oOgSCmTnjm1wGyGvFI6/kLRtEpW301dBfDRI/H+nqMtBSiziJiDF/dVlVSQfQoCOGIszc
	 NcK+imNYu4phiRY4UFALRRNS2Aj+byqckSKtUjSTpF3tLJ85x0sVwA3TKe5esvEpkBB5c
	 CB5MEGGEwQOUhwZLqRpxBek8LTbzG8WHkYTQ00SL5ym76XndXZUtzXsShd8pwNTpZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D/lXViDj0RUGJLt0kNkjBJEiEbIM1UgDZdPXNw2WjvM=;
	b=f2i1Aygy4qdcHSRFEQVSuUd8/rsd+uQfUQGqk4B5m2E2wq53sAGyO1VufxVHlz5uoSoL
	 D2QTNXFIHjoRqOm68cS5hFzijcJHXC8QS6h/byCTiTEPBhw82g5keDByEW/8ozpiB/QrK
	 mAY4Omm2zvU0jTAzyrsabRcfeYBJ3O+AzwiqV1kwfrU1rE3pPkNQ3xjxT9/LZAgBDFkCw
	 0EHjIuAf0ZU+EVKjJdAJD9dHIJ2oDjy/8PTxv0B6r/xQaQody+K/ZUJGB+ItoeVKZMrN1
	 /2rO3TJUDrGd6grNUM2EbXHeZMjL9eIzebrJyY81vrlZ2a0e798pFvZuEy8/ikKCILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTcdvXGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7530606A31D;
	Thu, 10 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTcdvXGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472321F0092B;
	Thu, 10 Dec 2026 15:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916795;
	bh=D/lXViDj0RUGJLt0kNkjBJEiEbIM1UgDZdPXNw2WjvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTcdvXGXlgOIvyrmnbF74CX9zh7L95pxfyVTRr5qprDI/c+/LWRvyrGSvgxf8nyY5
	 GpmWDbyJaLKNUfxXauOWgpHvotXIcT9is7Wq06dxuW9gAIoN5zz/qrSBiGjls93Jqx
	 XUau3HFlwEVXHS18X38Se53db0fAfEZMcdwtXwe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.6 502/502] Revert "USB: cdc-acm: refuse writes after disconnect"
Date: Thu, 10 Dec 2026 14:40:50 +0100
Message-ID: <20261210134036.428629375@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

commit 35b44c7f0c7ac06c53c8e7a70cb57a7ca000b88c upstream.

This reverts commit b92566b2648c5661a571f693336dba7a32d5dc3b.

It's not the correct fix.

Reported-by: Johan Hovold <johan@kernel.org>
Link: https://lore.kernel.org/r/awAtdlEpSLc1ges1@hovoldconsulting.com
Fixes: b92566b2648c ("USB: cdc-acm: refuse writes after disconnect")
Cc: William A. Kennington III <william@wkennington.com>
Cc: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |   18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -762,7 +762,6 @@ static void acm_port_destruct(struct tty
 	if (acm->minor != ACM_MINOR_INVALID)
 		acm_release_minor(acm);
 	usb_put_intf(acm->control);
-	usb_put_intf(acm->data);
 	kfree(acm->country_codes);
 	kfree(acm);
 }
@@ -849,11 +848,6 @@ static ssize_t acm_tty_write(struct tty_
 	dev_vdbg(&acm->data->dev, "%zu bytes from tty layer\n", count);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
-	if (acm->disconnected) {
-		spin_unlock_irqrestore(&acm->write_lock, flags);
-		return -ENODEV;
-	}
-
 	wbn = acm_wb_alloc(acm);
 	if (wbn < 0) {
 		spin_unlock_irqrestore(&acm->write_lock, flags);
@@ -861,6 +855,12 @@ static ssize_t acm_tty_write(struct tty_
 	}
 	wb = &acm->wb[wbn];
 
+	if (!acm->dev) {
+		wb->use = false;
+		spin_unlock_irqrestore(&acm->write_lock, flags);
+		return -ENODEV;
+	}
+
 	count = (count > acm->writesize) ? acm->writesize : count;
 	dev_vdbg(&acm->data->dev, "writing %zu bytes\n", count);
 	memcpy(wb->buf, buf, count);
@@ -890,9 +890,6 @@ static ssize_t acm_tty_write(struct tty_
 static unsigned int acm_tty_write_room(struct tty_struct *tty)
 {
 	struct acm *acm = tty->driver_data;
-
-	if (acm->disconnected)
-		return 0;
 	/*
 	 * Do not let the line discipline to know that we have a reserve,
 	 * or it might get too enthusiastic.
@@ -1403,7 +1400,6 @@ made_compressed_probe:
 	acm->data = data_interface;
 
 	usb_get_intf(acm->control); /* undone in destruct() */
-	usb_get_intf(acm->data);
 
 	minor = acm_alloc_minor(acm);
 	if (minor < 0) {
@@ -1631,9 +1627,7 @@ static void acm_disconnect(struct usb_in
 	if (!acm)
 		return;
 
-	spin_lock_irq(&acm->write_lock);
 	acm->disconnected = true;
-	spin_unlock_irq(&acm->write_lock);
 	/*
 	 * there is a circular dependency. acm_softint() can resubmit
 	 * the URBs in error handling so we need to block any


