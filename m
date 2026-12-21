Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869511;
	b=FkZR7oCsLCmUKa//YMIxF1s/Ye07Ucj5ye98y2s4FBhNUo9plS+IbkaZyFbDiRJj3j+m
	 BJini3yyzPKGFJFKQui0wYgpcrBm0FRyKq9t3ehsF0LqpEEbO1eqAAjAjPkNCkcIgyku+
	 FgKpqpUVBKBGjHwQAYNguA3ZnNCCZV8MpR9OH8fYFRA4pDQHXui34sdHMXL/rcvv2dMe4
	 nlMmJs69skyIBpVzbQ7If+jZIQ0W7ZdyOHtTQBRchaOimCGWbHBP17+zousPST7yOal33
	 WmN7JgAD60+BSxkGjz/60EfNFTJCIDhGm73eKlDfDU+MAyV57RjrDJHKBZ617kCJW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GBsWpKCFAQBhLRhAYBOuLsewrVOptrkTBNLPOu5j4rc=;
	b=KDPkZZxfd+akE9is2Qh3JUNTJbEoDTIvx8WXuZtJijB+e126EzKxfCaV5srE/cUQA5ew
	 H3RdpIh1b3Luikt7EgFX79EjUw25n8w4dhKoLrLgFQcjp1CiHEKB31/3BeTZnraBKhVEl
	 xTXtJFgInqlyYG8diVRHNIuuncoZGwM3qGddpzGpvPFvYNQzlLkY2OEsJ/kVqTga6tRCn
	 iF0CpStNeVzXAzF8xglvEcgbhznhbJk0qTG6U0MpUbDBsyTMYc6bPNA+u0fYfm+GJqEzn
	 DauXm9dtnPvBSSjFc8d9cegRr7GRfQJhMCEVvknpnkx2t+M7Tr0YXf1AGLSXoNVWFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ImCvDSkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC040606A339;
	Mon, 21 Dec 2026 16:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ImCvDSkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5430F1F000DE;
	Mon, 21 Dec 2026 16:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869510;
	bh=GBsWpKCFAQBhLRhAYBOuLsewrVOptrkTBNLPOu5j4rc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ImCvDSkQZnyGh4k3SmdmxWDhKlU1zyu0tza1vgBkrMKe+Xre4PWweQmNGjDkLBu0h
	 Hlv4alIu5Hmvi0i6mKoWYaOLHh23T4K3/R8TTfmZe/HvvdtDrU88VkpRx0AEI7cRPs
	 hkJVA7NuYiMC+QMlcY/KgcvgvHvvPM7W1o2fr6TM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 6.18 064/336] firewire: ohci: Cancel isochronous work before freeing context
Date: Mon, 21 Dec 2026 16:50:05 +0100
Message-ID: <20261221155104.816383626@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 8d1019d3c3b8f81d620a64e2f7d0e7a24ceb6b42 upstream.

Closing a FireWire device file without a prior stop ioctl calls
ohci_free_iso_context(), which stops the hardware context and frees the
DMA descriptors and header buffer without cancelling base->work.  A
pending or running isochronous work item can then dereference freed DMA
descriptors, a NULL header pointer, or the freed client context.

Call disable_work_sync(&base->work) after ohci_stop_iso() and before
releasing context resources in ohci_free_iso_context().

Fixes: 5390813c34d7 ("firewire: ohci: operate IT/IR events in sleepable work process instead of tasklet softIRQ")
Closes: https://sashiko.dev/#/bug/linux-0c5cd604-ac91-4eff-9f79-d0184ce723a3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261211095650.3293141-8-lee@kernel.org
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/ohci.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3079,6 +3079,7 @@ static void ohci_free_iso_context(struct
 	int index;
 
 	ohci_stop_iso(base);
+	disable_work_sync(&base->work);
 	context_release(&ctx->context);
 	free_page((unsigned long)ctx->header);
 


