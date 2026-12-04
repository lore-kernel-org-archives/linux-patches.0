Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389350;
	b=w82nZy+bldanncNYFiheY5/+AVBAxwerMZQEDr6TibjjLfSaWeFH0HJrTOTGhTEGupGV
	 L/Q8YIyIQvenRxnd8hjTs1npUcpCRXR0OX6bzmjox8fls9mamWS2UiDBq4p0pQy0NLBCz
	 UbfqpFAVpTEpMhXtK+udWjq4S6k/OPa5Lnx+dnvGyvAIzBnoKaZ1qt5WYs4w/wbYtNJRc
	 k41nfG1fuBn+s8eWTEPO33yXnTBaSGLcKc4jE2uRAL5uLXnZ0jFeEB8CtPG/KG9s9tDmu
	 su4LF3W2lAW7eKvTDMFPPa3TqUGpd4r5Csu5cgT1IcSxar+/06J6z75/86hQ0+IbSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3zKqy8koGob4NdgxiyGoIIZsOBXSqmo3BakGPEQAEtA=;
	b=2QjVIol48D1sX+RiliqWsqunuDJC/NLDyhBHEtqi5/27bOmqyXICP5XqSE4ZWXIlL8/g
	 Q6TvyH4Afpp0GUhh/C5+Ot9LiXiQk93I4VmBM6/nLBLQa8htFKOilEMoh/bC97NsmuCTM
	 POtmxawXVuj7dIvckU6inIJEEAsdAAT0WecwhKBwm+XZrd6d65iLmAuRq88ic/lsVJex5
	 vSKWR5dj6KOTn0gf8nnR1jRXYbvzHbGBOYt4ctjA4eIxS5uvJdwlkWlPFmK4lhnzfZk6c
	 URoBWQATN1+TnTkih7x9UfrGM/WtUmDzqHJmt+E8/dqo1sQsmaJ9OYvwlIqSLuJGubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ckaz+nzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5336606A322;
	Fri,  4 Dec 2026 13:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ckaz+nzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA051F00939;
	Fri,  4 Dec 2026 13:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389349;
	bh=3zKqy8koGob4NdgxiyGoIIZsOBXSqmo3BakGPEQAEtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ckaz+nzjj7R+NnfRtIVjV+sugqZWu55LfrciugPxMAc1Zl6cqDkKy/MYsowlhnaDg
	 MyBL0OD6WIWQwr1OFfqp4dyPjTdsg1nLlHSVDLY1g4Oo+jhkTvbSRv4jLX/OYY9zzJ
	 1Z0K3LfQAiFVljxHOdjFM1+llhlwxhoGUJw2etYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0932/1059] fbdev: smscufx: keep the usb_device alive while ufx_data is in use
Date: Fri,  4 Dec 2026 19:07:43 +0900
Message-ID: <20261204100708.163377440@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit e8645fe7419828fd95a90171149c565c1bb72911 upstream.

ufx_usb_probe() stores the usb_device pointer in dev->udev without
taking a reference, and ufx_usb_disconnect() does not wait for in-flight
control transfers.  A mode set or blank request that runs while the
device is being unplugged - through ufx_ops_set_par() or ufx_ops_blank()
on an open /dev/fbN file - keeps issuing synchronous control messages for
the whole ufx_set_vid_mode() sequence, including two msleep(1) delays in
ufx_config_pix_clk().  Once the disconnect callback returns, the USB core
may release the usb_device, and the next ufx_reg_write()/ufx_reg_read()
dereferences dev->udev through __create_pipe():

  general protection fault, probably for non-canonical address
  0xdffffc0000000006: 0000 [#1] SMP
  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: __create_pipe include/linux/usb.h:2031
  Call Trace:
   ufx_set_vid_mode
   ufx_ops_set_par
   fb_set_var
   fb_set_var_from_user
   store_rotate

Take a reference to the usb_device in ufx_usb_probe() and drop it in
ufx_free(), so dev->udev and dev->gdev stay valid until the last
ufx_data user is gone.  The control transfers then fail with -ENODEV
instead of dereferencing freed memory.

Also return early from ufx_set_vid_mode() while the device is inactive,
matching the other transmit paths.  That check alone is not enough,
because it is not serialized against ufx_usb_disconnect() and the
transfer sequence continues after it; it only avoids a long series of
failing transfers.

Fixes: 3c8a63e22a08 ("Add support for SMSC UFX6000/7000 USB display adapters")
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/smscufx.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/video/fbdev/smscufx.c
+++ b/drivers/video/fbdev/smscufx.c
@@ -661,8 +661,12 @@ static int ufx_set_vid_mode(struct ufx_d
 	u32 temp;
 	u16 h_total, h_active, h_blank_start, h_blank_end, h_sync_start, h_sync_end;
 	u16 v_total, v_active, v_blank_start, v_blank_end, v_sync_start, v_sync_end;
+	int status;
 
-	int status = ufx_reg_write(dev, 0x8028, 0);
+	if (!atomic_read(&dev->usb_active))
+		return -ENODEV;
+
+	status = ufx_reg_write(dev, 0x8028, 0);
 	check_warn_return(status, "ufx_set_vid_mode error disabling RGB pad");
 
 	status = ufx_reg_write(dev, 0x8024, 0);
@@ -1123,6 +1127,7 @@ static void ufx_free(struct kref *kref)
 {
 	struct ufx_data *dev = container_of(kref, struct ufx_data, kref);
 
+	usb_put_dev(dev->udev);
 	kfree(dev);
 }
 
@@ -1649,6 +1654,8 @@ static int ufx_usb_probe(struct usb_inte
 
 	dev->udev = usbdev;
 	dev->gdev = &usbdev->dev; /* our generic struct device * */
+	/* keep the device alive until the last ufx_data user is gone */
+	usb_get_dev(usbdev);
 	usb_set_intfdata(interface, dev);
 
 	dev_dbg(dev->gdev, "%s %s - serial #%s\n",


