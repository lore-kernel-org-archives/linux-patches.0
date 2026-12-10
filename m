Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918056;
	b=VSxOGx5FOfz1aDSwT9E54M6+ynnYTsedld5R03bNf1hAVODR2HOUv53KwYrsOwlfuQZw
	 wOKnNoO3j0DGa5uIZgWw+OZ+Gpva4uU6yAaaMpsh0ObSwlRQjZnNkIUs4oRl77PTorq/S
	 f7Idxl6eg9F7Q5BN4hf/eZg0DGdxejiZrOabJmiAAdVjF+HqVyIAbFyOavbmTa4Qj5fNA
	 CVJANxLJ1Z8eU/4KK72gTF68enR086FSYggN8J7SxZWTOGJaYXAz5gqKnRvo3PyyR7txQ
	 sCNCrISy+nk3CBvYF5OIfsQsexESLXB0f4e3sm1BJHCUJVjnt4dh+gqM292cky9Ci9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nccftjwkGubWegeDubyD5IpRiKDglfGVtNeogTxhsPY=;
	b=sbDfVrBX76cbXmO9lkC9DcNwrPyhwaAjRWQcG7BsiTI54+xIJ7phLIziEbIhuIpMg0bT
	 Hu4doIxaVDe6VZrCdKJoIxnwE9AWGHnyKLhMbOziuJjCjM6UMLnVzq1fbsvIzjrFNXKPE
	 pp1zuUmB0xjMScHD2ryCXyeNXHSRFT0BBrVjNQfdcqf8bGzyaX4bUGYC6ru+aYXaglarw
	 9zQOaTwWEuNpSIfGhi02PNSKU/hJPlwJDC6sZfschBHgCYBV9hCGd+b3biLp5/c44uaeA
	 HAlsJ89RcTPFR/HunbCMITmsWaabhpfTl1sa3F/huMnJJx28kXElZmjvTVg94y1G1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krrEKWJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F66B606A31A;
	Thu, 10 Dec 2026 15:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krrEKWJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74171F00A04;
	Thu, 10 Dec 2026 15:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918056;
	bh=nccftjwkGubWegeDubyD5IpRiKDglfGVtNeogTxhsPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=krrEKWJv5gsBqzuv5UaQxR8I4gNED9vAxeQts1VdkwAScrcx4KMNUKt5wSIrqICS6
	 c6OW7WeirvR7Y0i6OBlCemfp1yAEDXTBTh0T/pCja0AzWz8IGznrwjEJveE6RCLOR8
	 6mIBRtsZJar/OLDcN7WPrTOGwLACk8Me0AEFdHT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.1 442/443] Revert "USB: cdc-acm: refuse writes after disconnect"
Date: Thu, 10 Dec 2026 14:40:45 +0100
Message-ID: <20261210134031.819693504@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -745,7 +745,6 @@ static void acm_port_destruct(struct tty
 	if (acm->minor != ACM_MINOR_INVALID)
 		acm_release_minor(acm);
 	usb_put_intf(acm->control);
-	usb_put_intf(acm->data);
 	kfree(acm->country_codes);
 	kfree(acm);
 }
@@ -831,11 +830,6 @@ static int acm_tty_write(struct tty_stru
 	dev_vdbg(&acm->data->dev, "%d bytes from tty layer\n", count);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
-	if (acm->disconnected) {
-		spin_unlock_irqrestore(&acm->write_lock, flags);
-		return -ENODEV;
-	}
-
 	wbn = acm_wb_alloc(acm);
 	if (wbn < 0) {
 		spin_unlock_irqrestore(&acm->write_lock, flags);
@@ -843,6 +837,12 @@ static int acm_tty_write(struct tty_stru
 	}
 	wb = &acm->wb[wbn];
 
+	if (!acm->dev) {
+		wb->use = false;
+		spin_unlock_irqrestore(&acm->write_lock, flags);
+		return -ENODEV;
+	}
+
 	count = (count > acm->writesize) ? acm->writesize : count;
 	dev_vdbg(&acm->data->dev, "writing %d bytes\n", count);
 	memcpy(wb->buf, buf, count);
@@ -872,9 +872,6 @@ static int acm_tty_write(struct tty_stru
 static unsigned int acm_tty_write_room(struct tty_struct *tty)
 {
 	struct acm *acm = tty->driver_data;
-
-	if (acm->disconnected)
-		return 0;
 	/*
 	 * Do not let the line discipline to know that we have a reserve,
 	 * or it might get too enthusiastic.
@@ -1372,7 +1369,6 @@ made_compressed_probe:
 	acm->data = data_interface;
 
 	usb_get_intf(acm->control); /* undone in destruct() */
-	usb_get_intf(acm->data);
 
 	minor = acm_alloc_minor(acm);
 	if (minor < 0) {
@@ -1600,9 +1596,7 @@ static void acm_disconnect(struct usb_in
 	if (!acm)
 		return;
 
-	spin_lock_irq(&acm->write_lock);
 	acm->disconnected = true;
-	spin_unlock_irq(&acm->write_lock);
 	/*
 	 * there is a circular dependency. acm_softint() can resubmit
 	 * the URBs in error handling so we need to block any


