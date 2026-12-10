Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911538;
	b=UrGjFBd2dIR1hIuWw5EzzbPym10UCwMNB1GnZkL3en0kJK+7YUT0Bjqfv4uFdPzQzY38
	 VY6EXrQUNuWJgjeoyQmmf7P5ITwmYoytpQyefVFgHzKLYqqur95M7YASEa5ostKOlNMgs
	 XehbQVfnbbIoF6C5RaWBnZB1imlcGQUfVWbWg2ELve7dig2KODV/TNyfkbCP/nKzC3Uxj
	 KU3bL3AB47szxO55eqtAxalpXdXarvso3AgR4uczVbjPyWQekETNUadHQIRjjvXmlqA51
	 Nf4ghctKcjxGVDOdIbZZyZGKv5V5mFZSNyD6rJ5GBVQ82+fEtzjfVMChHM/jy0jNzkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Q2VpAtaolckdb50/S8l2v+9rd5sXIOkgIcZBIt7fLU=;
	b=p1v1o7OG/RqcSAUSZFazZcn+bsYXOxwqynSjFTfg0NG4mcndONQnyeTO/aDQQrYpUIm0
	 f2RW0N5Yk65N/JyFPVIP2CaP0K6j23zQwUNo8T0q2+Vc/rnHhEw7oLs1/PfDSB1p7xANm
	 FmhGcld7GXh6i6Vk3xjZygz9leBeasvhajnf9kiF7cUfzIsR8fGm59dll7cMIB9QECmml
	 9zX5nzPlG+7zBmtk1K7zy31UwYi0iOiAxfth5Q+oZjpHrUbo8jtT40VxkphEF8ZERIoqF
	 DkwwiqdgU0wG37vxW9YfhgZB+TdSB896+C3vSy4l3a4+pDO3V1uob9ngmsEZHNxjmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CKl71Xiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1390C606A32F;
	Thu, 10 Dec 2026 14:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CKl71Xiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655661F00A14;
	Thu, 10 Dec 2026 14:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911537;
	bh=1Q2VpAtaolckdb50/S8l2v+9rd5sXIOkgIcZBIt7fLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKl71XiuNRtgqm6vI5GMDsqBZ0e/o6uIcdYQaCX+SA5SeeGBjdRU7n/lzlTFEC6pJ
	 tCw6EK17Cf/aUdxP6TwlXZ+qqK322zbrCZFdT+eSZku5SgbX5EQYcq0CQNafiLsys9
	 BzIZtrFIBTJ6aKECh2CdbeEZx+S9sOWNRnupD6dQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 502/509] usb: renesas_usbhs: link URBs with interrupts disabled
Date: Thu, 10 Dec 2026 14:40:49 +0100
Message-ID: <20261210134036.664113805@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 7b7f7dd39b967156dfbd49631a8ca3ff641b3653 upstream.

usb_hcd_link_urb_to_ep() and usb_hcd_unlink_urb_from_ep() are to be
called under the lock of the host controller driver, with interrupts
disabled. They take hcd_urb_list_lock with a plain spin_lock().

usbhsh_urb_enqueue() calls the first one without any lock, with
interrupts enabled if the URB was submitted from process context.
usbhsh_queue_done() calls the second one, mostly from the interrupt
handler of the controller.

The host mode is used on a uniprocessor board, where the spinlock is
nothing. There the interrupt for a finished URB can come in the middle of
the list_add_tail() for the next URB of the same endpoint, and its
list_del_init() leaves the list of the endpoint corrupted. On an SMP
kernel the CPU would wait for itself instead.

usbhsh_queue_done() is also called from usbhsh_urb_dequeue() with
interrupts enabled.

Take the lock of the driver around both calls.

Fixes: 034d7c13a79c ("usb: gadget: renesas_usbhs: add mod_host support")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-16-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/renesas_usbhs/mod_host.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/usb/renesas_usbhs/mod_host.c
+++ b/drivers/usb/renesas_usbhs/mod_host.c
@@ -633,6 +633,7 @@ static void usbhsh_queue_done(struct usb
 	struct usb_hcd *hcd = usbhsh_hpriv_to_hcd(hpriv);
 	struct urb *urb = ureq->urb;
 	struct device *dev = usbhs_priv_to_dev(priv);
+	unsigned long flags;
 	int status = 0;
 
 	dev_dbg(dev, "%s\n", __func__);
@@ -652,7 +653,10 @@ static void usbhsh_queue_done(struct usb
 
 	usbhsh_pipe_detach(hpriv, usbhsh_ep_to_uep(urb->ep));
 
+	usbhs_lock(priv, flags);
 	usb_hcd_unlink_urb_from_ep(hcd, urb);
+	usbhs_unlock(priv, flags);
+
 	usb_hcd_giveback_urb(hcd, urb, status);
 }
 
@@ -955,6 +959,7 @@ static int usbhsh_urb_enqueue(struct usb
 	struct usb_host_endpoint *ep = urb->ep;
 	struct usbhsh_device *new_udev = NULL;
 	int is_dir_in = usb_pipein(urb->pipe);
+	unsigned long flags;
 	int ret;
 
 	dev_dbg(dev, "%s (%s)\n", __func__, is_dir_in ? "in" : "out");
@@ -965,7 +970,9 @@ static int usbhsh_urb_enqueue(struct usb
 		goto usbhsh_urb_enqueue_error_not_linked;
 	}
 
+	usbhs_lock(priv, flags);
 	ret = usb_hcd_link_urb_to_ep(hcd, urb);
+	usbhs_unlock(priv, flags);
 	if (ret) {
 		dev_err(dev, "urb link failed\n");
 		goto usbhsh_urb_enqueue_error_not_linked;


