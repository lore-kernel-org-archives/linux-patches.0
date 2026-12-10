Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911560;
	b=3yQ6fdJgs/2o1Erd8E0Dz4VYBnOqW/bE1oK9g1AQS0WOAdY5hEVF8vAjXp8/RJGPmygS
	 yeb7rnJ/zAfn4V3nvss9e1CJJjK9KSAPMA/pDhh146gsMWC4SL/cGxjR/cYBjOi/4iPTU
	 +Ks2i9SGPHRKNKR48qT4Ygd6F+4CIzceplrVMf26gLJmjRjS7LIzdkn147knApQr4MTru
	 PRA8henXADKLbLrFb90HnwYZdqXSLYQlVaZOO+/oJCEQYMvvHpzM7bSrd239i8ssGkhdQ
	 stjwzLhDHAquyCLAVIOLnE4hH/hAviVqsR0lLDWmQAUr6F3sA+JGyRGPWGrvgKaTYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5VE2QCrWdA2clZOinyZavk3LRXfcjoPFRaRvZ2vOwY=;
	b=ssa+vTC42Z5wkw15dG6e2sG/ESHiH/UnwPYjXkSbQtqePwX55Sbtu3hqHN6X5ANvDWBd
	 5zYSpOUYsRkLTgkvDGy3nq+bzY3BgUfEtetHGufjSVjrkMPgaYvskb4Aky+GKWZ0RnYyi
	 xkud2GNVrVuWJmUeEZXzL7M92Fr7kwcxos3QGg3yj8TpbX6l5Mlv9aLprHsBALSZ/LBrI
	 c7wJ3hXM1c+/S9ueacVuuefdgJYQVqsyJvbND77SH7nFke7cPI1gBqEu7u6oIboHHsXfW
	 fw4CjZxWOjTS3paK5jsVE4vANasjT4IYEPx1prjwTr9b+3P6xCsgSGOoT6mq5LCYwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S85iVT+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8C1606A329;
	Thu, 10 Dec 2026 14:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S85iVT+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09A01F00A20;
	Thu, 10 Dec 2026 14:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911560;
	bh=q5VE2QCrWdA2clZOinyZavk3LRXfcjoPFRaRvZ2vOwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S85iVT+5shakrGy5M7R8kqEJXJLqWHMYKLy/tCnqI0KeCfGIzRv7NBZr5OsyHbobo
	 72+ZxQ1A9yR65cacOqPHbvJLEYtFevmPJmXH51kFmv0nRJObxVRBQwIbRN7uUjR892
	 zBDA4m35CysxfxGm/XR3aKg0EiKYu1XuzRyrb3sc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 7.3 509/509] Revert "USB: cdc-acm: refuse writes after disconnect"
Date: Thu, 10 Dec 2026 14:40:56 +0100
Message-ID: <20261210134036.852143038@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


