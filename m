Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439395;
	b=i8ug+ms8csUJDxbbnoUPUlHM6UXsIfGYNbCRRj4hxhu5ieqOtgu0fUYvD+JLwIPJiO7m
	 u6h9WqCtIK3L7gcsOKmKCC4bcLvHiTRQ9PXW3g7XIRBVJkTFJQVaWijKdSdhLBohepmwB
	 Gl0vo8taRY+Ig7j8NV8xoc1JxBNOlXMGA5L878ZJpaaZJ7IX2Hu5PIhz/8oW9/YXikdQ8
	 YgZVGfE/bSBArb1mltMuRrXp6ziYKReqgiNo0DkzrA1xvAOs/ftMuMC7Bp7FCA8/g31sE
	 gzm7v6VlUgTOsdLZajw1g4GezDTIARH9DeBL0QZ9RZSHZW2xHYJEZWsN53o5PoR6pHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVuGCkC9Npo7pI1Ul8JwxH0zfqiqCcIGZ7b5slU9Lpo=;
	b=RrQbbN8VRWoAJbZC5NQkOMJaXL7HH/RMqHyAD7u1cj96/cLORe353H4Ys59Ez9dYUlSN
	 mwlRs1EBhL5FmioDu5BmnL9adUz6elzEmdKkjTrOVeoyhpPsPalOpJR5JfoQj/oJPiTXB
	 lXblK2aSwKh7XjX2PXNNCVpqLivrH+S3qEWu7xhRbPHm1JW8qZJmcfgotFjFIp2J3PPWn
	 6Xli/VoWYOyabeHZHdvzvQ2oE35WXXGMMcrIo/xehoLhpZcMXuRbIWwzUsvbvfAFNqVIY
	 nYWNY0YQ2iiqNHMZ2xKvTubC8Frt+XDo/lUC10zhkCNXK9YvqTnwQ+frYLMGDD28AMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lH56zYhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9282606A31D;
	Wed, 16 Dec 2026 16:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lH56zYhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149EE1F00936;
	Wed, 16 Dec 2026 16:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439395;
	bh=fVuGCkC9Npo7pI1Ul8JwxH0zfqiqCcIGZ7b5slU9Lpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lH56zYhUqCiwmWro3gofjEYsd618q3UUSJCOIRExQEOQvYck8Zedm6B9SWTT+xofC
	 DG6p8MOC7kA8eiBfnbv6vR+UAL84yYDIU2JVEDOpSvJDd566MLVOEjdHHj47NJPyI9
	 R20c8QK8hxaZRA7v46xXtpOrNeZoIaoXFjwPG2v0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: [PATCH 6.18 634/986] usb: gadget: f_hid: keep GET_REPORT request across disable
Date: Wed, 16 Dec 2026 15:48:13 +0100
Message-ID: <20261216145344.097812128@linuxfoundation.org>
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

From: Keisuke Tsukuda <tkdkei@outlook.jp>

commit b9fdbe5124cf609d1ba10083a2a68c8266fc643c upstream.

hidg_disable() frees hidg->get_req when a GET_REPORT is waiting for
userspace. A USB reset disables and re-enables the existing function
without calling hidg_bind(), so the request remains NULL. Every later
GET_REPORT then times out until the gadget is unbound and bound again.

Keep the request allocated for the lifetime of the bound function and
free it from hidg_unbind(). Cancel and wake a pending operation during
disable, and use a request generation counter to stop work from an old
configuration from replying to a newer control request.

A pending get_req leak fix also adds cleanup at unbind, but it leaves the
early free in hidg_disable() and therefore does not address this reset
failure.

The failure was reproduced on usb-testing with dummy_hcd: the interrupted
request failed with ESHUTDOWN and subsequent requests timed out. It was
also reproduced with a Linux xHCI host issuing a USB reset to a
Raspberry Pi 4 using DWC2. The change passed eight reset timings under
KASAN and the same physical Linux-host test.

Fixes: a139c98f760e ("USB: gadget: f_hid: Add GET_REPORT via userspace IOCTL")
Link: https://lore.kernel.org/all/tencent_F5AB9201DDA25D8E1925CF818D87258B8D07@qq.com/
Cc: stable <stable@kernel.org>
Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
Link: https://patch.msgid.link/20260909102802.26181-1-tkdkei@outlook.jp
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_hid.c |   26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -96,6 +96,9 @@ struct f_hidg {
 	struct usb_request		*get_req;
 	void				*get_req_buf;
 	bool				get_report_returned;
+	/* Cancel pending work and distinguish requests across reconfiguration. */
+	bool				get_report_cancelled;
+	unsigned int			get_report_req_tag;
 	int				get_report_req_report_id;
 	int				get_report_req_report_length;
 	spinlock_t			get_report_spinlock;
@@ -569,10 +572,16 @@ static void get_report_workqueue_handler
 	struct usb_request		*req;
 	struct report_entry *ptr;
 	unsigned long	flags;
+	unsigned int	req_tag;
 
 	int status = 0;
 
 	spin_lock_irqsave(&hidg->get_report_spinlock, flags);
+	if (hidg->get_report_cancelled) {
+		spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
+		return;
+	}
+	req_tag = hidg->get_report_req_tag;
 	req = hidg->get_req;
 	if (!req) {
 		spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
@@ -605,6 +614,11 @@ static void get_report_workqueue_handler
 		status = wait_event_interruptible_timeout(hidg->get_queue, !GET_REPORT_COND,
 					msecs_to_jiffies(GET_REPORT_TIMEOUT_MS));
 		spin_lock_irqsave(&hidg->get_report_spinlock, flags);
+		if (hidg->get_report_cancelled ||
+		    req_tag != hidg->get_report_req_tag) {
+			spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
+			return;
+		}
 		req = hidg->get_req;
 		if (!req) {
 			spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
@@ -870,6 +884,8 @@ static int hidg_setup(struct usb_functio
 		 * GET_REPORT the request was actually for.
 		 */
 		spin_lock_irqsave(&hidg->get_report_spinlock, flags);
+		hidg->get_report_cancelled = false;
+		hidg->get_report_req_tag++;
 		hidg->get_report_req_report_id = value & 0xff;
 		hidg->get_report_req_report_length = length;
 		spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
@@ -1003,12 +1019,11 @@ static void hidg_disable(struct usb_func
 	}
 
 	spin_lock_irqsave(&hidg->get_report_spinlock, flags);
-	if (!hidg->get_report_returned) {
-		usb_ep_free_request(f->config->cdev->gadget->ep0, hidg->get_req);
-		hidg->get_req = NULL;
-		hidg->get_report_returned = true;
-	}
+	hidg->get_report_cancelled = true;
+	hidg->get_report_req_tag++;
+	hidg->get_report_returned = true;
 	spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
+	wake_up(&hidg->get_queue);
 
 	spin_lock_irqsave(&hidg->read_spinlock, flags);
 	hidg->disabled = true;
@@ -1606,6 +1621,7 @@ static void hidg_unbind(struct usb_confi
 
 	cdev_device_del(hidg->cdev, &hidg->dev);
 	destroy_workqueue(hidg->workqueue);
+	usb_ep_free_request(c->cdev->gadget->ep0, hidg->get_req);
 	usb_free_all_descriptors(f);
 }
 


