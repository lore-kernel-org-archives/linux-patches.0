Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913688;
	b=pHOiH8oH4AUDRjx0OR+AW5Q/8K8nlxS4ukSsnUqndTIBw99337JJiwXX8rNJj3IwFmSo
	 493+ws2GYO6oY+u/85i27R28HoJ/LV4sPSQJtvKElvKG/dYJLFbyVE4Pes3VFH9VgSbeC
	 HUKL8SC0CduEVuXWyHngOs+qpe8n2RNVC+bU9IZePfr+8rpZ/HboEvn3ASOkRhqw+8km4
	 3VPKMFkZG7qY7Ym/n5zFfQyEKX48gtysDQ/WjaBBb1UYRcySwd7JCkp+VgYLJiwyQPay0
	 FDo8tpzDVZ4douYCdqs6A6SqKB/TUQ6G6RFkCIfiXJuDdaRfm1l5ImXLym+zcSEDVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=InZZdZZOVwFfQn47Fn8M8rblRfVq6BuA1RvfapzS4zE=;
	b=uJqB7lUzxkkD0/3qG9qRzybExMgWDQJujxa5+/axZPYJiimuIfobnw8ffHfAkU65TUh4
	 qe9rUXmf35t/W3R0Egc449+T2EQgJo2DZg0NsXKIIG9ApxJxz2/to0EX53bKP+dX98fuc
	 T6fHc7UspXVWo376/RIBVcTjbTtzWr2jvdp60ru5ZWGz+sixUTMwPUIGDs3IjbCLQ4RU4
	 bBBFwHbPWoSriLaZ1yydt8zVBkab5/vqpIr+ytaklgNSIQOWloBLuA7q/0BQ68H93eKZE
	 9ShiXsY1deEl+SKLPmRabSRgitR+z4ZkXP7EfKgh0IRXOsgw+nyv63TTZLRXme0+9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vKOJ2gZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CBC606A31A;
	Thu, 10 Dec 2026 14:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vKOJ2gZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C824A1F00936;
	Thu, 10 Dec 2026 14:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913688;
	bh=InZZdZZOVwFfQn47Fn8M8rblRfVq6BuA1RvfapzS4zE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vKOJ2gZCyVY/+md8AgdQ6IDBkM3Yn/fm6+oEp7i/9V5hdFBl5Umn0qZSHXLENT1MT
	 V2K5JNBLhW9BgYAPpb28MHma37b2dCJPzPXVKyKT8i7fT5wJAdvYYCyfnBYvShbW/S
	 vI0mRoSjoNsILzrXApASUWXi2XMAfnMkG/wvPSl8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.18 586/588] Revert "USB: cdc-acm: refuse writes after disconnect"
Date: Thu, 10 Dec 2026 14:40:58 +0100
Message-ID: <20261210134046.710178052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


