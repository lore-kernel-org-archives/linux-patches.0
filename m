Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441819;
	b=mt7EFYZ3H0FCLd0B9wVZm384KtG+SpE4gzbLM8bKN3It+mbvqlhoXajcUBRw74kWK2kf
	 vCFpoak8KcD3U4zsUd9Ef2XqURjmfjMC1x7zyU+HIkgz/P1ztNDsXlTxUQVzGyna0Ck1e
	 SdlohyQWReanYzGYyGhZC5+i3bC8zefmr1MbY/PvXn5GWn+Cy/ykYnxQhDoIiXx8HD9UF
	 U9cWRO1/THo/wyJ5UTfPSkj00OMn4D12znuTWhL14stQRIkZeCY/VOcvgNnBh5NUW9bbb
	 UTp/DKEaVIlxhEE6TpFegIGbYsc0GNOzGYuxkyx4g48XYZGt2+jeMKtn1oBL496LjDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vL4nk26wrJxj2c06RL5U1TVPkHJPxO2sin+aMOOTp34=;
	b=2etOdCxM3WLjqguukvTdynzumlQsIH3j/dWniktquA0ow7HnEKJ0UvJJ/e/nz9edO2hE
	 ZexFb9mSKUprdWywEmCvmseXPu7nxW0yt4BB1L0qcyqSoVaLK3OT6jMVNzmrLXN9XspZL
	 bLjeUj/fx59HrMxy6qY3YxlBeH8pdBK+FOUzLQoJs4H649jMYDA4LG8QtFjW6ixFnuZIW
	 CcdAfF2SJmv0WdUFSzpYT/vnYEPSnqQCXP4WXloy1rCRHd/b5c3thokRCWd4JGwIepWUY
	 dGKTVuHyoLz+jYz3qmBjPbix395BVfj71Gmqh2LgiiiNhDxlqxkr4IFMAndxdF8Gj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oaGujehN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0950B606A31D;
	Wed, 16 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oaGujehN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8A71F01562;
	Wed, 16 Dec 2026 17:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441818;
	bh=vL4nk26wrJxj2c06RL5U1TVPkHJPxO2sin+aMOOTp34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oaGujehNi2nR2q2wavzam0EFeujO12BfnTEDwLuyVqlBVHHS62G5DKmPxZXm2Whjb
	 9QEl6NBwpxc/5I90LoyUer1EcbiLgkg0xEfkNoefNzS8yEwRIsPQedkbGxGkgMkdWi
	 GDf1XhiBTjUwB4hM3rm5dRaacUy01sgLAa6xIsEw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yu Zhang <yuz08559@gmail.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.12 561/747] usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
Date: Wed, 16 Dec 2026 15:50:31 +0100
Message-ID: <20261216145320.872416760@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -703,13 +703,7 @@ static int f_hidg_get_report(struct file
 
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


