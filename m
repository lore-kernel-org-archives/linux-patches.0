Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441843;
	b=PKFahA6w6WDN8Xxpl097HH7yqDbGPPojyc2asTxov8RdL+RVBtblOAavNngemM/wv5wH
	 KvWtZ/5LuBP8pahQJ2yPpB/1upvG6m985EQs/GTumRpIZ563OgLGJZ3tW4QTxB5MbKPEu
	 066zvSf2hOMy0brgS27OBXyyNfjkCODrEnUz7BvbM0Y9kRsi1v4KHwlzuIO1/MJwg+YQo
	 NnpHtqjogtelbWNQ5q7giNIBL5FOSudjKydXim5o5c/04olMh8YL0QefPmKZOQZkbJCnv
	 J1JmsxwutznQRY+wbfGEJvx/aY43XyrJrHGzol2oHQV9bI3ZOjAidR953bIbblTjjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+nSSkA1G3UQANF2oeRzcYARvQKu7kCcvBSx/gHTBcjM=;
	b=l/8HQzHv7n3C2MWa4NT7qcwOi14VUGaYDdBmQ3vZtgXIGaRxDnNLpzyMprjJV8kk09fT
	 L7izhbT7KwUac/gavH9n3ePVBp0E5/IqVDbAmHGdA0XuiaxUma8eH4RJPq0VL9m/YOjFS
	 8MzfMb/ciYfQqYX+40ARJ/LBDa9MUjofgZa9LQWiX+hr5oD4dcLAN87Vx778UZTILRfx+
	 j6fD/dxeKuE0UqregQCc/H+MQC8xBMoLirRMiHuSDFJekh3Fv/pYaclWSh4zwRE4XUZOo
	 RbTcNVQYp++dZGYDBecijF1aiJC+X5wYSp9Y3Kd8+jE+2nYAA2z8N69N0uN5Cih7Rjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zrlik0bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A0D606A31D;
	Wed, 16 Dec 2026 17:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zrlik0bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D678D1F01562;
	Wed, 16 Dec 2026 17:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441843;
	bh=+nSSkA1G3UQANF2oeRzcYARvQKu7kCcvBSx/gHTBcjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zrlik0bbeA+p4hggcV/FmVEglPaYJzFN2xasjtULDFhFuKCfnjtGDPthDTyDGvJRm
	 aL1UDpGNYvi1m9tVrXLEYwy5oP2PZYpMoK+HkfGAhdsWPkYctqiAAFoacmnma5qKau
	 1x/5oBTfPqaBuVlKXhjQOb/JirwAhvSJahg7SUAc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.12 569/747] usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
Date: Wed, 16 Dec 2026 15:50:39 +0100
Message-ID: <20261216145321.062602961@linuxfoundation.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

commit 2e46e41432edc540bb5e47a3e0b76a5892cd7ec9 upstream.

The GET_DEVICE_ID request handler in printer_func_setup() copies
the configfs-provided pnp_string into the EP0 request buffer.

The pnp_string length is bounded by the configfs page size, but
is not limited by the size of the EP0 buffer. Since the first
two bytes of the buffer are used for the length field, a
pnp_string longer than USB_COMP_EP0_BUFSIZ - 2 causes memcpy()
to write beyond the end of the EP0 buffer.

Limit the copied string length to USB_COMP_EP0_BUFSIZ - 2,
ensuring that both the length field and the string fit within
the EP0 buffer.

Fixes: 24b7ba2f88e0 ("usb: gadget: function: fix dangling pnp_string in f_printer.c")
Cc: stable <stable@kernel.org>
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Link: https://patch.msgid.link/20261105092712.27838-1-fangxy@xiaopeng.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_printer.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1034,7 +1034,8 @@ static int printer_func_setup(struct usb
 				value = 0;
 				break;
 			}
-			value = strlen(*dev->pnp_string);
+			value = min_t(int, strlen(*dev->pnp_string),
+				      USB_COMP_EP0_BUFSIZ - 2);
 			buf[0] = (value >> 8) & 0xFF;
 			buf[1] = value & 0xFF;
 			memcpy(buf + 2, *dev->pnp_string, value);


