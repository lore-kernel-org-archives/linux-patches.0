Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441816;
	b=SphrQgBWndwQYe+mPKlDTHCX8iDtP4dzunGR2en6nPiiM7JAijMh6IDTEcRwEKjEFC4t
	 HJK4kytUf7WgmFnj+mWz2LA7V27BmvAzBPnsCj56JpKDrzB3AsZt8C7Zz0abT7MRz2hgJ
	 blUcjqfaMZoTWTJTZutZV22x6GzubFnHj0CSywAt0BBL3e/xvWRBnKlLR5hY6jeipmifv
	 cm62JwHz14YXhZlKmNQDiFIF3X5XGuVEHC3jNkcQp6241ARzganlMoPbhBXrKNqYv4jSJ
	 0jkEWm0hK0wVOo+bmeDpdYeICF4cQMyR28PcpWIeKUKfz166lqhup5gXShST4IYqlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHmuc41cn2TZH9xgKqtbksYMjC1GeXgeBgsq05jKw2s=;
	b=a6l0yn6Yj8EbRfs3zsv5Yuvp6BJ6x4s/5JEJiN2rlxX+P1gcTzfGSLCutsKF3wwanXLe
	 Yt8QRFkmaxGe/mfYTpT84NewWtJfp5KxjbZ/6CrDZEdWCACMjlVwaaSc0phpRXzfawwS5
	 YaVTY91BDlaa5eu9Wef+gbRbBr86jor8coSwQtp4mrahATOqvXRNUSiHgnCXr3Ge8zNU5
	 obbupgyde0WuadvHCIA5Xk8YP2h5GGnO0aTSccG8s7PomTcRpIBr1mClANdFBS/U9dsIj
	 kri6X7FDdCiR8rLmeLqxB+uFKZ4MUY8l7Qe1oF8RjmDs1h9k+p0sQYup7JlVxKAaK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfJy+xdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65C9606A31D;
	Wed, 16 Dec 2026 17:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfJy+xdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C361F01562;
	Wed, 16 Dec 2026 17:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441815;
	bh=oHmuc41cn2TZH9xgKqtbksYMjC1GeXgeBgsq05jKw2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TfJy+xdXuao7DpxFArBTZDtFZVyu1+DU54vzPdZwuEOXQzhRidaieT72n3lNWoNMg
	 NMtKZjhWs7Qk69JCnR2cV/Fbab2tv+HilaJ2+OfZcgSewSE+P2qND2e6NSYSS4iN5z
	 nd3cVCCfZMQjI/Yzllw2lMn2WeCC0jYIhA1Dgdgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: [PATCH 6.12 560/747] usb: gadget: f_hid: keep GET_REPORT request across disable
Date: Wed, 16 Dec 2026 15:50:30 +0100
Message-ID: <20261216145320.848401829@linuxfoundation.org>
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
@@ -93,6 +93,9 @@ struct f_hidg {
 	struct usb_request		*get_req;
 	void				*get_req_buf;
 	bool				get_report_returned;
+	/* Cancel pending work and distinguish requests across reconfiguration. */
+	bool				get_report_cancelled;
+	unsigned int			get_report_req_tag;
 	int				get_report_req_report_id;
 	int				get_report_req_report_length;
 	spinlock_t			get_report_spinlock;
@@ -584,10 +587,16 @@ static void get_report_workqueue_handler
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
@@ -620,6 +629,11 @@ static void get_report_workqueue_handler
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
@@ -885,6 +899,8 @@ static int hidg_setup(struct usb_functio
 		 * GET_REPORT the request was actually for.
 		 */
 		spin_lock_irqsave(&hidg->get_report_spinlock, flags);
+		hidg->get_report_cancelled = false;
+		hidg->get_report_req_tag++;
 		hidg->get_report_req_report_id = value & 0xff;
 		hidg->get_report_req_report_length = length;
 		spin_unlock_irqrestore(&hidg->get_report_spinlock, flags);
@@ -1018,12 +1034,11 @@ static void hidg_disable(struct usb_func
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
@@ -1547,6 +1562,7 @@ static void hidg_unbind(struct usb_confi
 
 	cdev_device_del(hidg->cdev, &hidg->dev);
 	destroy_workqueue(hidg->workqueue);
+	usb_ep_free_request(c->cdev->gadget->ep0, hidg->get_req);
 	usb_free_all_descriptors(f);
 }
 


