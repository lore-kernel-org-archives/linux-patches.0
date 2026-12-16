Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440131;
	b=YuLz4s5CXzZ5v4ZHExsn6LHw0L9D+qnNfByszTUI9UUqfislZxN+dsy+OUDSGvOLhwS3
	 fvvKpcCapbvq7b8uM99ieNtUdOKi8iatUjSyaLmBOc31G0hSLoVauvI0i8+vdVAVzgZ/6
	 qIzqPiP9nd4iHqKs/9DO/F/G68DTevTnRmUgSlFYJqyeNtYBfV/6X8X8ldSY6N2DLEuvO
	 vvEd6MlGtdKk+zMBAzel8NGFnnJNoOZ//DIUkTHqArg9szlsSIK+jGvzd8L9+uCMpNUck
	 zKHsN0yUbRJ2O3qq63pNHl2XzakDVr5vpZXcZ8UZ0CoWCJd8FMzIEe8OxfHu6/1yLUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0HVlOpOeC8p8MeNIiAUoijqLryrMVyuRC5NJGrjkRA=;
	b=Q08mUeTpo0l8XE+hI+NFE+WH33M55RDGmpz85QfYWBzBo60HuurQTPoRycS1tLp/4kG/
	 pKWwvEGgsjk5HKgZD4son5+yWTA8oMYkX73FIVfqrD3Nfr7JUuaRmb39PGxD9Fn2FAaaw
	 egGj76M3QQNryjNyypjOMpGq5q9BJfIsqMvB3sMiiIZdOeCUQirFhoJ2uH07KaC2/zgsi
	 PL3gvHfa9eIJjJDOlp+q975WAj4L+bEdZd+MDIi8mRSsE+NcO+t1eYmDFDVsRY4tz+DGA
	 Rm7/xOZmJM3w2i5OaLOn/Wr0eHjEq/MmLVY3NqvUzRD/pdNSrJ704BWGOPcNuI/jbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2GeUQTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3B5606A31D;
	Wed, 16 Dec 2026 16:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f2GeUQTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D0C1F00936;
	Wed, 16 Dec 2026 16:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440131;
	bh=i0HVlOpOeC8p8MeNIiAUoijqLryrMVyuRC5NJGrjkRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2GeUQThc0mziAKeeyEDRSz9nKCeiDGO/e8qQewqpVyOPUSYE1+sFGFWdlF9qmRtF
	 TDxT7mTuo0OAzJs4Y4H6cEyc1z7Z89xqoIXGzcVzpD2XZdFC83tZNxEZshy5SQhel8
	 4fEOyeJdUEvKJco7gUY/siusAzcvoG90qPMNe8C0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 943/986] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Wed, 16 Dec 2026 15:53:22 +0100
Message-ID: <20261216145351.586881123@linuxfoundation.org>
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


