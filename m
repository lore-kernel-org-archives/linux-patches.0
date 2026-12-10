Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915345;
	b=iXK7gYDY1uZX9gE/2jCwReNypH7Zldi/vM7krQ/MPza/7BNKJLg2rfxMDJmeW0f7PrKB
	 /vDxpZ2XiB0nz2d0xNIBe5phscmpehCz2806/TgBsbrVFj5I38kBUV61qzrXbvt6Oomfu
	 tErOM2BMvHNr7AMUKR2UoLT9ikLgGizXb9gxcI1Tv+sG6QpX//Sv/ZkUrNC8S+pPLhmmf
	 rZw+9T7r6IlrXVQ4BKb/GSoG+9apC9vjZ7P8PTyrtq7qqubt/ujhHjSnzVXGc1i360/tT
	 zxNB04rTEbKN1luQlSjfU9anJ8vgik3F36EWJ3ui+GNp0Y+EYBOrL3vcA649lfWNWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uYGePp7+2d7zr04OO4aGAqAtx7lrhBmmFi2XZhTI9mA=;
	b=CVT5rZL3S7gIM2080FupoPTrAAOg6kDa3fCl3lR7EXzGc5wWL5qOzKb0uwjE7mc3h+nz
	 sTrOCoMZhyWv2XNdQcQXKIFZdNgf+52+9ULIFdoo3SY3+03Np4SjuvPNiWeW9BQCdTOIP
	 ii82QPWGzPX3FwYrwKRoTb68mHJIy1M21tn8p6E/maPPayQqprYGpaec6ibGD+ND2JS2H
	 sKzP2ez77IqJN/0vBanJ6dnydEgHQGMxvgR/pT3N7ZQFgdJ5dmrMyxexUy+qA/1rMxIT/
	 j0jnLgvNujIKpq77Ch00uwXuxFzJBSzAOUyu7SOCbVTvbnVmFKLUf7kTsso4LbCUj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AXJlgLib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBA3606A31A;
	Thu, 10 Dec 2026 15:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AXJlgLib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686131F00A17;
	Thu, 10 Dec 2026 15:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915345;
	bh=uYGePp7+2d7zr04OO4aGAqAtx7lrhBmmFi2XZhTI9mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AXJlgLibcGGHNe/PYzq9AU/Gewbkt/QY+u8mNJwo/2dGixaRFN8IUA+eMO9SZNTLw
	 I7fAdpMbxruozr7+ekAroYc/drr+IHgFYDRVusW3ZgM/EYbV0C0KWz9O6QgJL5KXGg
	 f/P0BRzRqGDcvs2qv5cZa3RHEM2anaS8Vt3UQrQM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.12 589/592] Revert "USB: cdc-acm: refuse writes after disconnect"
Date: Thu, 10 Dec 2026 14:41:00 +0100
Message-ID: <20261210134047.076780665@linuxfoundation.org>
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


