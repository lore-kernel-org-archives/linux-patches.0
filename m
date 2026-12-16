Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436021;
	b=GxWEfOjaSiW1FCaGJQ3QMOfX28y6EbGfiKDnaPYo2FZJBLSbqq7MMA1c7kUo4UqU0F6j
	 th7EdHsdCOBtm+3nUDDnJcN/Q5XSy60jhv9xRpWIqSCEOByXjlGVQ6XtBQ47ggTIpSXRZ
	 L2rux84+cvUuocWN9/3yvlaRT9R6Gq9HVKU6dzYNL7lGcJd6xdbrijZnyVt7evhlkDOp1
	 RSb2ECiiG7kk3enYRPHoh0Cw2yJUFA6Lcuh2miMm5lL/gfk0EAjsKsXTAfZGB48Ufbi0d
	 bkT/LdMzPjPIzUaA7V1MXA69mqS0D6JMZna4ETSaQiymfLVpJxQZ6ZfBwSz3Yw1GBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdBL0pCYwRLz483lIVGIg4pQ+FwlyT1/wk4BFtjZZrk=;
	b=HAvXs/yjxMq8eA+c2ut9+Mwss1k8/IT2yvBw8QUfXA85dTt0mcUcmfpJWySClNTRdpi3
	 oOwkja9dLOb65w1Tn6kLHg1XcT9T322zmvKlB/rEaxOTnCW6BWbFnF1TYpJwVQcJn8vJn
	 RQe7mIbrEXUIWXTEuVNGYUM1XIQt1ArxO2xzBRGCklAfpF9KU6HX1+ihdMUNBACa1ciI+
	 7F/YL3imIgOciZuD/RURcZeey0cMDmx/j4on4G6Cz9E7hqj74/KpEjtPIpDbgBmraWxYr
	 Eak1srgYtTnPb8pQ/2VZUiiKu0gj8CP7pDAM+4ePZdK1DyMFp7CNZZIF6B2VBCqAARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rTzeOA6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117BD606A321;
	Wed, 16 Dec 2026 15:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rTzeOA6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D4D1F00936;
	Wed, 16 Dec 2026 15:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436020;
	bh=hdBL0pCYwRLz483lIVGIg4pQ+FwlyT1/wk4BFtjZZrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rTzeOA6F9g8tTL0sAxXPG5VbxoOufIxSQI58OCfpE9WIudex7OkxymCB+Zw0ny47+
	 4TOtnNKEIvf7EmEITytrlm4l+cdr0/LZCvdiMj9shyyPdkZJvalH3ZL4+Uhcypn4sZ
	 vXfa8jVzQ2ij5aaKhwaBVWVXcvRB8weWoIdZakuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0900/1124] memstick: r592: shut down the detect timer on removal
Date: Wed, 16 Dec 2026 15:50:41 +0100
Message-ID: <20261216145405.331191543@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 3552d128d3d31c2102061e11cdac3468cf3bb592 upstream.

r592_remove() deletes detect_timer before freeing the interrupt.
A card insertion or removal interrupt can re-arm it in between,
allowing r592_detect_timer() to access unmapped registers and queue
media_checker work on the freed host.

Use timer_shutdown_sync() to wait for the callback and prevent
re-arming. Keep timer_delete_sync() in r592_suspend(), since the
timer is needed again after resume.

Found by a static analysis tool under development.

Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to race condition")
Cc: stable@vger.kernel.org
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/host/r592.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/host/r592.c
+++ b/drivers/memstick/host/r592.c
@@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *
 	/* Stop the processing thread.
 	That ensures that we won't take any more requests */
 	kthread_stop(dev->io_thread);
-	timer_delete_sync(&dev->detect_timer);
+	timer_shutdown_sync(&dev->detect_timer);
 	r592_enable_device(dev, false);
 
 	while (!error && dev->req) {


