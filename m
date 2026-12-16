Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435490;
	b=00t2Dt8g/9QZmKvPcL66MIQnDy7o5sP//cvpPccm0I2ZNTVKl1e23AFdOoVwZabtpo/0
	 0SMNVjk5iACBgpwZ4uRknDTy5yNsOPCofoCANtWM9slVzY4muel8MTBMpnwspXca9mzFb
	 h3sImAKruaDq5yMFjJpDHvNkYbQBQDqLby3HPrB2kkkFcseQduzYkfrDANIlOGIOR5hnG
	 gCnyokFnl6ZDn58hrD6L84J2qqRghuDVKXC/UKne8Xf5aM6eKW/GJClW00cOQRbWxmKE6
	 3zxkkDrVdSzmKur4wFwQUnmhhClO3JFpqfI7o+8RTWUWb5XnQDS2rVuo3JL0+AdimKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cwB+sxCwiy8afBSpdz8SlMKsjoihcpi2zSHwK3SQ/Ks=;
	b=nX42eIo6TG7wMOIGBZYCHZR78TlFX8gWm19LiCvcCxwj9v4APqoWgoKvx6EtJp/7ICYB
	 3qq+ZbNCduUGRQ1DJ142DIxjaeIyVlCzcszfNBsbftVsOd8t1J7C6eCg+58W8xDDJfCp2
	 oTmyEuaypHJZkw76jva8fwmNKuh2RuVMgIufYj/yqaGZoAhNThDGnOuGzEJTHElK/r2Tv
	 SQqkd90qKgxQMnMmJcxsWJAApb2Xkd/Mtn/+ISKk0qWzZqbxaUo5nYksugSPEUzi8V73g
	 MqK9kPeHgv6Bikdi7BT0MC2H5uJhONTkq/DZBx5CbtAXOQycciPyZXeCUeyNwgPFfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cUw6M/KB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF4E606A320;
	Wed, 16 Dec 2026 15:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cUw6M/KB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6421F00936;
	Wed, 16 Dec 2026 15:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435490;
	bh=cwB+sxCwiy8afBSpdz8SlMKsjoihcpi2zSHwK3SQ/Ks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUw6M/KBh0CrbTS/60DvZjogaw+jrgJZFz9NLU7u9fHwYeWoFpTFmN2NZ8BjGsJAo
	 6O6/Zt2s4giCCA5f3dX7nCo4sREx++noxNAqYKct09kpW5vkb5Fq2wg+IURXf8WaJ3
	 zGrB3U1nfoCVCVmzPEr63k4lcROuEnrGQQXoHYKM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Priyanka Mani <priyankamani2100@gmail.com>
Subject: [PATCH 7.3 0718/1124] usb: gadget: uvc: fix dwFrameInterval array leak on frame removal
Date: Wed, 16 Dec 2026 15:47:39 +0100
Message-ID: <20261216145400.763855231@linuxfoundation.org>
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
@@ -2143,14 +2143,26 @@ static struct configfs_attribute *uvcg_f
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
+static const struct configfs_item_operations uvcg_frame_item_ops = {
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


