Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439177;
	b=iWpwK6csDcoyFzQINEIPLgRZnUbm/8BVxHPmwqs+kDyEtydBQr8RkSMSHzsto9J7Mjp/
	 00UKOOtDRts0zm1LlCUD2fU8RivV4Co7MH2IqMhoWzZDCNEL4JGrZcU18hFeKgCJa5Dis
	 IgB9oqHRGRD6ql66PYcYZejJstCDdpGt07lFLfDdWzwkWckeRK59QuIb5H8c1cy9F8I2Q
	 Dw19V62jbR8rQbjZXZQQaKK8lVBoih3uYNHQWtV8cG9uW8NCjKJ+mwQePuq6nSChanqjc
	 J+dtsFBBZk21R5mPTFxqwUmGPP1xOJKgbAop1K7bKqrlcIyyhIohtfwCUzRk3e6RCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZnaA7iUDJvdADOObTPC4WqUICKlHb6i/bkaX1E2eVAI=;
	b=1gpCZ3D/aRpMnpSLF+SOX0R7uF/oY2UlyqdFyXLez3hCZGpYv2Lq4HPMYnvfmoOTBIdh
	 ecEzEUX4tQ3QpM3sfUYvI5Oyeb8D7+gPh9RD1YhdtY0SNUSEfdJ+uiWyrnjTg08Wta8Zn
	 Yuo1odoFmL1NCsnHMSln7Cm6voAbWBVS77kdWf7WYvjg4sk6PMeNVJgZX4gX1cmK7pITN
	 /GLDtaV1EBZ6SeYQoLXQF/5mfIzS2S3IcmGkKLMdgysD2DWxw9YAoROpQeI2239Vd74fT
	 oR9AUKEW4u4fj8fn9uDFt0rcZI82A7ywzCh9Ur6ZCzgbd8uU3bg2rIxXvHCgIcdQxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bM5BvZDx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE8C606A31D;
	Wed, 16 Dec 2026 16:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bM5BvZDx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BC01F01562;
	Wed, 16 Dec 2026 16:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439176;
	bh=ZnaA7iUDJvdADOObTPC4WqUICKlHb6i/bkaX1E2eVAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bM5BvZDxJi3LJm2WzPICaHAZtfBNC5QcxFP9HWGx4MgcMnFvfEIiYVQ8WiPf4XNyB
	 iylHGBGW7FXFP0KMfWCI/JBOO0d7yxruj2c59Lu3rHTcLmOViaWWRxY+cm2pa60OX9
	 Z91K/VJ9TnjNkyrsC8HprTXS1sBtDE966L4+D3L8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Priyanka Mani <priyankamani2100@gmail.com>
Subject: [PATCH 6.18 605/986] usb: gadget: uvc: fix dwFrameInterval array leak on frame removal
Date: Wed, 16 Dec 2026 15:47:44 +0100
Message-ID: <20261216145343.405974356@linuxfoundation.org>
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

From: Priyanka Mani <priyankamani2100@gmail.com>

commit 8709574b038995b47a473dd4073ee62baf02f87c upstream.

uvcg_frame_dw_frame_interval_store() allocates the frame interval array
and stores it in uvcg_frame::dw_frame_interval. The array is only freed
when it is replaced by a later write to the dwFrameInterval attribute.

Frame items use the generic uvcg_config_item_release(), which frees the
frame itself but not the interval array, so the array is leaked every
time a frame directory is removed after dwFrameInterval was written.
This happens on every normal teardown of a configfs UVC gadget, and
kmemleak reports it as:

  unreferenced object 0xffff8881027f5040 (size 8):
    comm "uvc-frame-inter", pid 281, jiffies 4294827366
    hex dump (first 8 bytes):
      15 16 05 00 00 00 00 00                          ........
    backtrace (crc 60980708):
      __kmalloc_noprof+0x4ca/0x7a0
      uvcg_frame_dw_frame_interval_store+0x299/0x440 [usb_f_uvc]
      configfs_write_iter+0x2ac/0x490
      vfs_write+0x60f/0x1100
      ksys_write+0xf9/0x1d0
      do_syscall_64+0xfa/0x5e0

Give frames their own release callback that frees the interval array
together with the frame.

The leak was found with kmemleak while exercising configfs gadget
functions in a VM.

Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
Cc: stable <stable@kernel.org>
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
Link: https://patch.msgid.link/7f7db2bcb2c5d248cf72a270bd18afc71cf01559.1793687064.git.priyankamani2100@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/uvc_configfs.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2142,14 +2142,26 @@ static struct configfs_attribute *uvcg_f
 	NULL,
 };
 
+static void uvcg_frame_release(struct config_item *item)
+{
+	struct uvcg_frame *frm = to_uvcg_frame(item);
+
+	kfree(frm->dw_frame_interval);
+	kfree(frm);
+}
+
+static struct configfs_item_operations uvcg_frame_item_ops = {
+	.release	= uvcg_frame_release,
+};
+
 static const struct config_item_type uvcg_frame_type1 = {
-	.ct_item_ops	= &uvcg_config_item_ops,
+	.ct_item_ops	= &uvcg_frame_item_ops,
 	.ct_attrs	= uvcg_frame_attrs1,
 	.ct_owner	= THIS_MODULE,
 };
 
 static const struct config_item_type uvcg_frame_type2 = {
-	.ct_item_ops    = &uvcg_config_item_ops,
+	.ct_item_ops    = &uvcg_frame_item_ops,
 	.ct_attrs       = uvcg_frame_attrs2,
 	.ct_owner       = THIS_MODULE,
 };


