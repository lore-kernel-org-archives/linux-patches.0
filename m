Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445115;
	b=fmxTVK+qxzToNWmQPZsn76A/KvhhxUcE8G8/p0fv5Fnf/iUTBR9q3/OtGKHawMbx7Bbu
	 NpfmoUsF43nchRkPmIYTjWsWtnowARooDmKizW3/tIRHgV9YTGfxt82DlbWwOuWU8yNKe
	 vENB7XHirTVhwnzTkzVDNxHXoNNrcmQ8/rWhaq/8ac8qpIkxInM9YcIxPk4kQ3gSq7WGs
	 t1TwUu7/i6zwB/3YTqjyXWPh4yxTX37wQqvHyIuLyx43X0/MbklOb2F+yeKC7MhlYQ4e/
	 81MahvOC/LBsWv2tVEBELvJFjR8svK9Q2SEXD4CmTCVWAph9a3xNd6z5h6M4tJcOhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FKGjhwNkToBTkFZ5zmtHygdBDH5x5upRORHhjq+kkk=;
	b=SNmKhG9eNtywdn6H8jtH8dX53AHTELI+hlDr2AUuFo2uV2X9mUMREo8Z+p2hdS7t70sJ
	 kRfX5AD3jqZoHO33kgDvqqc0v47ErSiUNG6Gaudsii39o3W+TLTe+G46if9PEbhXkj26w
	 zasjGI5Mj3FwULojVKZgyuloH0Yx2XG018jDoSxslqjuYh69Zp+x26HCGamGVDQUBPyQY
	 3NLLkmOMggBJQcWqjvywyaKd1DDmuHGORW5940rO6pq2xjtrwCUOcCxW+NFbEhDEfWyzM
	 bB4o+JkH66nRj1ZgqrF+DXx12IfiVKsSM37XeMdc881pSM2BZ4VqGv/uI5t07t+oG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cukNTrms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A3E606A31D;
	Wed, 16 Dec 2026 18:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cukNTrms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6DA81F00936;
	Wed, 16 Dec 2026 18:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445115;
	bh=9FKGjhwNkToBTkFZ5zmtHygdBDH5x5upRORHhjq+kkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cukNTrms+Jk4aX2jH0fomauqhcMXQ3SGaXmnPck51UAiWEGVKeQGbKgrsa391zPr6
	 1X8lwpw4QmU3CbD+N52z8C8yIuq1/cn9Sj41HcJTVlKqSHS6P83KbHnWHVKyhxQlmz
	 rLRVI+jGq8robnpm78hhKW0xPXzN62WTFgf37/fI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	"William A. Kennington III" <william@wkennington.com>,
	Oliver Neukum <oneukum@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 344/540] USB: cdc-acm: refuse writes after disconnect
Date: Wed, 16 Dec 2026 15:50:01 +0100
Message-ID: <20261216145255.836129101@linuxfoundation.org>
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

From: William A. Kennington III <william@wkennington.com>

[ Upstream commit b92566b2648c5661a571f693336dba7a32d5dc3b ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/class/cdc-acm.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 9e6172695b0d5..e565e5f273a40 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -745,6 +745,7 @@ static void acm_port_destruct(struct tty_port *port)
 	if (acm->minor != ACM_MINOR_INVALID)
 		acm_release_minor(acm);
 	usb_put_intf(acm->control);
+	usb_put_intf(acm->data);
 	kfree(acm->country_codes);
 	kfree(acm);
 }
@@ -830,6 +831,11 @@ static int acm_tty_write(struct tty_struct *tty, const u8 *buf, int count)
 	dev_vdbg(&acm->data->dev, "%d bytes from tty layer\n", count);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
+	if (acm->disconnected) {
+		spin_unlock_irqrestore(&acm->write_lock, flags);
+		return -ENODEV;
+	}
+
 	wbn = acm_wb_alloc(acm);
 	if (wbn < 0) {
 		spin_unlock_irqrestore(&acm->write_lock, flags);
@@ -837,12 +843,6 @@ static int acm_tty_write(struct tty_struct *tty, const u8 *buf, int count)
 	}
 	wb = &acm->wb[wbn];
 
-	if (!acm->dev) {
-		wb->use = false;
-		spin_unlock_irqrestore(&acm->write_lock, flags);
-		return -ENODEV;
-	}
-
 	count = (count > acm->writesize) ? acm->writesize : count;
 	dev_vdbg(&acm->data->dev, "writing %d bytes\n", count);
 	memcpy(wb->buf, buf, count);
@@ -872,6 +872,9 @@ static int acm_tty_write(struct tty_struct *tty, const u8 *buf, int count)
 static unsigned int acm_tty_write_room(struct tty_struct *tty)
 {
 	struct acm *acm = tty->driver_data;
+
+	if (acm->disconnected)
+		return 0;
 	/*
 	 * Do not let the line discipline to know that we have a reserve,
 	 * or it might get too enthusiastic.
@@ -1369,6 +1372,7 @@ static int acm_probe(struct usb_interface *intf,
 	acm->data = data_interface;
 
 	usb_get_intf(acm->control); /* undone in destruct() */
+	usb_get_intf(acm->data);
 
 	minor = acm_alloc_minor(acm);
 	if (minor < 0) {
@@ -1596,7 +1600,9 @@ static void acm_disconnect(struct usb_interface *intf)
 	if (!acm)
 		return;
 
+	spin_lock_irq(&acm->write_lock);
 	acm->disconnected = true;
+	spin_unlock_irq(&acm->write_lock);
 	/*
 	 * there is a circular dependency. acm_softint() can resubmit
 	 * the URBs in error handling so we need to block any
-- 
2.53.0



