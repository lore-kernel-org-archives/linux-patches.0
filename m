Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443735;
	b=aneTIwX5B9e+nyyz5mg1R/yZ2iW9OB9gVj4rjB/ZuM3Qz4sU1O8SwlSy029+97wvdwcy
	 jvUbo7UcgpjYvyxSO0BK/Y3KQ+tNNzHEQ8jnLu+fEAJ+w73SmVQNXCs3dQXOnEZLbHi1r
	 /aClckHj4/enPC0+AAKOaIgGl1G17VQjeROEsz3zfGbUOeMaOaOsTNWLumhNq0YUZAk0K
	 WVEcXC27be0XXctY5/Cd0Xi10esG4kaMow9xe+U/llS8foJuaity1R9iYNv2ASVDx9u4u
	 1CavC45ejY4Fu4Kjck5zGyTvpkhlyaLlALcCHEGsgcRVKSu6tWXnIEJyoTBWZ+zJX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dvXhg0D5vFjARLnkAsnLceu/yVHgT4Ryva0vH/NLZgA=;
	b=3qaB7K5GmKZALsRD9pQOZ5pDa7yQgmeIVYfyvFo86/NHYvcJbhZjC4YCNQIU9WoeIJtF
	 KhgoI2+1VBS25/gJ/+cFfn4jf2G3oCAANp04WRUDKT5x0PosZLKnvEk/VYhiO8TG0tNnr
	 BvtvhkDbqcb1sMaGYoDDlf0bcl9Gn/LZLYymEKYQLJGsJMcJfio5UrQ9yiVqfqeHCMHUO
	 EeW+Fme+qD9KF6cQIOf9QmheCa72su3nA6+SwjrZVMBeuUqg7433sD1vZliYCvyiuP9Bk
	 +kxjvyIIAOh+ljhfuzHCWfjkHhxIq5SeqaN1Ty4k5DVxIz3xEvm3ZyAYQggpwbQ2B3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UkWXf9f4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE1D606A32E;
	Wed, 16 Dec 2026 17:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UkWXf9f4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18C31F01566;
	Wed, 16 Dec 2026 17:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443735;
	bh=dvXhg0D5vFjARLnkAsnLceu/yVHgT4Ryva0vH/NLZgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UkWXf9f4v2gyBM5q9CUGuOoWar5KBw3muiIrbVVV3f48ANlCNEUsrphk65OIFmvA6
	 G7sjaAPDFl9yyw7mZbo7uSoeeaC4ay6R8LoudWSAqCnUkxN0z1RzhEuN0FPF5Yjk+l
	 V+YSZ5b3TkgzwKzdnP1cRqcl/D2r0oAOEd+eYWhg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.6 485/631] usb: gadget: f_printer: use the active RX list in soft reset
Date: Wed, 16 Dec 2026 15:51:01 +0100
Message-ID: <20261216145306.974591681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


