Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914149;
	b=HNs46JG7vfuUKxo87H4GLzd2jQX2JN0BJ2MnlVCYd0Wi5gwrzh5CdZpD2kk9TZkGsh8s
	 39mtSBfeD0YC6jsRLoeS3ouczw4m/nRq1U3BHYoWaTK2WoHu1PdmP1D4YQEXsyCUuMsUV
	 NmlSmivUGkOFl4g51BTVKj4HyF3SHmUddKe4yxqUd0T3YwV9LiJ4Nd2H/H0jZ7Gxh9jdE
	 KPzqvdNsaIyKp0n86evTRp6K/zAv2O4MB5n4+GXBjPd7ZWuWr5BITgi0nq355VMINYz4E
	 IgjrQHbUlxouafVY8WTDIPblruCP66rwI+oNlDlR0yWXmQX/qJyP7/t4ckDZSKq8w2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7CA0ve5QoUlD5GqPAxAR3cHPJ2SEArwOo4GPLfJIEeg=;
	b=BqpyZDhFycCrqluvj4BkMeSBmSXLF6lwZ3CN7akoyrqcbQ8UdByL3Snvu/yPXw3hHRvQ
	 u8oIPsREQjnJ7beousZbmF3SEdlqUk7v2LmvRHG54KT9pFbyMug6YEuNU/y0O/4gOmOns
	 JAu93U9PNb75gzP9kXGGIovh5/xTx382cNI8CNka3qYql/TZnwAJMCOkanGozIam+F9t0
	 vxBXeARGUCla3OFjevx4EXV1Dq8btiJTpfOdCQ+rNm+BkpPD8lcLDcp0vp5r8y62vPvn2
	 lEloB7OwVoY3kHF3MAulLx3+CTfFSSvznGUqMtcQUuT3WJKeDpYiA+VwlsWhzEsP0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVR6UylW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F43606A339;
	Thu, 10 Dec 2026 14:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVR6UylW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C1F1F0092B;
	Thu, 10 Dec 2026 14:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914149;
	bh=7CA0ve5QoUlD5GqPAxAR3cHPJ2SEArwOo4GPLfJIEeg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tVR6UylWSIvzUV1I5IuR6dtqI0sVa7XMmooEPxr3+kurPbGxBhfEQevMXurhssIsm
	 mCrffTuPfF2zF/gdCax9pDmPw0Ex4h71hEBtLXd3lNPGww9pPdukjrUXejlGh8pGg3
	 RKA9AloKUybMGp5p95gXZj3BZS15/4WEb8CMJb8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>
Subject: [PATCH 6.12 165/592] USB: cdc-acm: refuse writes after disconnect
Date: Thu, 10 Dec 2026 14:33:56 +0100
Message-ID: <20261210134036.664725865@linuxfoundation.org>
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

From: William A. Kennington III <william@wkennington.com>

commit b92566b2648c5661a571f693336dba7a32d5dc3b upstream.

Commit 7fb57a019f94 ("USB: cdc-acm: Fix potential deadlock (lockdep
warning)") stopped clearing acm->dev in acm_disconnect() and replaced
ACM_READY() with acm->disconnected, but left the write path checking
!acm->dev and dropped the disconnect check from acm_tty_write_room().
Because acm_disconnect() frees the write buffers with
usb_free_coherent() and acm_probe() only pins acm->control, a late
acm_tty_write() call dereferences freed memory.

This can happen when a CDC-ACM device disconnects while a file
descriptor remains open with a line discipline such as mctp-serial
attached. Hangup closes the line discipline, but a subsequent reopen of
the hung-up TTY calls tty_reopen() -> tty_ldisc_reinit() from the saved
c_line before acm_tty_open() fails with -ENODEV. Because the original
descriptor keeps tty->count non-zero, the reinitialized mctp-serial
instance stays attached and faults in memcpy() inside acm_tty_write() on
the freed wb->buf when transmitting.

Pin acm->data alongside acm->control until acm_port_destruct() so the
unlocked dev_vdbg() in acm_tty_write() stays valid across disconnect,
check acm->disconnected at the start of the write_lock critical section,
report zero room in acm_tty_write_room() once disconnected, and set
acm->disconnected under write_lock in acm_disconnect() so any concurrent
writer finishes before the URBs are poisoned and the buffers are freed.

Fixes: 7fb57a019f94 ("USB: cdc-acm: Fix potential deadlock (lockdep warning)")
Cc: stable <stable@kernel.org>
Signed-off-by: William A. Kennington III <william@wkennington.com>
Acked-by: Oliver Neukum <oneukum@suse.com>
Link: https://patch.msgid.link/20261120070353.956978-1-william@wkennington.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |   18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -762,6 +762,7 @@ static void acm_port_destruct(struct tty
 	if (acm->minor != ACM_MINOR_INVALID)
 		acm_release_minor(acm);
 	usb_put_intf(acm->control);
+	usb_put_intf(acm->data);
 	kfree(acm->country_codes);
 	kfree(acm);
 }
@@ -848,6 +849,11 @@ static ssize_t acm_tty_write(struct tty_
 	dev_vdbg(&acm->data->dev, "%zu bytes from tty layer\n", count);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
+	if (acm->disconnected) {
+		spin_unlock_irqrestore(&acm->write_lock, flags);
+		return -ENODEV;
+	}
+
 	wbn = acm_wb_alloc(acm);
 	if (wbn < 0) {
 		spin_unlock_irqrestore(&acm->write_lock, flags);
@@ -855,12 +861,6 @@ static ssize_t acm_tty_write(struct tty_
 	}
 	wb = &acm->wb[wbn];
 
-	if (!acm->dev) {
-		wb->use = false;
-		spin_unlock_irqrestore(&acm->write_lock, flags);
-		return -ENODEV;
-	}
-
 	count = (count > acm->writesize) ? acm->writesize : count;
 	dev_vdbg(&acm->data->dev, "writing %zu bytes\n", count);
 	memcpy(wb->buf, buf, count);
@@ -890,6 +890,9 @@ static ssize_t acm_tty_write(struct tty_
 static unsigned int acm_tty_write_room(struct tty_struct *tty)
 {
 	struct acm *acm = tty->driver_data;
+
+	if (acm->disconnected)
+		return 0;
 	/*
 	 * Do not let the line discipline to know that we have a reserve,
 	 * or it might get too enthusiastic.
@@ -1400,6 +1403,7 @@ made_compressed_probe:
 	acm->data = data_interface;
 
 	usb_get_intf(acm->control); /* undone in destruct() */
+	usb_get_intf(acm->data);
 
 	minor = acm_alloc_minor(acm);
 	if (minor < 0) {
@@ -1627,7 +1631,9 @@ static void acm_disconnect(struct usb_in
 	if (!acm)
 		return;
 
+	spin_lock_irq(&acm->write_lock);
 	acm->disconnected = true;
+	spin_unlock_irq(&acm->write_lock);
 	/*
 	 * there is a circular dependency. acm_softint() can resubmit
 	 * the URBs in error handling so we need to block any


