Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435675;
	b=rBOUzz5Li+Nplu0nNCg1uaU27BxiGkF4i0WgV8hYbQ6K7MXvvGDSbkew6sWutdgzjogY
	 G5HUB+9HT+iUOzLFCYMVNve7Bub0d+3N2ATVUHjMdLZOENQseyZ/tFppUIq0zGFfSpK00
	 3yCsZOv0wdyqS6rEEAU7wIilJT5XAsNG1EpzTKcAhFjnkn4QsuNy1CaL3WVuSPvoCG7MY
	 dtIjiPSeAmt3aF2owOLIVsf2VEnHc0HtpcTSxn6pNt251xgbTbJVNDbc6Q7l0hYYUEmWZ
	 hPeuxdl7LTl9QduqCw1HUiue59vlVPf7MUqvh1o3pk+SAgY92IzFEvHA9QCuS/pP/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6vncynYBV0YF6sVEBNQS3xiNG4y7HuOoUBPX2KeCuIk=;
	b=R8qdTx7FfFBYdl+BzgKKboWsG9zTSGvlgTRNi+o5I11o7JD0BqW41T0nGbb6JnjNzvK/
	 IsYDWQuO/AOca0VMLhoU/0OIMNTd2tdX6MoBSw7SUqEVBZOXVTuznqxiCp1gkeQwQTIMG
	 JatK8cgQqNzOmHdS8hRyio2HJ6voV62W6wo+LJUNkHkdaQ4wPz37kAWyGNzJfvXoACI5C
	 P+N1LLKBdcX69w+GfgUbqiA06XW6Ms7mptqRC2aVCIM17f3ws5q4OsU3ymKnzmP/Cx9qi
	 M1G3j/sSN8ZA3AjnJGGrV5x/me+6gA1pQGf1pcRC2IK0UeMzslQ3s6YiFgfSyfIN0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qrI6uQAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE11606A31D;
	Wed, 16 Dec 2026 15:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qrI6uQAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011301F00936;
	Wed, 16 Dec 2026 15:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435675;
	bh=6vncynYBV0YF6sVEBNQS3xiNG4y7HuOoUBPX2KeCuIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qrI6uQAlr20eSQTiV9XnoErPphKT/Vq5NLFNqijD/zppch+jvB9hk/RtNW2a7LFL6
	 b0N97MqMkmxik67KfKfnW/t+6OXFeuIIVEESL16AnRrj+2bk/T0e5k5TeNJFA1jm9B
	 idmXahl0RLJoatsl5/MqMwDCAwqS89b09Tp/3pz4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+28cf08dec5895bd562e6@syzkaller.appspotmail.com,
	Chaithanya Lagisetty <nagachaithanya9911@gmail.com>
Subject: [PATCH 7.3 0736/1124] usb: gadget: f_loopback: fix descriptor leak on unbind
Date: Wed, 16 Dec 2026 15:47:57 +0100
Message-ID: <20261216145401.220165324@linuxfoundation.org>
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
@@ -216,6 +216,11 @@ autoconf_fail:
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
@@ -226,7 +231,6 @@ static void lb_free_func(struct usb_func
 	opts->refcnt--;
 	mutex_unlock(&opts->lock);
 
-	usb_free_all_descriptors(f);
 	kfree(func_to_loop(f));
 }
 
@@ -442,6 +446,7 @@ static struct usb_function *loopback_all
 
 	loop->function.name = "loopback";
 	loop->function.bind = loopback_bind;
+	loop->function.unbind = loopback_unbind;
 	loop->function.set_alt = loopback_set_alt;
 	loop->function.disable = loopback_disable;
 	loop->function.strings = loopback_strings;


