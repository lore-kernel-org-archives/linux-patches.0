Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388404;
	b=tZeO+V5gYzjZVUB0l38CU/dzVvofhYxxBRQY0lXIMshP4NpYwdPrTMjAggTlHPIFRc2t
	 i1w9a98VzdEVh3l8npVkl2YsmnKNyIRNi7Vk3LY+C5I71/ZGTz12R1wS/RTmOhBUS6JIn
	 R117btozrQJcwl1q20MTTS6UYL4IjnV9nfWrw2SE3i6BpXcW01YstOuZJ9f5cVp98c/3/
	 sYPFZVmwjdk4YS8R9Yr4vtPErqn/rOdGhokYu+NPiaWI+wWeKW/wBjwAe5TU+31vYbXmU
	 Dha+OhivzJ0R5R26zJdtxYPZjKBXM3lDVtTu7QA0laaO76xu7q6KVg+z3C9hEKpS8aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rFnpodXJCR0M7UQW9OY6+Ibe/k9DlZbSIZ40IsASCpw=;
	b=yV69XPcUccU9fwagXti7lOzyxSyrdORZYaEkRbV52U1JDqMdgd88x8Cs8A3X4n48Hg/U
	 fWfCRHBWWiQJ1XoDphG1bCVa7LbukJleds/5/58EfbPks2FLvN4dO78KfwTSPXFp2zQAS
	 bBi7XZpiBSbbSr3S4nbSrYk29+b8LQc7A6R3dDe6GE/m9ZqDn+e6BgGr95rXJMqUCJp2J
	 LwO5gM/5eyLS/xHMFpYeWHHi6xFhqwDGrsE13QCylW3xQ8VbGiUBut6NrEKK886FPaKCa
	 JV2gpPKsKTMHCtKGexXKExyRhLmgx5WRQlfQAIWNEMo1eqVEdgKWFwU22MOBg8Dh0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wn9d7at0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A1C606A322;
	Fri,  4 Dec 2026 12:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wn9d7at0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EFE51F000C2;
	Fri,  4 Dec 2026 12:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388404;
	bh=rFnpodXJCR0M7UQW9OY6+Ibe/k9DlZbSIZ40IsASCpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wn9d7at04DmSV+dxERsLdhPLqeG7xo4eHljJZErjyyYLyanMT7H3gHSsz7emtgmql
	 PSdeYKHIlk8S9sXtKYXALjiQncn7jL18dqjZDeUP50ovFhWPyd+Spj+CJ9BJwjYvN/
	 tpMRAlCgwd6PTCt404aBOkrEOAm+cOpThwY8BX6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Sonali Pradhan <sonalipradhan@google.com>
Subject: [PATCH 6.1 0599/1059] usb: gadget: f_midi: fix UAF race during IN request handling
Date: Fri,  4 Dec 2026 19:02:10 +0900
Message-ID: <20261204100659.647156417@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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


