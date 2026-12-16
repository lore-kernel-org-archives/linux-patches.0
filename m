Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435590;
	b=3fslJSqnAaM+413lr1j7QImB2zZ7eveJACpelBp4dF7VXKFl+mKK9HPsmVqZFj/5FVdJ
	 dme/66NXNKuMIWntfyClPbKTfi4mzFXobskFaz0XLv1BHBXvOp/qWIBJerNXrtdkux1pu
	 wovnyuIiN2hr1IPjV7ndxvYmy09Wn/nwU8E7aZ0XVZQtXTxEaCFWk9eC31TQnC6cxSxKg
	 5ijgk3PpBIWhvrRM51JETfVyX9vIjbO/o58J7efbpRe060avBF5YFWrZiK4OYiUJrQups
	 cJf7sy0MvGbCftLQihOGJGS5sA0FoRvUeZrmyd/fYsmKxXJ1SHVSgconGASr5xQv1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EGhChYkhqTkslqvLv5i1VjES/haK5o/P7CQ9sNtdnpA=;
	b=EZSsjGwjgQe7LTwBKbRNEJhyNFevXEu8gOUQwPCQMSphx0ozboVgsoS8+ltbANy0bB2C
	 n5Am26omfwPxz3topC30HIlvjF4q3iW2xMvkuyTgUPEIphcIJclaU2OChVLyl+0ASERWC
	 0uD1XOtl3ODLsKbsy/hLZFtVAXZWlNHY9jMbt4sV0zhhAeehYwXrwtsvC6Q+Ej84MFS0t
	 bLRJJpyJjQhXm/IA1aEy/PkU31QIeoJuzNsx2JyZD1yobOTPUn214XaqGSgCv58cJ9HgZ
	 DCh9pVTnPSwIfgcyVUPBy5j0AHYCgFtJdadz0jcwR5tEArjCH6pL7M7YyKJSR+J8/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WsjTluzB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73A5606A31D;
	Wed, 16 Dec 2026 15:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WsjTluzB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E61F1F01562;
	Wed, 16 Dec 2026 15:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435590;
	bh=EGhChYkhqTkslqvLv5i1VjES/haK5o/P7CQ9sNtdnpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WsjTluzBexWQwutAA6mC0buL5uvLpt7LQT94EU2fl3iwkLiXBueMc9eeyYfeWPv0W
	 0ZiWErVpHS0mf0QiOA+bDgyKzJW04UIZiSnVZgKHZm0t1ia4cMixQKGT6Edyc0rV5T
	 BV5z9CcFDnVNRUABku7R2IIs+885MzpDTC/UuMAo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 7.3 0755/1124] usb: gadget: f_printer: use the active RX list in soft reset
Date: Wed, 16 Dec 2026 15:48:16 +0100
Message-ID: <20261216145401.701383997@linuxfoundation.org>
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


