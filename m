Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913705;
	b=QAGOgmPGQ4AgjLnrbp9n0sijVyjxsBAzFCltVsAwmO4Dml0MrxSD2hDUpSmzLk+8QIy1
	 lv8LF/QUkBCJtAG5cR6UWkRrUCFAQGAZvoGTZIZeqT4tufqJZ19EMA3Q2yMVEUc5xghD7
	 HPEPHIhDgiSHkTTFNr0cOYNRO+Fk4poYPBXS32VL43xwd7cs88oHzFhbRLsQKoPIiTt4I
	 rssktmAjLxMbyA5cJdOv9QoMmXj+H7jAnWDppT+kXB1rlVbBmErj2Haqq+ihcymHplb2I
	 Y8LOXc3kSCYDhyYMX9EBXSlz7714CoU3GD5CZRDsSvanZYTGwTrgM5zVIZ30d/B7IQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mJF6U8Rsw6eikmI6gr1vZoZ+hsvazMduGYzaWA0JM28=;
	b=G4HkJ0lBSj/gN2LdnYq03fl6539XtnLYTacAA6/o732DuJVqA1egQ6uZdp5tHYNYjMKX
	 suEgHoL92B9rROSXFvf4BKKQxbchq6QG8u4JNiZpehx8Bg0NbexVpAFRp0KXFDdCQFmhk
	 HkzYMJsausmohWoCA68NhjGAsBKBHvJVrxjGGDNmW2w/7Dw3+RFmd/FgR52cIsOHadU4T
	 weUgyME49MZLFlfgDZOtqWc82x/Xd6pOiG9GX0G+x8NzaHPPpQfrrjuvpxKBtrqzzEMWs
	 G5reNKNqHIbs8tLV+S6djvyyU994PqqaY8lPNWCkAhrd+D3+JDcxV5LpPOTeRXkP/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDQg0+aj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3AF606A31A;
	Thu, 10 Dec 2026 14:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDQg0+aj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71E291F00936;
	Thu, 10 Dec 2026 14:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913705;
	bh=mJF6U8Rsw6eikmI6gr1vZoZ+hsvazMduGYzaWA0JM28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDQg0+ajAxtaG3+9kg7k5BTUmAkkJxkKCW8p9BQvSHIScueRlg6D4ER98XTUpAYZE
	 S11v7vup5sfcbBtCUJ1bzJjTxvyWlIvbYRTjxlQtD7sSU9M8tJ6uQTs4o0btLN85q/
	 Z2Db19LJBrB9ed/EA8IuikmxXNUEVksmX8QXjeuA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+3e2e533aa1b2a75525e7@syzkaller.appspotmail.com,
	Vasileios Almpanis <vasilisalmpanis@gmail.com>
Subject: [PATCH 6.18 564/588] usb: gadget: pch_udc: dont call pch_udc_remove() from the probe error path
Date: Thu, 10 Dec 2026 14:40:36 +0100
Message-ID: <20261210134046.192769892@linuxfoundation.org>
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

From: Vasileios Almpanis <vasilisalmpanis@gmail.com>

commit 54d2414e0af19c2812590991335f8f0ed8c2e64d upstream.

Probe error paths go to finished label which calls phc_udc_remove. It in
turn starts with an unconditional usb_del_gadget_udc(). If probe fails
before the gadget is added then we put a non-initialized kobject
(gadget.dev) and a WARN is triggered in kobject_put().

  WARNING: lib/kobject.c:734 at kobject_put+0x252/0x640 lib/kobject.c:734
  Call Trace:
   put_device+0x1f/0x30 drivers/base/core.c:3880
   pch_udc_remove+0x47/0x510 drivers/usb/gadget/udc/pch_udc.c:2986
   pch_udc_probe+0xcc6/0x1130 drivers/usb/gadget/udc/pch_udc.c:3109

If usb_add_gadget_udc() in turn fails, it has already dropped the gadget
reference, so the extra usb_del_gadget_udc() is a double put.

Split the hardware/DMA teardown out into pch_udc_cleanup() and call
only that from the probe error path.

Fixes: 0f91349b89f3 ("usb: gadget: convert all users to the new udc infrastructure")
Cc: stable <stable@kernel.org>
Reported-by: syzbot+3e2e533aa1b2a75525e7@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=3e2e533aa1b2a75525e7
Tested-by: syzbot+3e2e533aa1b2a75525e7@syzkaller.appspotmail.com
Signed-off-by: Vasileios Almpanis <vasilisalmpanis@gmail.com>
Link: https://patch.msgid.link/20260811-pch-v1-1-f79801c1cd91@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/pch_udc.c |   26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

--- a/drivers/usb/gadget/udc/pch_udc.c
+++ b/drivers/usb/gadget/udc/pch_udc.c
@@ -2979,16 +2979,8 @@ static void pch_udc_shutdown(struct pci_
 	pch_udc_set_disconnect(dev);
 }
 
-static void pch_udc_remove(struct pci_dev *pdev)
+static void pch_udc_cleanup(struct pch_udc_dev *dev)
 {
-	struct pch_udc_dev	*dev = pci_get_drvdata(pdev);
-
-	usb_del_gadget_udc(&dev->gadget);
-
-	/* gadget driver must not be registered */
-	if (dev->driver)
-		dev_err(&pdev->dev,
-			"%s: gadget driver still bound!!!\n", __func__);
 	/* dma pool cleanup */
 	dma_pool_destroy(dev->data_requests);
 
@@ -3016,6 +3008,20 @@ static void pch_udc_remove(struct pci_de
 	pch_udc_exit(dev);
 }
 
+static void pch_udc_remove(struct pci_dev *pdev)
+{
+	struct pch_udc_dev	*dev = pci_get_drvdata(pdev);
+
+	usb_del_gadget_udc(&dev->gadget);
+
+	/* gadget driver must not be registered */
+	if (dev->driver)
+		dev_err(&pdev->dev,
+			"%s: gadget driver still bound!!!\n", __func__);
+
+	pch_udc_cleanup(dev);
+}
+
 static int __maybe_unused pch_udc_suspend(struct device *d)
 {
 	struct pch_udc_dev *dev = dev_get_drvdata(d);
@@ -3106,7 +3112,7 @@ static int pch_udc_probe(struct pci_dev
 	return 0;
 
 finished:
-	pch_udc_remove(pdev);
+	pch_udc_cleanup(dev);
 	return retval;
 }
 


