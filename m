Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916751;
	b=G4weeHPhC9NISkE9dpNE1wJ6ldz6gnZaii6MveYyEz4KdcGQ4+9JF1lou3eahd/rqYXH
	 lXGdBUYqAQr6/I24RWhwib+Bs1KS6zGSosQ94BxnwVHG1agJUaowCN7qL/WUGE9FlUzcX
	 /7fz+nubRZMPE1e/E/clE6ZE+DfXIJVUGnYMwNBPL6n+AWN3L5ViOpgbZl9iv2WNqrbdO
	 SxKCESNx6VcyHR0IHiY9XQY/Kt2b2QUTDBvpD330A4j56/qnxBRWKeWK2Q8BRVwjix+mZ
	 e0JOAbSSucYEEgxgbb284KA+9A6FdaOwnfVtDY/u+ma4xSiJFpAnl2F1JH1TR/V5VZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ndDwag4b0B6S6vO4YEbVztmv7n75/eesQypRC5j8AYs=;
	b=0WRqASqyBCpjFSbOHmmJwuFJq4dD5VVuEDla6xdpP7GjK5ympUqZQ9h6ogxa9VBLu3DR
	 kePChlTebDKGK+Nk4vWGt79oL4uVXKyhiD4xqIL4fJnKUsZxsX8rA6inmodu1u3u+phPB
	 yNFm9zR3UcEDWzwwd2E9lismzNKZCX6ri3YQyTO0vKfA3TTMN/1vwnl7XGw3CZ1VGqTyO
	 Z5s/n1LPxv6EyaW7CcOVyMXxSv3CeaIqJOV99wBXtGWh4V3VkoxO7gvNcPd3nWA0SEGF0
	 NjwiU/aBCuWPbt16QxWKmCdNTDxGgmJC36t7e7Xuct4M1JBI52ci6Zp99Z7ludqXOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oBE4xU9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B08606A325;
	Thu, 10 Dec 2026 15:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oBE4xU9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441FF1F00A10;
	Thu, 10 Dec 2026 15:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916750;
	bh=ndDwag4b0B6S6vO4YEbVztmv7n75/eesQypRC5j8AYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBE4xU9vfR0yIWAemwZZBXSoHueWqRM+ayNUaMpI8zBdaVFEsQ9Ux5VNZE/CGG5nJ
	 gF0OKFjkuct/djZY9v7u7fxgwzdWqYBiNaxATgL9VPjdV8tpO1tk+3AECJmmC4cktu
	 8lXAUDj/NiRmY8cuONSgOshDVx5P/ju9AYJjji28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+3e2e533aa1b2a75525e7@syzkaller.appspotmail.com,
	Vasileios Almpanis <vasilisalmpanis@gmail.com>
Subject: [PATCH 6.6 487/502] usb: gadget: pch_udc: dont call pch_udc_remove() from the probe error path
Date: Thu, 10 Dec 2026 14:40:35 +0100
Message-ID: <20261210134036.032017146@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


