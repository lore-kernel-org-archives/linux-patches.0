Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439387;
	b=0mraC3iCst+A2tabLGgfW59WbDOTHq5rJzaH4Tx0kdmjOMz6WYQTw5Ne5+OzQD2fcuJQ
	 qv3b7gcSiOaDXQznxp7WyxoRsTGT2RC3zd5W047BNR5tApuwPEQJDqTG2wrxLvbClctzW
	 qSJFpnfs8jxtHLS4tsBApYfmG8HXGm2vB3JzCvUtVnF1w2Jg6FiZ5zEwEtX5zpEN18RmZ
	 Vwpwfs3s/Y43QvYIxUFR9jrFRrZhIfRnMnXdOxHwYL50FVXKYDFIMqxgOm8uPaeRrCcNN
	 0L75UWlfD4BvdbM+40u3XHlOSdA8rlmFQF9/YCyOwiKy0pAbT8JY2fE2sUrWtMpOorw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vreOPlR0ofZgfD6vfagzT640KH1N07aBVynORZCZRLE=;
	b=O90K9LamcMgrs5SnKGHCmueRJvq1XMXh3mV32MKGeUOat3Fgq1o/LVSsgNx1tPRqF4+f
	 Axk5c6+AO0717gAcehNwhtdYAndED0DsovXoohNU1Ba6YbhevVfDrm2CLUrgGK/pRmYBc
	 XFZ1pgTJAC9xzF3bVoFZOICmulWEQfwfo30Mpjbxq+5E7OGM8FjxG6kKBZql3+INIZ5Qb
	 qK0u956Pk6JhfV4olgQJVt2cHueOmXsY2vZ4Ti2O/Jr9w49Gl6U7tGATJXXK+YYcZA8nd
	 LAFG5+tSl8FUf8MuIqvkQj2ce4v5JtrhkDuBAYqHJemqi28IJU5xrCbFr+sz5o5Q4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5BgVJ36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A19606A31D;
	Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5BgVJ36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B91F1F00936;
	Wed, 16 Dec 2026 16:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439387;
	bh=vreOPlR0ofZgfD6vfagzT640KH1N07aBVynORZCZRLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5BgVJ36PQeIeKgwBrnmmQflMVBfVP9A7IiuOWuxSOb2FBnmMTNmz2tATN/ZkhWUd
	 RvG+tuRZYKPQhdSsCqakGOeV+6qI9LxEL64AWP3SzsfqynQJF09T53ZlqfaZqOePCw
	 QBdM0D/Mlu+q8nld6untuXFSW0IiYXOMZI1gAha0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.18 641/986] usb: gadget: f_printer: use the active RX list in soft reset
Date: Wed, 16 Dec 2026 15:48:20 +0100
Message-ID: <20261216145344.262106803@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


