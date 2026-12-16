Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439287;
	b=KspclyulpaArVqSraWrqZCJxFrYDFy2UnCeerAl3EMUZ5zhaj8IJvL9yML5utlcR1z8P
	 WHpAwGB0jq+b+Ncv2vx29yvkyIQYZkbBtkw17+YXk4b/yWnihe+4AxlXR/oMY13ry9F2R
	 4k3ZL0pfBr8VtOj0mhpCNPpHCVZGMqdgbzL9XI7Eo1Bg7EKVLV+vTTiOxvGsF8Z8dscm9
	 clPGElcwcMVaOYELjNMbgb3tRDVa1rvu0Zzi+JHUoJytJOMgUgFtVad5SVrP6b75bUNfy
	 jVXQQlQRQfV3EGDyFbeD3XIYYbqnRfluuWGtWF4kJPXVyGDYIK6bh0BRcV7nca6/q2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zF9Wt0XiOgrPZrMH5b2XvmLBfJBu8fz+zpshwnaweAw=;
	b=l10Dop+hSxfOgEv4vbGAIJeAO0pOqgu/H3mqg+kvP60RRIpWuxT6GckrHbbbaCGBFpny
	 lr8YPRzpgSPnv5JR1kB1qjYJ8s6VVyhn4qIH+5xV9G1IoomsPQLURKUxsWhtexqI+Jb5U
	 ihMaxwmB5EBZoNH5V7S3+fyUxe0p3CaN9R9vUirR9Sg7N1aX5LZsABSk0t4C5t5BwCkiT
	 gU7mAMhuoEb1dAStJhZ5qiIY1G6qKRl3nOYwevrE9aTzgloR+Zsz80/kBm0ulkOFFHvYF
	 QKx0oWThHPZo1a9MRa08FEwONVwzwlIUG+lL0S1APPlggUiDj/Xby20URKFAFrX080g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gi4d8Bfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F373F606A326;
	Wed, 16 Dec 2026 16:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gi4d8Bfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0611F01562;
	Wed, 16 Dec 2026 16:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439286;
	bh=zF9Wt0XiOgrPZrMH5b2XvmLBfJBu8fz+zpshwnaweAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gi4d8BfurYue1rjPykyMWm0/21cX2j56vyOHcS7ZEULi5U8OzWhgxNo60pIk29PXp
	 NkXrN18itsYrw0wexZJNpcu2X6dq8eXZGJLEvSu81YabKYSa7NvLJoRXM8Fs+LtPjJ
	 D67JNIxxZNKTo+DRcMyCQ81eX+vYnaYUmbdau3jM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.18 644/986] usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
Date: Wed, 16 Dec 2026 15:48:23 +0100
Message-ID: <20261216145344.332954475@linuxfoundation.org>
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


