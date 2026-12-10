Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918054;
	b=G2F+xTTVUfPZlSHlXsZVpg2GkpSDL8E1JmzHkhcQaGb/0lhUGV615UzekuZheQBTtYzZ
	 FPNNViYqf9/GAULdXldF/xxClo0pkHZWGV8PJzXa6Humzslt/hof1+pASL+wiNsen+S+G
	 bRgqKOB7k7xfl+BBgakofrXQ+fH9BT3/XzLy2T2a01IQBfLTSxVitaayhJQ7g9TAqioWn
	 dz2fmm25JibQQMatcOH2RHOld1I7Hmzl3rAJGKeU7EPFEcGsYID5yHJwWw5mpEbU2Zgru
	 BJUsrxpXpCIz64o1iHehETWZkq+2J/SH+yabUQ0Hb1JlIQRmy39lh6J1n2wFDQNG2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQNZVSF1YkLKmJbtiXpehfVy0C9H0D+QZy6ygFH8gjc=;
	b=ISEvkxRWOWf6exCO+kCiyO9bAO9KmYZhdO1UtYHb9B+3gx2y9LeHizdB3Izy+JHhwQmZ
	 tklvOM15d444/R5SmaLM6RsAlxLhDK5TwgBMWbhf1UWBQTsL6QTBFB5JQPhtWDbUOGVf3
	 XCrLdHbIx9aHJ5Ly8/uYDcuBBBmVOr7ObeHmo57VIPi/oJIzi+tZne99C4Cga3pXsA9fh
	 xJoac60ZaSdsKe/ItZJ3bKzHJLPqNUOEWKrSH6npPhey/V5Dnl2Byu5XunIF5SrY6cnqa
	 jj/od5mdlV+BlNZSOtelKZb3b6KlCsIOB6kdePDAE+4I6Ka5DxjVr39Vox+vNC/uT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNqf4fmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABA2606A329;
	Thu, 10 Dec 2026 15:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNqf4fmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038651F00A04;
	Thu, 10 Dec 2026 15:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918053;
	bh=kQNZVSF1YkLKmJbtiXpehfVy0C9H0D+QZy6ygFH8gjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNqf4fmjskNHtfBX5VUOfslDbpKCpCuH6Jxs8o4YvcKT/UzeGduZPqOkq9cUi+iDV
	 W59Qki9m+lqk+CJ59bK0wo1KdWrqJXofHkkTE++6queeQGQLVmIVIu4UaIKVwuZkJV
	 Nm2/VcOWHZo69yxRfIhi8nM4bbWaEP7CNcVrT3P0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 441/443] usb: renesas_usbhs: link URBs with interrupts disabled
Date: Thu, 10 Dec 2026 14:40:44 +0100
Message-ID: <20261210134031.792935229@linuxfoundation.org>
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


