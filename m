Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436560;
	b=4fzXC6D9jCTl6QFVSt+zS+HX+b1eCwy11j0vQXF29YXx8krmdcSf8+FoZNvGO5HgTaxS
	 rFp9LIHbTfCUGxKQ1d+HHxyW4SKE2JoT1IpHz4+KFqbu9OnI0EPVSHIyGWUpiTA8aJvK+
	 hWhq5H5QDvhKSRpSuRRcsJuhhFOZFAtKUTtg3U8U5OnGTKNrAgA0/DM8+s2Z5DNqGs27H
	 gJLwXhf1Te1ohePv/yhdkLxyP7HGjSfa7xpiymvvmy31wpUHCoFjKIxVaX9Ut6U2OBxV6
	 fM2di0FcQ8Pndti4EPkn1O3Lc9D7UUr+24avGZdAl9R3NXEYvrpyMkwjd6rnnAhBJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+tiaCLuc+Dr55XqDn1bJMswsxQ7yZJOnMraTjOsj5I0=;
	b=EglmctrFc5XmylOBq8ooBDboipbmg1FYn8g+HRmXN0X6J6NeLqLxhjp/sjYo2A5YdxQG
	 ifcPRrLQR3+SfWMW5FGPcYv3DS9SwZqvhCJYyfR2BxQ3/u4pmURWRLU3fo2OiI//M1mcr
	 OMRo63f1vokq4YjjzIiM61FVc0ckX6zfOuMFX+ZIHG91v/6vzKQl68NburuU5heak0JEA
	 Y3GOhevkfuPDg7/TpGDezHMeAHfYpg3eN3jjXQzzLxzNSNfbxLFrFvX0eUooigpuh2egU
	 wDJxn7UXCKrktdnD4CZRkd+mNArkYnsSICF1vllzQlmIm/CUXI/i56J/+c1RGSdwTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c19hetv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A89606A32C;
	Wed, 16 Dec 2026 15:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c19hetv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC871F00936;
	Wed, 16 Dec 2026 15:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436559;
	bh=+tiaCLuc+Dr55XqDn1bJMswsxQ7yZJOnMraTjOsj5I0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c19hetv959bBEg8cWD0zsm1aW19g5aSXDJM50Mkikto2ln6YSyozdVht0F5FO8xW+
	 NnTcux9zP6gsU7njeWCNXhBK1tewo+8/kgAi740uKQQOI3laPQa3bQCWjI3SOZmphY
	 HhT+aBnVmiag0KiImb20QLb71svuU6atThlnkaRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1098/1124] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Wed, 16 Dec 2026 15:53:59 +0100
Message-ID: <20261216145410.348653490@linuxfoundation.org>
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

From: Chengyu Liu <lui2012qwq@gmail.com>

[ Upstream commit e1af5eba00a4fd13a8e638eefaa00e00e3d7fa1c ]

r8a66597_remove() deletes r8a66597->timer while the interrupt is
still live: the IRQ is devm-managed and only freed at detach, and
r8a66597_irq() re-arms the timer when sampling VBUS (VBINT).  An
interrupt landing after timer_delete_sync() re-arms the timer, and
r8a66597_timer() then runs on freed memory.

Store the requested IRQ number at probe time and free it before
deleting the timer; freeing also waits for any running handler, so
nothing can re-arm the timer past the delete.

Found by static analysis.

Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support.")
Cc: stable@vger.kernel.org
Reviewed-by: Neill Kapron <nkapron@google.com>
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Link: https://patch.msgid.link/20261113063409.47485-4-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c |    8 ++++++++
 drivers/usb/gadget/udc/r8a66597-udc.h |    1 +
 2 files changed, 9 insertions(+)

--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1822,6 +1822,13 @@ static void r8a66597_remove(struct platf
 	struct r8a66597		*r8a66597 = platform_get_drvdata(pdev);
 
 	usb_del_gadget_udc(&r8a66597->gadget);
+
+	/*
+	 * The interrupt handler re-arms the timer on VBUS changes; the
+	 * IRQ is devm-managed and freed only at detach, so free it
+	 * before deleting the timer.
+	 */
+	devm_free_irq(&pdev->dev, r8a66597->irq, r8a66597);
 	timer_delete_sync(&r8a66597->timer);
 	r8a66597_free_request(&r8a66597->ep[0].ep, r8a66597->ep0_req);
 
@@ -1908,6 +1915,7 @@ static int r8a66597_probe(struct platfor
 			       udc_name, r8a66597);
 	if (ret < 0)
 		goto clean_up2;
+	r8a66597->irq = irq;
 
 	INIT_LIST_HEAD(&r8a66597->gadget.ep_list);
 	r8a66597->gadget.ep0 = &r8a66597->ep[0].ep;
--- a/drivers/usb/gadget/udc/r8a66597-udc.h
+++ b/drivers/usb/gadget/udc/r8a66597-udc.h
@@ -110,6 +110,7 @@ struct r8a66597 {
 	unsigned char interrupt;
 	unsigned char isochronous;
 	unsigned char num_dma;
+	int irq;
 
 	unsigned irq_sense_low:1;
 };


