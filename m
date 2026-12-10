Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915832;
	b=e9Sx5O5/qGRVLVuSRlP2OB2+g5KDYvF8EDxcgLkoppW649tapqyhLbzDXcMCNVIR7bT9
	 EHve27V0pUjPC8qJrA776AMNLEobuHsmAWlVGdpiObFRd6+3rMtzUXi7c3k9QcOF2QCR+
	 ZRgWdiG3DeZOma2eAas6ZJDUpx12k/r3Lzp9pAey9jXd9Cut9xsi+odjsLToAP/N4qfoM
	 DimpD7xVtlVBhrewcw1XnWoMc+rN0j7AHU0FnrtQHx2JCkrP6clGTrKzmdo2gcDGSS5eD
	 j7vmnCfsbk8hFs+xfwJD8yhVo8YmMSEoaMM417lgGtTzpMnE54YkH+pdZoDyO59fgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c5wQFZq+LUhvYf6MEK3RK94REDPK9NEyJGMA3PXoN5M=;
	b=f+sSWshou5jr0rlzh6Rq3sLadx/MZWZLImlu6vgmo2OeF1tb4fX4jQY/TrLEF+TAW7qq
	 6S9TTXARv1C9h8vnnV9wDLBwjhCJHBjmvlpm/k6c2ZqpXaebE0dgKuUAzb+kZ91/vgMf4
	 En/o+TcyNwGzmCuvVzXn5tg+QPghCx0FUcwyi10hWFcV/VUrBLk3E8d8OsMV9I4TrI3xW
	 jaCefZCQzkGCNjXqUEEX5TzzOVziihcMWt7y9nBQnmdAl2NhR9Vm6gKB+FHF6zthGkox2
	 opyVzLIsEYAcUUvNGme9K9ZzMWGx/bCQiuOY+xMWyP1OKj/2XaekqifO29G7NvOBG7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yEK9o8hm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F1E606A32D;
	Thu, 10 Dec 2026 15:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yEK9o8hm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49841F0092B;
	Thu, 10 Dec 2026 15:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915832;
	bh=c5wQFZq+LUhvYf6MEK3RK94REDPK9NEyJGMA3PXoN5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yEK9o8hmRhx0OiHcHYS9TrKYNFT7XqCiZsU3nk60AOPgFlm4Hr1CefW4hS0TOYoW1
	 6R7tx8p4dFqlGAwRqomDfc9nhjQLZPBLOktfN6jmWiWSPKcYM5kOwfP3AOlhf5lENr
	 h2tBJpJ/ePUN9YS7VQ0mS9DvE4EXSWG4TJ0b/9UU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 170/502] Bluetooth: RFCOMM: hold port reference during TTY registration
Date: Thu, 10 Dec 2026 14:35:18 +0100
Message-ID: <20261210134027.710795987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[ Upstream commit 3f785ac73b3abdc9c2f8353df4c5565fac7f1bc0 ]

rfcomm_dev_add() registers the TTY after __rfcomm_dev_add() has made
the device visible through rfcomm_dev_list. A concurrent TTY open can
acquire a reference to the newly listed device while registration is
still in progress. For RFCOMM_RELEASE_ONHUP devices,
rfcomm_tty_install() can drop the initial tty_port reference. A
subsequent close can then free dev while rfcomm_dev_add() is still
using it.

Hold an extra tty_port reference across TTY registration and the
remaining initialization. If registration fails, drop the initial
reference only if the TTY has not already taken it, then drop the
registration reference. Save the device id before dropping the
registration reference so the return path does not access dev after it
may have been freed.

The DLC state callback can run before tty_dev is published. Publish
tty_dev with WRITE_ONCE() and use READ_ONCE() in the shutdown and
reparent paths. Skip reparenting while tty_dev is unavailable;
rfcomm_dev_add() calls the reparent helper again after publishing it.

Fixes: 5b899241874d ("Bluetooth: Release RFCOMM port when the last user closes the TTY")
Reported-by: syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=11542ff1d167fdffa1fc
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/rfcomm/tty.c | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 3a8d797ec9ebc..e611d66c47547 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -130,9 +130,10 @@ static bool rfcomm_dev_carrier_raised(struct tty_port *port)
 static void rfcomm_dev_shutdown(struct tty_port *port)
 {
 	struct rfcomm_dev *dev = container_of(port, struct rfcomm_dev, port);
+	struct device *tty_dev = READ_ONCE(dev->tty_dev);
 
-	if (dev->tty_dev && dev->tty_dev->parent)
-		device_move(dev->tty_dev, NULL, DPM_ORDER_DEV_LAST);
+	if (tty_dev && tty_dev->parent)
+		device_move(tty_dev, NULL, DPM_ORDER_DEV_LAST);
 
 	/* close the dlc */
 	rfcomm_dlc_close(dev->dlc, 0);
@@ -176,6 +177,11 @@ static void rfcomm_reparent_device(struct rfcomm_dev *dev)
 {
 	struct hci_dev *hdev;
 	struct hci_conn *conn;
+	struct device *tty_dev = READ_ONCE(dev->tty_dev);
+
+	/* The connection can become active before TTY registration completes. */
+	if (!tty_dev)
+		return;
 
 	hdev = hci_get_route(&dev->dst, &dev->src, BDADDR_BREDR);
 	if (!hdev)
@@ -191,7 +197,7 @@ static void rfcomm_reparent_device(struct rfcomm_dev *dev)
 	 * guarantee the sysfs device has been added ...
 	 */
 	if (conn && device_is_registered(&conn->dev))
-		device_move(dev->tty_dev, &conn->dev, DPM_ORDER_DEV_AFTER_PARENT);
+		device_move(tty_dev, &conn->dev, DPM_ORDER_DEV_AFTER_PARENT);
 
 	hci_dev_unlock(hdev);
 	hci_dev_put(hdev);
@@ -322,7 +328,7 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 {
 	struct rfcomm_dev *dev;
 	struct device *tty;
-	int id;
+	int err, id;
 
 	BT_DBG("id %d channel %d", req->dev_id, req->channel);
 
@@ -332,28 +338,28 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 		return PTR_ERR(dev);
 	}
 
+	id = dev->id;
 	tty = tty_port_register_device(&dev->port, rfcomm_tty_driver,
 			dev->id, NULL);
 	if (IS_ERR(tty)) {
+		err = PTR_ERR(tty);
 		if (!test_and_set_bit(RFCOMM_TTY_OWNED, &dev->status))
-			tty_port_put(&dev->port);
-		tty_port_put(&dev->port);
-		return PTR_ERR(tty);
+			tty_port_put(&dev->port); /* Drop the initial reference. */
+		tty_port_put(&dev->port); /* Drop the registration reference. */
+		return err;
 	}
 
-	dev->tty_dev = tty;
+	WRITE_ONCE(dev->tty_dev, tty);
 	rfcomm_reparent_device(dev);
-	dev_set_drvdata(dev->tty_dev, dev);
+	dev_set_drvdata(tty, dev);
 
-	if (device_create_file(dev->tty_dev, &dev_attr_address) < 0)
+	if (device_create_file(tty, &dev_attr_address) < 0)
 		BT_ERR("Failed to create address attribute");
 
-	if (device_create_file(dev->tty_dev, &dev_attr_channel) < 0)
+	if (device_create_file(tty, &dev_attr_channel) < 0)
 		BT_ERR("Failed to create channel attribute");
 
-	id = dev->id;
-	tty_port_put(&dev->port);
-
+	tty_port_put(&dev->port); /* Drop the registration reference. */
 	return id;
 }
 
-- 
2.53.0



