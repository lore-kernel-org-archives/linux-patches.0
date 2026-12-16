Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435602;
	b=dPR8OBsF84wuYcvAiYFaT7VNMOWl9sKguzIHfdjUCeemzJri2DN4nPuhPAtHshMT74oy
	 4dE1C+Wi24fXd0qjnOW2Vw1XoXaDqzWXsk+MAGoe1IfeNMgcTSJ1aMYp1jbLEFrTIZOUK
	 DSVmWFQV0Tnaas9ku3AiEERocdP+cGHxZtS3uoBg1lx/+j3+b+P9MlvqBZNckgdDWzbO0
	 4b2gvTsT6DxklHki+B2S6YpuTFRd8CDsOLmgP2RKFK22SMhzRogBzav2RTGMaO4VPnpBx
	 kiQHkCnbhR8ZKfpOQibzI4Se/amZ0rKQ+ZWGazJ3c52gOG1m71MLqR8G2X6L4zCXHcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+T6+mcRkzxoreWovnxGOO7zcSgfEiC3vFt8sq1HvhjI=;
	b=DhSLsTU3VFovUIiQhGCf2if0drnHhaUivliDrqhpqUux9tdo+upDQU40evtyS3tqMSTG
	 ucfUGWaFYebA1IDxcz4NvXMtNo/ZYffowsU6aZ6mzlX7ofnlO6XzWmAwelW1/ohkx0FoU
	 E/siS4i04gZn7EcK1Wed7TQneB6Tv0wFrClpnRUeBeELvzKgFApDYFWC+Y7urJSIMUeMO
	 sS1T5OKGkKju81d+WFTZTM4PnxRtbV9woJeEWpQGWBCamlbOiOYlHifAXFqyRb+TxVYuz
	 lPm6NkytDVul+Vx2jwf4H8ossjK3q2rwqBFGm8xjJPsFDzz86sV/tiKsYyJC08iSFkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XvNOcT/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5FA606A324;
	Wed, 16 Dec 2026 15:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XvNOcT/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB321F01569;
	Wed, 16 Dec 2026 15:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435601;
	bh=+T6+mcRkzxoreWovnxGOO7zcSgfEiC3vFt8sq1HvhjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XvNOcT/kEltelD0bSjXGkN/xQdjonOtmzWbiTH3yDRQULOVNWtVwtYoiDonUgPMrN
	 jn2qSIYcup8axI+kBxOFxV0NRj8dnmlhpAqABRYS61amGTCDJjF7A6Gk7cRSXdFGjz
	 g3uqwSH8qOoktiqJDH+A2/NgUcBTronfOcXdMKzg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 7.3 0758/1124] usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
Date: Wed, 16 Dec 2026 15:48:19 +0100
Message-ID: <20261216145401.780359324@linuxfoundation.org>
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


