Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435568;
	b=batsvNgSj83I3WlkdRFicKt1lu99s5Yc9XF/N0lCCg+guJfRjc0gge6kzflQg9sQ33W8
	 VFpJ3oZHDwICfoior4gnEW6J0yripJxT2csAho5tOO2GiCQWx5F93iFzZkmdOtQig9zCf
	 rzuzyIPGWbSL8PCgzOwSqZAPzl7fOfGeNXmWxnfN8rT0MOBetHN1mQeWYOFy30brDT5Hn
	 U/CwB3grFYmStmXb2vYjGRCgG3W1YHrQnFKqsMK1kWqUAnjWADWpaGIaPs/DHS1eaDDM0
	 IuT4KfJwdSC+qNckewQ8YdJYGb0rFgeAhx6UlIvlOlSkUGi/D8op0aJUJxqXLZrFUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sFwcEeWmOuyltCdPNaqrNsfX5tSq9cPROxykn65OkkQ=;
	b=AazkXtyw4ojuYtwTn42mPNwbdMxWNBs89GB18VKaxeQQJJDagLC23Up7qyHgXiicvgju
	 c48VD15mg7bq087JWkiYoum3hkx9z66SIf6UqcEVwm+sDv8VaWMR+Y3PUHmbJ7CZQ/9g8
	 bOADQhkp7/zzclvRB9PCnd29isBU+cUfzknfM/HuwAPpqSaFVXVG4+Hmp4jDh9FLzkHv1
	 b/ZXCSyEfxj3CffIR0aqsC4kXh31IJkvolgaeR9pkpFbs9jbLuaPppOcS1MkVUqrRZM6d
	 GGh4OJ1gHgMXXKqJOD/NZc6VcwerE2u7RcWHo2fRCnCZVewc9QqHWmn3s4bBO1NpFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xPs5DHnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4B4606A32C;
	Wed, 16 Dec 2026 15:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xPs5DHnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2CA1F01565;
	Wed, 16 Dec 2026 15:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435568;
	bh=sFwcEeWmOuyltCdPNaqrNsfX5tSq9cPROxykn65OkkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xPs5DHnNqRIja+gtaAwgxytIoOKN4VVAc/ox8dyjPYIRv6J8nKhaCD1ieTnwn4eG5
	 kfJ+a93mVHntQT5jaxeMj1menQagp441TbpbB7jBkinCD58j5z5ANltWwFVu9c9fs6
	 lHMie8q093DwmNcRgXLXnurxuUikxZ0uePaSTfH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: [PATCH 7.3 0747/1124] usb: gadget: f_hid: keep GET_REPORT request across disable
Date: Wed, 16 Dec 2026 15:48:08 +0100
Message-ID: <20261216145401.502483288@linuxfoundation.org>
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
@@ -1605,6 +1620,7 @@ static void hidg_unbind(struct usb_confi
 
 	cdev_device_del(hidg->cdev, &hidg->dev);
 	destroy_workqueue(hidg->workqueue);
+	usb_ep_free_request(c->cdev->gadget->ep0, hidg->get_req);
 	usb_free_all_descriptors(f);
 }
 


