Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439284;
	b=wnWFkXhVi+yYaNV/jo+1mR02UA0jwODQA1E7PFNVz31nVtYN7/Cvx5twca4ygJ08XF+f
	 LS9bidc8B6AECYzWKDadcqDX+ZJQUPUEXznkxfxyQbEoTNcGi47k7V+80JP8KJ+Ag/jh5
	 hZSBF2SvpUYzo8aULskte0m5JG4wPKoX5ALWir/fjGSGNdrNKJaqCL9+XzVew2Dx3BgSU
	 O0DEiPr/BqIssP1tpY+xtAKpeLHkZVG7Kuw1T7jmxn+zJVJTPXw8wE/hmnTcAi9zYl8vs
	 xNKGad965D32FaBxm6+7HX8B7Xo+J1XOs71FjuC4nIvnZ6EXj3640MFCfn+I8PN/00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8g3UynPERYPBhgmgcmVZp+/OgTeYsq8/yaDdZuersE=;
	b=PpKXP6yFmhl92Q2pPv9Vy620xZZc7+Qr2XR1oDTqdSv6EkqYGXyu5qXn3IbAdgQLx8CD
	 zE8T4nATkzKGZHN0e8MV92EFAnqK9tS4eIkNsCi5ZQ6WNu9vCjsiGM99vHQTmLFVBcz2/
	 NMVvvp2/eEH/cnDs16K6ESvyjKJWbQ0n+hH+MyyCw58IBsC+/7Ae9TEUrmw+xe0bmwsym
	 zv9WtW0CuikGQSfrMgh2u+1LKi2Y3Vty8VvUxTbGWc1HIhb9bNp/T1VBVeM4CHcdsCwYd
	 f/lXXEu+Tzu3YdyCTL9TP2oAdERJ7FIt45nBf6KUqQttOC19UwBQ/Kq5dpG9SRqbZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="f/39X9eY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E808606A31D;
	Wed, 16 Dec 2026 16:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f/39X9eY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E4B1F00936;
	Wed, 16 Dec 2026 16:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439284;
	bh=x8g3UynPERYPBhgmgcmVZp+/OgTeYsq8/yaDdZuersE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f/39X9eYL3/cfpprKnzhD65V/FSpEKjqCYpapL1bfTrdFmLUdlcGv72NI5Sf3L05+
	 voK6LMHHQXsOifJ02l9X2ML2qagO7NXh3xGOG+RnGbcF7iA3phoDGdZHn63astRGke
	 qvsSZJ1njM7TCrv/R9IM1Q1CsC7ouYvuqxX8gjj0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yu Zhang <yuz08559@gmail.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.18 635/986] usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
Date: Wed, 16 Dec 2026 15:48:14 +0100
Message-ID: <20261216145344.120897091@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Yu Zhang <yuz08559@gmail.com>

commit cb1c6d7e59eb120dcc4e81c50019111572f69fb0 upstream.

f_hidg_get_report() copies the userspace report into a freshly allocated
'entry' before taking get_report_spinlock.  When the report id is already
present in the list it then copies the same userspace buffer a second
time into the existing entry, this time while holding get_report_spinlock
(acquired with spin_lock_irqsave()):

	spin_lock_irqsave(&hidg->get_report_spinlock, flags);
	ptr = f_hidg_search_for_report(hidg, report_id);
	if (ptr) {
		if (copy_from_user(&ptr->report_data, buffer,
				sizeof(struct usb_hidg_report))) {

copy_from_user() may fault and sleep, which is not allowed while holding
a spinlock with interrupts disabled:

	BUG: sleeping function called from invalid context at ./include/linux/uaccess.h:169
	in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 3481, name: hidg_getreport
	 __might_fault+0x4d/0x60
	 f_hidg_get_report+0x155/0x310
	 f_hidg_ioctl+0xbd/0xe0
	 __x64_sys_ioctl+0x120/0x170
	 do_syscall_64+0xf9/0x540

This is reached by issuing GADGET_HID_WRITE_GET_REPORT twice for the same
report id (the first call inserts the entry, the second takes the update
path).  On a non-debug kernel a userspace buffer crafted to fault (e.g.
via userfaultfd) would sleep with the spinlock held and interrupts
disabled.

The data has already been copied into 'entry' before the lock is taken,
so reuse it instead of copying from userspace again under the lock.  This
also drops a redundant second read of the user buffer.

Fixes: a139c98f760e ("USB: gadget: f_hid: Add GET_REPORT via userspace IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Yu Zhang <yuz08559@gmail.com>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261020051446.92179-1-yuz08559@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_hid.c |    8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -688,13 +688,7 @@ static int f_hidg_get_report(struct file
 
 	if (ptr) {
 		/* Report already exists in list - update it */
-		if (copy_from_user(&ptr->report_data, buffer,
-				sizeof(struct usb_hidg_report))) {
-			spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
-			ERROR(cdev, "copy_from_user error\n");
-			kfree(entry);
-			return -EINVAL;
-		}
+		ptr->report_data = entry->report_data;
 		kfree(entry);
 	} else {
 		/* Report does not exist in list - add it */


