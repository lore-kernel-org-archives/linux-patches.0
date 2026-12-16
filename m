Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443828;
	b=cmbAKDowYBDqDYKFp2MD089FULe3OK4FX2of+1JvRCtK6dr5k3wyQBwxhsjx48KbzzD0
	 Lc2hbsuPZTLh5hOdyW0z0ejtt1T7KG3hkvsG/Um6nPkIRv7g3Nc2DTkC/gGAsdoHUzuCH
	 8NCwD5DW/JjAxIWq56E1mIjLpxROa3LENUX8EBNxvlMxmL4DqxyirOmSXfuOC7NAXeokg
	 GDOsv5GR7BYHaYoDPvanhjAJJyHB2zCswSypBB7V1Tl2oE2WOiRIUtndMYvIlbebcrnrg
	 Tx2U4PIYqfeXoiwoVqO+gOaaLJVnFpfBB04qUgv+czPcYcQvhZafqsoawCalGAxDrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z1vwWnU3kGVpKtPq1F56IEOeJ3XMIdBPmCplAlFfCfE=;
	b=CuR3Xp2PmDBWyIePFzGz9e99vjuOlpvPPtfoGjkaFywDuX0lgQq5N/bHOse/H9wDINJ5
	 KaO8d+qQEV481T6CzUtSP5DrVHgitwCAlCDI/d6Yq+W6sdXOpIodBDua1V/mZiMA1r66I
	 EAUCmVwkYSDfS2XI5nKQpQhAuu6rXo/+Tx79Ob0kjHCdL1tZM3vSBR6XSNSEJGuP1Rv0k
	 9sNYj+9vcIGRc2S5iMunUjGYD5Zu/HoAJBsydG7UJJoxl3HRlpqa3WR5iDFK9T4HhIHDp
	 L+U1HsCKf5o5ieF/PGSaiVb2zJwmaozwQKr2BcqajoPlFsu63FGgEtPcSG1W4auhH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=093p1k7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2CA606A33D;
	Wed, 16 Dec 2026 17:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=093p1k7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B2611F01565;
	Wed, 16 Dec 2026 17:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443828;
	bh=z1vwWnU3kGVpKtPq1F56IEOeJ3XMIdBPmCplAlFfCfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=093p1k7wpXQ0wliWnZdZimj6S1j4ZJHmVrCmEhxxQIQ1WyHrVQegY6XlHOfFhsDwt
	 LoEDMTqiAldKLSq6HZSQPDDGNsEY+bK8trG8e8Hkncl7/PrcLArywod5v1Wym4R60P
	 lMzZkUKBaCQ8e2MnfNjNAwOWAgPcJQ+pkpHPgp5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>
Subject: [PATCH 6.6 488/631] usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
Date: Wed, 16 Dec 2026 15:51:04 +0100
Message-ID: <20261216145307.053528835@linuxfoundation.org>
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


