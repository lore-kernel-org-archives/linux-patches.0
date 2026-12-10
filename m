Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916790;
	b=Vd69+9ouce0YHcB8EgdqVN9CwkzWGeYraRhbacjoZsf3KpSdWqcjEWVBqioiJhbCboaY
	 +zkhgTWx6H5LxA6/wOmwZLH8YxFpp3jfiRmUuAgn+wnOycrwPsDwuWWJ04Geqxm2lZbw5
	 Gh98m9FwXGI8hL4j5+sW3fETr3t1zeBM/+DrZBkFsSMx++uE6wntGxke2ReGo6HZeOTaS
	 upVN9vN0zapgRXS8eDF0BWSm6ez6xOMHbB0NYMVcDgYNuvml+8Oo+e75GtZZD9XUP+U0Q
	 8g2EDb5TYgep0Ct2zhB5457ObKIbn3k9aG1z7cZpFoOh8g/EEv+mubp1aS7ZNum4QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWcXlj2fxB9Z+1j56cKN9Wf7CE9zBmPs6T0qSpgJKbc=;
	b=dvS16JfQ3zDPSslJxJKFXgxT4kuCe+TZXikOyJtHoyUWDqJlWA/pqsixZ8czfl5tGqbs
	 GfGqE7NrhjDCIDUmSkalOudQ1HEaS2hL803EyXpXHblwmMb8oJ7AydzbdiTDy+cSkojhJ
	 YXeiCQrP7rzNhG9c1ZFw7WESmxGiW1NRFgz6BRWMYVV+8k9Ji7pT6kHZ+YHbkuIM/LDoC
	 DbR3R8hTwZI9rgQhvgw53dmfx8r9M43G3+P+yMh7JTPhG56ZTDBQMxohE8UmICScMfrHl
	 s8ZbEMdJNLa9GLV4xEXNl7U9fAM/H8za7l0GR1LVqzwPSrtc0Bq996hd64uSkXH3NMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a32q6GDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CA8606A31A;
	Thu, 10 Dec 2026 15:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a32q6GDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F461F0092B;
	Thu, 10 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916790;
	bh=cWcXlj2fxB9Z+1j56cKN9Wf7CE9zBmPs6T0qSpgJKbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a32q6GDJu2PTsSJd/kh9TRKXolCMjVKSXYdjnhGQjYGAp9ekJhzXMmuXfcKEG3xLw
	 8RDj+r+ASDBlK2kayWkb7tweZcrEz0l9h7HQWz3sxcO5DEgQIY+4ZL9E+jevOwpVAE
	 tD+UnTipQjFCRCtH9QKM3ABAlJ5qVhEUIInJqBR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 500/502] usb: renesas_usbhs: link URBs with interrupts disabled
Date: Thu, 10 Dec 2026 14:40:48 +0100
Message-ID: <20261210134036.374580895@linuxfoundation.org>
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


