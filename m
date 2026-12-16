Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441746;
	b=j0CUattJZD9WbI96jaRqQvE7kkVBX+3EOvQTOksdLEQRSCZR53Dv7U8yEy0cATtl6fvD
	 Cat9gNQ8mcMkUA2uF8sYCtfV4XfJpL0NQqyIIbRk+LqE9+W/1yGRvSv4NqXO1kSWxXgiP
	 QAhy5jt0NcYiHDKFjQ3Tw64+ESf/0Zx6QF2yDs3R/rLTx/q9KYCNjbCZnmnp5HzuNewUS
	 WqpUywe/iqFFYdLXgdQlnvlZ43aAoSissxxS+47eRokfbRrAad2eLZRdQypvt7NBzdKg+
	 c/NA7L7PQqsRc5lE+uLi8cH9+f9FPJ/QL7LC8XOxUBD05NcoOgD7g4GYuqHHD06a5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f7nM+wC6KBMDIVCGuwJwgFR1No3QphvPpu9cmeaPGIY=;
	b=jchkFtH5xO6eWG6OhyJje4Q7oEohOWJklqCYFzIc3LyhwtIwdmG6LgwIerslIGUUiytt
	 NIMHyB7PHaAr0ecwWV37K8PqkZpji4SsHAO9uSJU+n2evmI2MsuGessCBGPtvVMGHiiZ0
	 R/slNGhGWfN8pMdn1pbsBdP4JwFjKeViscKATh6PTd1kAm2AMuLHgmmhc4afzLojWPgLo
	 bx3f9TNgAuzFmQf8rFi1mJ1Njw4lXep+CJYr2iUDsDrbLrnxPwxcNRH6GXGnYwLsHLd/q
	 fdSs0fvx7N+I0yOBtztmlGw58wbrS4RP0+o1WTXwC6kBA9uADQAvKE0XlTOuPFEH+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWdqAxkI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A84606A31D;
	Wed, 16 Dec 2026 17:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWdqAxkI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649AF1F00936;
	Wed, 16 Dec 2026 17:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441745;
	bh=f7nM+wC6KBMDIVCGuwJwgFR1No3QphvPpu9cmeaPGIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GWdqAxkIdNk1y9cSGPrhwxK1mIGPOo4pJ+d98bRGUID9DrMK6eDAqLoytj8aKRPfM
	 xWwgN76fe8hs9yCWZuv42//C5I4PrxBCxFR4JqOHLonzRc3eWCZE7peKvtIuAPxR+4
	 TisRieWgmNRoXBqScY2jCBarzZrld5I+E2GahD4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com,
	stable <stable@kernel.org>,
	Anuj Bolewar <bolewara@gmail.com>
Subject: [PATCH 6.12 534/747] usb: gadget: uvc: fix use-after-free in uvcg_extension_drop
Date: Wed, 16 Dec 2026 15:50:04 +0100
Message-ID: <20261216145320.245524261@linuxfoundation.org>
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

From: Anuj Bolewar <bolewara@gmail.com>

commit 640c2b7b2d5f215d76a670048ab1dc174400097f upstream.

uvcg_extension_drop() releases the configfs item reference with
config_item_put() and then removes the extension unit from the list and
frees its dynamic descriptor fields. When the put is the last reference,
config_item_cleanup() runs uvcg_extension_release(), which kfree()s the
struct uvcg_extension, so the subsequent list_del() and kfree() calls
dereference freed memory.

The configfs mkdir error path calls drop_item() on an item whose only
reference is the one held by the configfs hierarchy, so the put inside
drop_item() frees the unit synchronously and list_del() reads freed
memory (KASAN: slab-use-after-free Read in uvcg_extension_drop).

Do all the list and field cleanup while the item is still alive, and
release the reference as the last step.

Reported-by: syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com
Cc: stable <stable@kernel.org>
Closes: https://syzkaller.appspot.com/bug?extid=f093afc4e90b1908abdc
Fixes: 0525210c9840 ("usb: gadget: uvc: Allow definition of XUs in configfs")
Assisted-by: deepseek:v4-pro
Signed-off-by: Anuj Bolewar <bolewara@gmail.com>
Link: https://patch.msgid.link/20260804-uvc-extension-drop-uaf-v1-1-4a5db42150af@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/uvc_configfs.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1255,11 +1255,12 @@ static void uvcg_extension_drop(struct c
 
 	mutex_lock(&opts->lock);
 
-	config_item_put(item);
 	list_del(&xu->list);
 	kfree(xu->desc.baSourceID);
 	kfree(xu->desc.bmControls);
 
+	config_item_put(item);
+
 	mutex_unlock(&opts->lock);
 }
 


