Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445349;
	b=ugVXUaV739dSZABVgWJNb5oVDMxRLmQ1DBXeY25IYYbZz9S2M/H5b+8Axo8Na/YPxqoL
	 k1LpKkNC4MM2bonlTbv/XuZurQH08+9lqPSB4cUyogZbSAJYlvwVTouzQQP/bOwVmnYMn
	 C3X/lQReRMDc4+v1mKGlhhGkiquxe1FxR940SalhuH2m8JK87Yq5Aemzzx4GAtC1XUUAX
	 ZKZAn4VoEdaigRhkI1RvsSEUNLRz8nvO4xjnh+6cUFdTA2w3j5akd7UYhiMDkpp3QgN/9
	 0w8dA5JGgq3j3ynERBMRTywso/kWBGxTDuP25Sdqbm9ViI35FA7j7EQGfO1FJj0pz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFqvGJlnNkN602Ut7aJ7kRgxY7LhdOIFL7bfHSMlhng=;
	b=OLtTVWoiodomaiGr8VCil9pQYX5R++docMNE56N2wFIN3jlyF8mije8BtfSnsutMPTr9
	 o4YbJnMvPIizqewhREYExPsAinfrPSqLtdXHbIrS+W78Ms3eH1CxZuzPaHMYCacQnHfGe
	 IYrHaiGQ8NoasG2ZZ1sHgqsQXjSOtaRpAqIDA3DwbHdAvsCvAhTOvq5XdyiZTzP5BJMYP
	 9ui/F3ECyB+bLfjTZoR048G1YR922eW+XVY1ia678KHS+15A6RrorJNjVUOd9pR8T+3g0
	 N0d6MBzkAqxmYwHhLSRqPIxD+YaoARkBOaxm/6TD5SEqZG7MwAXZkHXIrcj/gSu1chw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX7oRmCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3019606A31D;
	Wed, 16 Dec 2026 18:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX7oRmCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218A71F00936;
	Wed, 16 Dec 2026 18:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445349;
	bh=JFqvGJlnNkN602Ut7aJ7kRgxY7LhdOIFL7bfHSMlhng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SX7oRmCl70x/4rZ6fyZNX3Ik3k14u55Se19xgEXboqEbp5YBrFM4ObW3Wr1B2VNCr
	 xmTVzzN0tnxtL7AC7MH67Kf0n/ii2zbmbMWGnpeL/MVWuFoViAkSBtmPchojRy2oEC
	 Mayr/A8TCR7YpN9Wnb/7ZQ2oaCRxpwx1rP+cHUTo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.1 429/540] usb: gadget: f_printer: use the active RX list in soft reset
Date: Wed, 16 Dec 2026 15:51:26 +0100
Message-ID: <20261216145258.151391640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -937,8 +937,8 @@ static void printer_soft_reset(struct pr
 	}
 
 	while (likely(!(list_empty(&dev->rx_reqs_active)))) {
-		req = container_of(dev->rx_buffers.next, struct usb_request,
-				list);
+		req = list_first_entry(&dev->rx_reqs_active,
+				       struct usb_request, list);
 		list_del_init(&req->list);
 		list_add(&req->list, &dev->rx_reqs);
 	}


