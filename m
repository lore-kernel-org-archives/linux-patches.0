Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435571;
	b=idjUyuegkT4iQPm0yB6OCOdDDbj+Aaburu1VVJFirr2JSrthZYcSe9JFVy6GI3Mbm9f9
	 hhm0dZMWhxSi7JI+ayA0lCplXw3HjuuqSME51fw9gXlY7gQyQS+04GsQTum26FQzKeJHR
	 Fnyq6L3B3+YJmL/Am2uc4ty5ijBkyoA8N2+0xPg/+H8Fv3UK0DZ1jzA7kAMsG9n4TjmVp
	 L07mcINnrkzsSL4NQkRt3kUtV3SFPpfpW2yk+seb9ZpgKjG3oq0tMCM5hjGGxy2ellkpu
	 Zka16/WUIPSSkzas09S1mJ8n3NFq/cESUPB7Xxx4kHyiW8keQVIRDqqDsnly3VPwr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EE1FQxWspxxolqVdHPEMOLvE1U8O3csHhMonGzGkD9Q=;
	b=RwwDkTaIDpNTBEYWAYHOwM1Etpi8fN9n3cRYsKx0kCXekDUUlW0/UrjXCurswDHr5vhT
	 /SselhqGrpaq/Xl3rb3YVWkNzb57ly5ZPCjl0fKq8oknbSHgwp+0XqKfYP1TGcQgr0BXq
	 tm4DkBlC7/PYPwzVfe+Vj1hERlvX6eWQvAGNFPh0SHR/JDtSHRO3SOw3+JXHD9xrqi6eZ
	 Oxljl0+UY5ia6kTds0ve5g8HYrlm/8hp0FpqMzYPEN7f6/KCQfs34BWN7U6u+vcY4XlIe
	 RwZv9DAaSkY7FKcJgBuk/yj8qNH1gy7LCK8M75cu7T+cQ067tb6IwSUVfSJSuC0VdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRSWZrsT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B8606A321;
	Wed, 16 Dec 2026 15:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRSWZrsT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D391F01567;
	Wed, 16 Dec 2026 15:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435570;
	bh=EE1FQxWspxxolqVdHPEMOLvE1U8O3csHhMonGzGkD9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRSWZrsTjxHY02pswh2B8Js2vRPjdQlcWGzFePCrMzXG3knDPq7f4gQgJ5P8X5w7H
	 6Jf2JCPPBDQFpo7XW8iB2a8UMKoT9NGIMfOeajkwQhOiEz6KX0fyEmv02Lj8lw0e0q
	 nAj7QHTSWdU+UDP+qivRfYZavADKn+2Ex79hUb9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yu Zhang <yuz08559@gmail.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 7.3 0748/1124] usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
Date: Wed, 16 Dec 2026 15:48:09 +0100
Message-ID: <20261216145401.527432244@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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


