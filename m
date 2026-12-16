Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441832;
	b=urT517DmbLEwHgwm+KnUQsHPzxtlQHXN+kfvUgplSyGtlRaIqBx8+ix3nosB5YomFYEF
	 pxqzkz+BwFUIiiecoYr5HWslwsvpmEN4cBLNPFTf+bmqwncgSmnnixMqkIWJFl6A3ZY9h
	 6AR61V4gUAUKzYEe/qlby/L2ASv8PHLK9KO33QkMr/U1yIh83Wxs5Be14FR36aSoNdW42
	 dyxXZIf+r2qDpBreHJvUDX3jIJK3ixmYB89ZG57I9yUU7LxhlfGCByidr26WQgDaMaf7W
	 wnXs2UB4qKJ7WBdGWoo0b7se1MIHBobtMkCcsops/RxG4cZ8rxoVv4AP32PjdyQ9xOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LHMvI3wzEFbUHGBNHPVv0peFdvfyqF0t2PUcDTsP8Q=;
	b=3Y/nbwmxXRQeVjUQZmySfNB+uEnVZGgOLb4PTZ3oP5RhRbRtcAudfKuPUWMVwGMICfgN
	 zGm/1lAvBukwiyIUIa+TE4i0PCLg8AXyL4/HSQzB73ezVlICyyfbXEtAOmMw/5X1p5myD
	 ddDpMlvZItOD7YpA5+yvYs/V9acWgGlObTUw+QuYqCkCMkiFJiClK+WOxwKO7ngB0q1wF
	 J7IjcBOu/qFccDtRFwqCkGioy5FovOzH/lrIj24MGLA03JO/pCmt1einw7/qm4vlnhYsS
	 r8ObkxTnVQsgXRzGB3C550j1asmpCAmj1Du+LXNVZFi2oxbzUB5ZX2FWDxvdR5fNzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dHgjWnUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40ED606A31D;
	Wed, 16 Dec 2026 17:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dHgjWnUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DAD1F01562;
	Wed, 16 Dec 2026 17:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441832;
	bh=9LHMvI3wzEFbUHGBNHPVv0peFdvfyqF0t2PUcDTsP8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHgjWnUfwEFe2YvR7qQiWML2M5pP5qa0NNvkFYW9E7Io2tsYxKmyCaqV1mbFd6aw4
	 /0csDD1/QUwVsl+gYj2CC8caV6BdevYqi+3n6ULTdorcs8dxrd/PrghTpGBBRCNQcH
	 QNq4MCPTco/AxqKA88A0uqdQWYdCfghM2EKNEfiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 566/747] usb: gadget: f_printer: use the active RX list in soft reset
Date: Wed, 16 Dec 2026 15:50:36 +0100
Message-ID: <20261216145320.993675548@linuxfoundation.org>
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

From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>

commit b1b2382b2df42e5ea347b952ea7211aed7853cd3 upstream.

printer_soft_reset() tests rx_reqs_active in its second draining loop but
retrieves the next entry from rx_buffers. If rx_reqs_active is non-empty
after endpoint shutdown, this operates on the wrong list and never removes
the active entry, leading to list corruption and a non-terminating loop.

Retrieve the request from the list named by the loop condition.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable <stable@kernel.org>
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260915125657.2849779-1-qwe.aldo@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_printer.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -940,8 +940,8 @@ static void printer_soft_reset(struct pr
 	}
 
 	while (likely(!(list_empty(&dev->rx_reqs_active)))) {
-		req = container_of(dev->rx_buffers.next, struct usb_request,
-				list);
+		req = list_first_entry(&dev->rx_reqs_active,
+				       struct usb_request, list);
 		list_del_init(&req->list);
 		list_add(&req->list, &dev->rx_reqs);
 	}


