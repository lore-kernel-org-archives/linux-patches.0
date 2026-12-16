Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445358;
	b=u8LzFBL6lu7ojTnnIUGNdwIa5KvnsDpeTbXBvzslr3NKdD4K1AhGu+m1VASJLm7O36fN
	 zHt2McNaBx9+DJXmkm2n1cNvjoivPF2GZYLoSz7C5PwZjVwB2rS6qm6jjcnhIdg6ijijq
	 Oj92Xg0Cv9KExz0lC9stcWI6u6M828eRA3f/CLZOW4R0G366xn+pYkEO9VMEDHQrN40rq
	 gMgR790oUPM9w3e3Rha407aa0NhfLRbalQumsIM0U7lkZs5PKpj4/dzMlrRWr6PPpXBDA
	 bxgx/jbp/cUedgjlNOJxYLVbV2qV15z6itZ4hT+CteZeE5YUSrBf11avf9HQHU27/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cb5ItooClQ48hFUw1bP75W8SiaqZevHRH1e0KLec3Cc=;
	b=RcrC7SaqRrBZEKGwVJ3tyMfrDHaXhw/jblQUDb0OTUyM2jtL+embEEUYZfqWkSLSRuMi
	 Qz/HAIBcf8cCMmDZaZuBho4qLzjjl67JT/+nOTkhZxibuEp0ARQtHmLFT7mzedV7q616x
	 9v1utiaDNwFKXR4LIjR3KeAneAAcs/LZ3kkuTUTJzXSJz0K1gDhTgy83AMHEneSX4uEh6
	 hH6fnwIYt24aSXzXcW9zSOlQmtCbG0vD34wW89gxkinSi8Y+bY2+a1vKhX7Iyx66B0GIx
	 gMEnnw9SDxYg2v/zm6khHNgL68E4MZtZ+sDuThc3WJBDz1zW/LuGztSwlFsIP5/uY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hj5lg58p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E91606A31D;
	Wed, 16 Dec 2026 18:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hj5lg58p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDC71F00936;
	Wed, 16 Dec 2026 18:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445358;
	bh=cb5ItooClQ48hFUw1bP75W8SiaqZevHRH1e0KLec3Cc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hj5lg58pfoFJ2I3RKpAnMpRs2lH+TfMvAsgbqRfYhspM/6JW4zyCKfHmOCLPC+Aix
	 8jV96TBGTZKfr1qDLEbDvN7IEt9GWwRxZYMy8uFSQoh7rr2oiLAAjyOJ2Dhuf+PAhy
	 fEFPNgCy+4TCNTfhFvbhKgYE0PpIuv5HK4zD+Cn0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.1 432/540] usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
Date: Wed, 16 Dec 2026 15:51:29 +0100
Message-ID: <20261216145258.234550077@linuxfoundation.org>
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
@@ -1031,7 +1031,8 @@ static int printer_func_setup(struct usb
 				value = 0;
 				break;
 			}
-			value = strlen(*dev->pnp_string);
+			value = min_t(int, strlen(*dev->pnp_string),
+				      USB_COMP_EP0_BUFSIZ - 2);
 			buf[0] = (value >> 8) & 0xFF;
 			buf[1] = value & 0xFF;
 			memcpy(buf + 2, *dev->pnp_string, value);


