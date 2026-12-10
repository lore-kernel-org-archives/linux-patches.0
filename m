Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911524;
	b=41tUk6nUGdF3W00sc2xMjiGYpqwdKAyKF31hWjqBVvt/JgAToBklOpj1S2MBFcUvXbPb
	 l/pbU0yBqjYy3y0FpsaStizHIQ3mcgArX6TbQLV2WiLX47Z9fj7WzbLX7k+JXoMc/ZO38
	 OIMK3UWeM2WXKi9jdXI61nA/ujP5Gp5ypyUIPoVr6ql2zl6Tcmh9LXqsfcDXQ/xN3MIvE
	 5c9NUs+JppXG5UhL6gz2L9a+eK1s9F/gghNSNX4orZL1DggbN63P8aaYAYRbon8uE2j/n
	 QfNkzSVVokLLqBqlE+cYrU5a6GV6DZw8yGklHvpQ9xEhikshppbpCOkRnZO/WfkELjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3SGBSfJJTeCjbOkBiJxAMs3Gda40HcHerdjEObhnMYQ=;
	b=QmfdugrbhK+QXMFPUXqbLgHpRmrsdSuPNRHHwxCKRN1aZvy7RhPmGFcJWeylV31Gz+mJ
	 siCwd9EHBrFQ0o2tWZtWmLdzdLT8osmg7IanCphehP+HoyD4JJbKCovUaRtwM4FBxZNc+
	 B1ZkXs7KjPOEbGH5DBkLkERsQhbFOYwVsWkN8icdbvh/q6KBcfNIFQZSvF8abImY6LSUw
	 Yfq3dIwC9KIlFlHXu1zI/vD3yBqyvOOxtMVP5rBNF5VOHXOTtlm2kV4GdGWY2zYkm1g+S
	 Qk9oFIWHZJr/kQxogAqT5WVBlPuTa3xcyP0iDWxvFCCV628mY+KEPFPDTDrDuIY39fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mEH1PvjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25714606A32D;
	Thu, 10 Dec 2026 14:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mEH1PvjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770681F00A3F;
	Thu, 10 Dec 2026 14:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911524;
	bh=3SGBSfJJTeCjbOkBiJxAMs3Gda40HcHerdjEObhnMYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mEH1PvjSPBeeaYBFiTgO83PiBJ5+Ie3HLfQZpLrz1JXApNAEIxCCeb/ID938bkqb8
	 +RPutHElFQ04KRQqfS4JrV0A6zEiqAkfRPdoRXuxKB6C+0zgVSlktEqkBGsXWJkPY4
	 2I5Tn2epA6kWX8Sc5CSEW7d+BT/Af10apBlLGf3w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <clm@meta.com>,
	stable@kernel.org,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 7.3 447/509] usb: gadget: composite: pass the validated interface index
Date: Thu, 10 Dec 2026 14:39:54 +0100
Message-ID: <20261210134035.189548889@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

commit a26bd9acee2f35f9d9d7e8772740c8c8329adecb upstream.

composite_setup() validates the low byte of wIndex as an interface
number, but passes the full 16-bit wIndex to the function's get_alt and
set_alt callbacks.  FunctionFS reverse-maps the low byte and then uses
the original callback argument to index its fixed-size cur_alt array.

Pass the decoded and validated interface number to the callbacks.  This
matches the callback contract and prevents an out-of-bounds cur_alt
access when the high byte of wIndex is nonzero.

Fixes: 2f550553e23c ("usb: gadget: f_fs: Add the missing get_alt callback")
Reported-by: Chris Mason <clm@meta.com>
Link: https://lore.kernel.org/r/3984c9bd-2ac8-424e-9390-7170fdab3c03@meta.com
Cc: stable@kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260915040947.2426239-1-qwe.aldo@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/composite.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/composite.c
+++ b/drivers/usb/gadget/composite.c
@@ -1930,7 +1930,7 @@ composite_setup(struct usb_gadget *gadge
 			break;
 
 		spin_lock(&cdev->lock);
-		value = f->set_alt(f, w_index, w_value);
+		value = f->set_alt(f, intf, w_value);
 		if (value == USB_GADGET_DELAYED_STATUS) {
 			DBG(cdev,
 			 "%s: interface %d (%s) requested delayed status\n",
@@ -1950,7 +1950,7 @@ composite_setup(struct usb_gadget *gadge
 		if (!f)
 			break;
 		/* lots of interfaces only need altsetting zero... */
-		value = f->get_alt ? f->get_alt(f, w_index) : 0;
+		value = f->get_alt ? f->get_alt(f, intf) : 0;
 		if (value < 0)
 			break;
 		*((u8 *)req->buf) = value;


