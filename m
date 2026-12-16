Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445316;
	b=hMnwmiUiJ38bYkiLhqNdYRyjJna9gyflDVKtUFcGNqIhhGAuwA/Nrl/L9MZMm4ppyxJt
	 8sPj2hCkAMQxKLl850lOCRAxEfHgdW3wYHPAWTOuaI2hcaup1YbtOmt21S03RX/FCIlm7
	 KaClFk4XUalDjOo5lObRklXZDa9HEmLXxT8lZzTp0qxl42Q8AJk+wMkSvBwW5AuCrootU
	 qPJP0lHWUpHnLfDj20tmMKtpL0ez+iqQgyZRp/hTmwpZ60smHY64ED5L1gy1jbQl2Sdnw
	 0fsAZk36XL215WnHcMP5BXfNqUs+VvfaJX4bPwzyUZ/SWEaCdZy2kmjbIz+LGc9oudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4xD4u2cF95dv5gyW044vIZszWU3sPoozzodjqlyZpGA=;
	b=cyJRpk00++4VwSqYqBInmzob7bz9e/vVmqv+pTFm6i78Rk5sFVQhIiO9dNNC02sL9ntv
	 2oUUUSHUXsSJNjm2P4fX1JNerJH4OKsB7Lw/weOTKOkHvdsg+0sjmj97P0wLw7TmBBphb
	 M9WBVe+IFPYk1wHyyNq2DScCLgxcknOa8Sc73DjPuvTBDPmo2YOUvq6JxkrKQ3c8RE4S0
	 BAqtt6BC828OrgJqd86KsbGl5aE/KKZD22OUMolX2zkAJF+/Z9Y+MJz01u6C7laUl0e6c
	 NaNn9/JitKTI+zZ1AU7Q5zAjTno6r+q8d3qSB8NxRBLXtGwT0cuO+sMYpS0E5WHPBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nuco+Pes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7930A606A321;
	Wed, 16 Dec 2026 18:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nuco+Pes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F5C1F00936;
	Wed, 16 Dec 2026 18:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445316;
	bh=4xD4u2cF95dv5gyW044vIZszWU3sPoozzodjqlyZpGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nuco+PesdSsrJWRxS9unwHEbOg+gawebhskXGNYhng/16oYlXzuHRFQfQj4FOsvzo
	 BHZWiSu1oGXL4pYqY6CC7A0SKv5OlQtX+CLdnycLXaFed2dxjn/u2N+sAkcWmObZn2
	 a4oBayhgaTHba40EMLauq7HMenwvUH7DfquJ2Mag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+28cf08dec5895bd562e6@syzkaller.appspotmail.com,
	Chaithanya Lagisetty <nagachaithanya9911@gmail.com>
Subject: [PATCH 6.1 418/540] usb: gadget: f_loopback: fix descriptor leak on unbind
Date: Wed, 16 Dec 2026 15:51:15 +0100
Message-ID: <20261216145257.871794202@linuxfoundation.org>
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

From: Chaithanya Lagisetty <nagachaithanya9911@gmail.com>

commit 3b6b2bb5170c0840fa0f68d6106aa79152b7ef56 upstream.

loopback_bind() allocates descriptor copies through
usb_assign_descriptors(), but f_loopback does not release them during
the unbind path. On every bind/unbind cycle of the gadget (for example
by repeatedly writing the UDC attribute through configfs) a new set of
descriptors is allocated while the previous ones are leaked. syzbot
reported this via kmemleak:

  BUG: memory leak
  unreferenced object 0xffff888016b8f180 (size 64):
    comm "repro", pid 5613
    backtrace:
      __kmalloc_noprof+0x3bf/0x550
      usb_copy_descriptors+0x6c/0x160
      usb_assign_descriptors+0x48/0x180
      loopback_bind+0xff/0x120
      usb_add_function+0xca/0x270
      configfs_composite_bind+0x667/0x9b0
      gadget_bind_driver+0xed/0x390

Move descriptor cleanup to a new loopback_unbind() callback that frees
them with usb_free_all_descriptors(), matching the lifecycle used by
other gadget functions such as f_acm. With descriptors released during
unbind, the usb_free_all_descriptors() call in lb_free_func() becomes
redundant and can be removed.

Tested with CONFIG_DEBUG_KMEMLEAK=y, CONFIG_USB_CONFIGFS_F_LB_SS=y and
CONFIG_USBIP_VUDC=y by running the syzbot reproducer in QEMU with
kmemleak=on. The patched and unpatched kernels were built from the same
tree, config and compiler, so this patch is the only difference between
them. Without it, five reproducer iterations produce three leak reports,
every one of them through loopback_bind(). With it applied, 25
iterations produce none and kmemleak stays silent.

Fixes: 10287baec761 ("usb: gadget: always update HS/SS descriptors and create a copy of them")
Cc: stable <stable@kernel.org>
Reported-by: syzbot+28cf08dec5895bd562e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=28cf08dec5895bd562e6
Tested-by: Chaithanya Lagisetty <nagachaithanya9911@gmail.com>
Assisted-by: Cursor:claude-opus-5
Signed-off-by: Chaithanya Lagisetty <nagachaithanya9911@gmail.com>
Link: https://patch.msgid.link/20260915084417.131614-1-nagachaithanya9911@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_loopback.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_loopback.c
+++ b/drivers/usb/gadget/function/f_loopback.c
@@ -218,6 +218,11 @@ autoconf_fail:
 	return 0;
 }
 
+static void loopback_unbind(struct usb_configuration *c, struct usb_function *f)
+{
+	usb_free_all_descriptors(f);
+}
+
 static void lb_free_func(struct usb_function *f)
 {
 	struct f_lb_opts *opts;
@@ -228,7 +233,6 @@ static void lb_free_func(struct usb_func
 	opts->refcnt--;
 	mutex_unlock(&opts->lock);
 
-	usb_free_all_descriptors(f);
 	kfree(func_to_loop(f));
 }
 
@@ -444,6 +448,7 @@ static struct usb_function *loopback_all
 
 	loop->function.name = "loopback";
 	loop->function.bind = loopback_bind;
+	loop->function.unbind = loopback_unbind;
 	loop->function.set_alt = loopback_set_alt;
 	loop->function.disable = loopback_disable;
 	loop->function.strings = loopback_strings;


