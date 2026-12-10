Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914259;
	b=rkY6+Nvl61z+IsP5htxfbLxGFwckalzwbg2Y5gR1glPtzIe3zm+H9XKlqtkxDJakifUa
	 PJiQGhG5eBpgj/eX61FAZ3by8/3WqSkoiGDMja5al33t5Q3T2J8b9j4za+JbYoExGNcWz
	 JQWBAmlbjFmwhFBDUkT06yushN7HVD30UFdZmlemoJUXaa6aDlZ/wFIfgpiPBScbgGNc0
	 pFX27477JE8sAKN3I5Pr3E5SKc9LnMDInoBZg6GWNzqY1KosV1dpN/DsZtGiql5ndJceL
	 Exzv8h24O0d7eJGJRUIgdPiuq7gEgtkIds9AHD709bvCkG7nM82YBMonGMy9KvIgxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0d2cD+ACaDCAQmgLvkYL4hLy+UP6GAjUDwcItF64Ed8=;
	b=BpHuG0JBk4cg4ne9aemtWwJqiLxuDjrqbNmk4btiEfvHDSDdpo9dbz4zoH0ftlVMymam
	 P5VUAyg+MtaX0bJ3kAD8UHIG0cWfyONyTE+PKEQuZIXiLRiqpxK+aKCzA2/mcDI64PabU
	 8dL0pfGnZxt51yJXZpVfFVBKsXFmU7a2R/XVtxVus3xTK0mWhbnVmVFmjdPEHm7fffWvw
	 oD6q+uuV0U+afkFoOQWiEj+1CuJXPfY+yeRhSXaLeZQdJSDS83wSrdLXG3TG2pdbv/KCm
	 AEWOEEeodiBBzXbP5GOHw3mt80FAIYKWFbimEoIqqmp55nU6J1i4SBs/YEV1sY2njpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RIt3lfgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA15606A31A;
	Thu, 10 Dec 2026 14:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RIt3lfgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387B71F0092B;
	Thu, 10 Dec 2026 14:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914259;
	bh=0d2cD+ACaDCAQmgLvkYL4hLy+UP6GAjUDwcItF64Ed8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RIt3lfgxx5bRH/nzhvLznkIw1TQZGq4chw9DzmwdkQnDoiTTTsbLDlsnuc3L8NTcA
	 GwYa8yLwDI0hXz7N2TNhrO1ZEITGiLb/bIdtHFhJxi6QoSndnON2jOagbUaaMuJ+UV
	 l6jurIMQYvja/GGRmNiJ+xqT1RgCumApvkvEehBw=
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
Subject: [PATCH 6.12 204/592] Bluetooth: RFCOMM: hold port reference during TTY registration
Date: Thu, 10 Dec 2026 14:34:35 +0100
Message-ID: <20261210134037.665296195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index a00c90803713c..f805a05150933 100644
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



