Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913541;
	b=L21FRae7q5QaBz8rr5KGudaMLTdgLfGxPXhE7FrL7cSBpYJ8Mmd/Eg/gq8aSF2o7npOS
	 WSKlgXcjga2YeRXt73Z/CArKNMfL/yDd+wBebC/NDQq861+4Rk+BW0BSn2g6yKhgfx4tn
	 kxXGlRs8iB3YXLfJcD+SSmw+mbCf1LbJQqL+Ja2iIqf1Oh7GeTd4XSTeB2qT2qGAzjc/z
	 fFIEK110BsFH83gNWdJxRO81V+GpgS0qVawpZ8DXWk4yeNNxt5ZiZybtaSwDibRBMPhsa
	 0sPJ2yR2K2q72WlZLQbXCPLhy3aGzAItEnPFwESbxLDbLizmJCLdCQKMt/t6WWRK/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v8NNE+XgVfQ22vjL6T8q3X3kaKfEiUPcf0gvT1uvGlo=;
	b=VloY+ZvPub6CkigFhpfLFdXdMWpId5cTgwDSs6h1Bb2XHqYDMytZESgsw5z6IFM7bzbG
	 bf95yrSsbMsXMXMt9KbzF4Y7RQ6lS3a4b6qcGfLyfg0V8cMfQHuXAGp/9CtYwaGEXdykF
	 KKt+5yUEKL3DQvl+h8R2fwwFS37jcnGvSkpSPfRjQB2klGFaPKVVmHviysgHLMlp4M93F
	 vHGAH1OZ8LFJEk9jYtEkh3zaYDCHl/Bv5dPZlQd+VUmSIVxpre4+BbR9um4lKsKb4r723
	 kKEkmnKedC/l/Z1znAn1suv/eFWM25HgtQ9CK8WFN4dhrueOgxJOyANHM+J0AtONeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDU8qZPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83CD606A335;
	Thu, 10 Dec 2026 14:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDU8qZPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF7E1F00A04;
	Thu, 10 Dec 2026 14:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913541;
	bh=v8NNE+XgVfQ22vjL6T8q3X3kaKfEiUPcf0gvT1uvGlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDU8qZPt4KgcTURD9oG77+utW4HXshERrUYxSrA2jA1InmeZQmV4MvqEyfsqoG+cg
	 GBKBfQTRTM4xUUjQiQjB94K43eqZJc7rhuAxCcuzw3N1sBwMLyaFf2yxSt8NQRlDop
	 /D0w6kDY/blFJDaQRW5Kc4nBIsSUfO0ytlRIC3uw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <clm@meta.com>,
	stable@kernel.org,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.18 535/588] usb: gadget: composite: pass the validated interface index
Date: Thu, 10 Dec 2026 14:40:07 +0100
Message-ID: <20261210134045.504209923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


