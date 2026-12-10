Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918003;
	b=A2QQ8oVjcejXPYBxTi/pgCTf3IN3lw+VScLeUI3i+VTyeXROw2L8TKl5Jsgie4378Tje
	 Px2jZQEnrlSSvFTnRUVa6vhXjjQzGVJjrbIOS9oRZBw83YULZVOkaQd4mTxZE1Axi6gfZ
	 al+i+nNQs309GtF3QBPKTkpnAexzUke3XQ0CDmc8Jh791c6o1LwC51c4rNk3sOoRdutmB
	 P4zX3J7J8aUt/ysfQcHlIYXnq1Ly2L1/lp25CRnn9ksHDCfgy3VEqt9JZrG3/u5GxfTOW
	 GWNBydYV+0JnsqiHPsf4hcnPtDB/wpKu0CdlYluiDYHofQHhKTs3kwyotgAZ1imV1DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/AxtmR4hDgxEFo6S7zK5v2kiLgG2dMPPIai8fn+1WG8=;
	b=N1vMjbRWHtpJzyqDIkGB7Qt3O7gvX++fko1iGh2lInX5B8XCgce0McV04y9icbzwH3pg
	 TPLqeAtRl/yJPdKzpb5mb39I6j4CMjUgINAkX9EdIFfJwltkwFAB4q3mwRsfr3uU4Nyat
	 EEDsRC1se/wr3ZkUe+j0z+kMKwOT9cAWa1YTcinM8HOhqis4xnIkZek1KfQyBtq6ag25Z
	 pKMYdTE2UvPasdEpPMPQcPv8N+lm65RPlP4GtbtL10Fyb35V74LBFjcTAK3J+GnA3aRm5
	 LCGLMKMdZACSIQEUqbq36M7ObaVhREe58GFnWVWpdx6oPOKpkf9sAjauFPv78hAANhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qkm4l+FF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15838606A31A;
	Thu, 10 Dec 2026 15:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qkm4l+FF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697A61F0092B;
	Thu, 10 Dec 2026 15:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918002;
	bh=/AxtmR4hDgxEFo6S7zK5v2kiLgG2dMPPIai8fn+1WG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qkm4l+FFmV/zgoQjsMIo2ZcVrU3sWmUGiv1Fc29VtvRQAKcbw4hXR0WxFK16rMAIb
	 4MvFjuTpadunJmqV5/1y1wEgBR0FizsGiOqGeC3keh5neCdnXyTqS5G/Ot0ccQfuzQ
	 JWTACfkbtTwwdNtFo1GV3DwUkFsm9YlqZCt4qe0I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+3e2e533aa1b2a75525e7@syzkaller.appspotmail.com,
	Vasileios Almpanis <vasilisalmpanis@gmail.com>
Subject: [PATCH 6.1 429/443] usb: gadget: pch_udc: dont call pch_udc_remove() from the probe error path
Date: Thu, 10 Dec 2026 14:40:32 +0100
Message-ID: <20261210134031.474342046@linuxfoundation.org>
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
@@ -2980,16 +2980,8 @@ static void pch_udc_shutdown(struct pci_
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
 
@@ -3017,6 +3009,20 @@ static void pch_udc_remove(struct pci_de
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
@@ -3107,7 +3113,7 @@ static int pch_udc_probe(struct pci_dev
 	return 0;
 
 finished:
-	pch_udc_remove(pdev);
+	pch_udc_cleanup(dev);
 	return retval;
 }
 


