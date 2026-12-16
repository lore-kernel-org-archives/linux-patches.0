Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443635;
	b=MHB2HeWYIOWyaygKLcMWb+ky0UbOUpWB6gMHLrht1/bJhtf72pq6eWG4sfmoDqd+QzLk
	 QMY492Y7q7HORvX6lEGoQv8JWY+eTuaw0ivwPKQHAHIpQ/PzNRjFfmbt9BoAB9SSNTuch
	 Kum5GdVftpsq5TRqBv76DH+k7dSdhNUTOdoXqNdKlcD3M7FZ3HSEEorBxT+daB3Z5DnQj
	 q6jxbvgUq6jaN6ZsDLH0Di8csFctY+FKJ95MwxARGdUpLg+o+DoyQNkTpm3dYQ2EWgAqp
	 VEYYKoYo90IvnKN7n7FJoat++2QzCGDtAucPhnFgVgXd9LDySwLIvZUYI9GPs+HkL/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iekohLsuLogPX7+K70CLOnQRfDw6pKaqcYqIuSo1McA=;
	b=J114a0sObiQ1ZUEi6pjt90vlb5vPlGD7INv3YlXBTHjz6Unbd3EZUfYHk+e5Tb7LhZH4
	 WS7E8i6Cb5dqilWqsBzMLP4kFpCAJC1zqVONm1ubtGmfkgYIIfNisDXxTtAbCJy2YAqvl
	 isJRTaZrgWMgedQKH5xr/0JFVPJ0iBM/UYXU4V/WH/ZFBdbzktWJm4B3fCssB0Yq7Jcnf
	 rLbNyHji7gb1pzELEnE16QMSYJpz3ZKwvqpjECK6DX6uZRZS5KxdwufeATf7GUPMmXPrz
	 egOP5bv1THpGjklMU4Xr0MvpqYYlmu7/f+V+rnqwU58qdtemx6w6HsTJb5UKue6774A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fii7/uhu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F3C606A31D;
	Wed, 16 Dec 2026 17:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fii7/uhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16E81F00936;
	Wed, 16 Dec 2026 17:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443635;
	bh=iekohLsuLogPX7+K70CLOnQRfDw6pKaqcYqIuSo1McA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fii7/uhuP5erqoxLnJKp0CONSC+PXt85EI9l4lpMwjJ925jIENbkpunkdi9tWyJcp
	 N9giuQbAZtyaG6h6YA/P+drULnlTKlSYD2egdl8vjKKVyNRJEyyFyU/2DGeDgHukOi
	 X5Lwjkw6Z5RuQMUOOeuYjIrTu8zPv1zgh1TdPZd4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com,
	stable <stable@kernel.org>,
	Anuj Bolewar <bolewara@gmail.com>
Subject: [PATCH 6.6 457/631] usb: gadget: uvc: fix use-after-free in uvcg_extension_drop
Date: Wed, 16 Dec 2026 15:50:33 +0100
Message-ID: <20261216145306.206627431@linuxfoundation.org>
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
 


