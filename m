Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385677;
	b=C4JRAnxvYFALEHMaMVbOEItINm78w3qj3fCIN0pDQC1Driikzn5yVjlYmVRemE6GWb2X
	 g6ItYkrWkOhYe2V09l8eUktsuZT/PYWUenRa9i+E5f/3qrKgjxppfA1D15Gn+Vy9AzlZ6
	 mGa9nYXV5lF58BCdAqcS8lgaFGM1xCfq6ybULv8o0Bmo22Y2fvQvdaEoBgwfSm3L+Wry9
	 K1KM3MqhgxwDFP/vucy2o4L49WzL3kd40epCtOLcqTyS/k2vk6neLtsXobE6tYOs9fn4N
	 evfvGsx7dv4ptS17ebYcGLpoKOLOM30lha91TFzmryU8xQqEioz+3k9TknK0k6Ior4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IIIKDGmVykhhLk9W2onAnLRIm1l6kGpRpxra1C4/LtQ=;
	b=osIWNxmpvpQbzF3oLZsEuYIMqDfLx3PSTvfpdAvFV7ms+2bvVa2gM9Ifbul419tt0nSE
	 nS4d88IrMYjgh4uAfR/W9HEyZpm9WuW7jw7RDUQ50qXO4PzFcpzYfTSRV/HBjtBM1bw90
	 dJsEEj0rKTsE960c+y7oaAGDwDDp8zW6pu46Qox5wodmZ1bGBHoVeDNWNUXSZVQQhn8uC
	 UUQeNdU5GWNePZvmoz+pKckA1T7c1XHE5mIu3D5cpo8ao6xPDxeYV/tD3pbbRfSKZBxAi
	 4mKKdfLoxM15eW0OLCyOmtq9CCZomQMXR4kcy2h2dtbU3drM4GXrJaKxu6IByDCfoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWxhWzFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A483606A33D;
	Fri,  4 Dec 2026 12:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWxhWzFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97A21F00939;
	Fri,  4 Dec 2026 12:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385677;
	bh=IIIKDGmVykhhLk9W2onAnLRIm1l6kGpRpxra1C4/LtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWxhWzFaZ2+j0/4PDw2PQg2JJUvj17f+yc85wZjIazwi6lsp60QbvP1YZOoYjJRCH
	 MS2+FsoY77YTKDLYVeCEc7O10bkh8P+0WFbkwRHj0XrSzg5Ix95wm79CCYp3SqEFod
	 shMFgEI3it2QBtrhjSBMGddnZ5jE1Yb6i2G42OH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Sonali Pradhan <sonalipradhan@google.com>
Subject: [PATCH 6.6 0649/1167] usb: gadget: f_midi: fix UAF race during IN request handling
Date: Fri,  4 Dec 2026 19:01:16 +0900
Message-ID: <20261204100718.960656344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Sonali Pradhan <sonalipradhan@google.com>

commit 78a8d6537f1de34770e460edee360b556ef40427 upstream.

f_midi_disable() drains and frees pre-allocated IN requests from
in_req_fifo without holding midi->transmit_lock. If f_midi_transmit()
runs concurrently on the workqueue, f_midi_do_transmit() can peek a
request from in_req_fifo and write into its buffer while
f_midi_disable() frees it, leading to a use-after-free.

Additionally, when usb_ep_queue() fails in f_midi_do_transmit() (such
as with -ESHUTDOWN when the endpoint is disabled concurrently), it
resets req->length = 0 and returns active instead of the error code,
causing the do-while loop in f_midi_transmit() to keep spinning under
midi->transmit_lock until the substream is drained.

Fix this by acquiring midi->transmit_lock in f_midi_disable() while
releasing IN requests from in_req_fifo, and returning the error code
from f_midi_do_transmit() when usb_ep_queue() fails so f_midi_transmit()
aborts immediately and drops active substreams.

Fixes: e1e3d7ec5da3 ("usb: gadget: f_midi: pre-allocate IN requests")
Cc: stable <stable@kernel.org>
Signed-off-by: Sonali Pradhan <sonalipradhan@google.com>
Link: https://patch.msgid.link/20261028074821.579450-1-sonalipradhan@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_midi.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -419,6 +419,7 @@ static void f_midi_disable(struct usb_fu
 	struct f_midi *midi = func_to_midi(f);
 	struct usb_composite_dev *cdev = f->config->cdev;
 	struct usb_request *req = NULL;
+	unsigned long flags;
 
 	DBG(cdev, "disable\n");
 
@@ -430,8 +431,10 @@ static void f_midi_disable(struct usb_fu
 	usb_ep_disable(midi->out_ep);
 
 	/* release IN requests */
+	spin_lock_irqsave(&midi->transmit_lock, flags);
 	while (kfifo_get(&midi->in_req_fifo, &req))
 		free_ep_req(midi->in_ep, req);
+	spin_unlock_irqrestore(&midi->transmit_lock, flags);
 
 	f_midi_drop_out_substreams(midi);
 }
@@ -660,6 +663,7 @@ static int f_midi_do_transmit(struct f_m
 		ERROR(midi, "%s failed to queue req: %d\n",
 		      midi->in_ep->name, err);
 		req->length = 0; /* Re-use request next time. */
+		return err;
 	} else {
 		/* Upon success, put request at the back of the queue. */
 		kfifo_skip(&midi->in_req_fifo);


