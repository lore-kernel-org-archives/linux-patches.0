Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917171;
	b=AdKjEwL8tLAHlpPTXoP1lp0YRT6UbvxWM2zw2NKkhBKwcE4dInLNKFqv5gTW9olZDINp
	 KsunGhXhqreWYlLRJeKougyE7hfrpMXoTENgbl3jcsj/MdfXaQR3TV4TTtof/i29312Vy
	 lhQfv31UdLO4LPSNLmrygZEJ6ebVljuSExWp2wSW8yUBgaHgSFn/Hq+1UZv3mkzYlq4TX
	 ZccreGlrBiJ1uE9qV7dFG+6AliYi731XUmEkCOsgdlqeQx7c4WpzTBZ+uX7VIKgzyVKAC
	 VSaYjWpYNu89yKLvcP30jw/02JKuYvzkZT6t/Z2ryLNShbbveHPZQjmikXn8OwzPs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TYTq4MsSsfW7MdBdFzSytnLUqUOutMDG1iH7hRt61YI=;
	b=htSFJlADvI3bftRVhszlNdjmo9rve0MZPMWH33kzyJ+Rz/ZX1s0r0gbxoLRERx9jCm1R
	 RTHYur1oS5hG9N95QaqGi1UZFnzGVOgAFkegRZjR0BFkEa5G56olZfqKDuPbqETq59e2w
	 yg8jPXUwQSoOqApJ2pabbHeZCTgur3du8xBQycA8BQ6pFjfuJjdvCjHcP5CY3GFW8nzcs
	 ORtiiC8NkFZhZgRTN8hwdLpgz6dAchBGGVIBx3tZw3uoYI+mDb1gD4LTBp+5iHe0vONtv
	 zfE2zlK+epX4OiuNZGI4RUqSsXiyo+SVbgz9qrBfuaLVLGh4ZiQ8k6RXRkR/SqtS25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1A4y0Bt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E186360A2616;
	Thu, 10 Dec 2026 15:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1A4y0Bt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078BC1F00AC7;
	Thu, 10 Dec 2026 15:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917170;
	bh=TYTq4MsSsfW7MdBdFzSytnLUqUOutMDG1iH7hRt61YI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1A4y0Bt7mThZS6/8ANaefegrCkinRpcKMGv4nIws7Z//uKdfKPRRy5smnhIeem/GI
	 4so9DgYmfUdkUWyZOoPZhJfoLKkl1Psq3Javonyp3DxtzyVDKaHFeYc4A7OTpDwmjc
	 CELVDB8jKfVisk0Exck8CXfMdTouw7U/nEG+Jacs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com,
	Leicheng Xie <leicheng.dev@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 134/443] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()
Date: Thu, 10 Dec 2026 14:35:37 +0100
Message-ID: <20261210134023.608172955@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Leicheng Xie <leicheng.dev@gmail.com>

[ Upstream commit cc0b0a62cbdec439eb67fd94dd6e7e2c061c62eb ]

__rfcomm_dev_add() inserts the newly allocated struct rfcomm_dev into
rfcomm_dev_list and releases rfcomm_dev_lock while holding only the
initial tty_port reference. Back in rfcomm_dev_add(), the device is
registered with tty_port_register_device() and further initialized
(dev->tty_dev assignment, reparenting, drvdata, sysfs attributes, and
reading dev->id).

When RFCOMM_RELEASE_ONHUP is set, a concurrent task can open and close
the RFCOMM TTY device as soon as it becomes visible on rfcomm_dev_list.
rfcomm_tty_install() takes over the initial reference by setting
RFCOMM_TTY_OWNED, and rfcomm_tty_cleanup() drops it to zero, freeing
dev via rfcomm_dev_destruct() while rfcomm_dev_add() is still running:

  BUG: KASAN: slab-use-after-free in rfcomm_dev_add
  Write of size 8 at addr ffff88800e85b3e0 by task rfcomm_uaf_poc/179

Hold an extra tty_port reference in __rfcomm_dev_add() before dropping
rfcomm_dev_lock, and release it at the end of rfcomm_dev_add() after
caching dev->id. On the tty_port_register_device() failure path, use
test_and_set_bit(RFCOMM_TTY_OWNED, &dev->status) before dropping the
initial reference to match __rfcomm_release_dev() and prevent a leak or
double-put if a concurrent open took ownership.

Fixes: 5b899241874d ("Bluetooth: Release RFCOMM port when the last user closes the TTY")
Reported-by: syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=11542ff1d167fdffa1fc
Cc: stable@vger.kernel.org
Signed-off-by: Leicheng Xie <leicheng.dev@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 3f785ac73b3a ("Bluetooth: RFCOMM: hold port reference during TTY registration")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/rfcomm/tty.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 0578bb1ee24b6..95bbf0a8f48a0 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -306,6 +306,9 @@ static struct rfcomm_dev *__rfcomm_dev_add(struct rfcomm_dev_req *req,
 	   holds reference to this module. */
 	__module_get(THIS_MODULE);
 
+	/* Hold an extra reference for rfcomm_dev_add() until setup completes */
+	tty_port_get(&dev->port);
+
 	mutex_unlock(&rfcomm_dev_lock);
 	return dev;
 
@@ -319,6 +322,7 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 {
 	struct rfcomm_dev *dev;
 	struct device *tty;
+	int id;
 
 	BT_DBG("id %d channel %d", req->dev_id, req->channel);
 
@@ -331,6 +335,8 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 	tty = tty_port_register_device(&dev->port, rfcomm_tty_driver,
 			dev->id, NULL);
 	if (IS_ERR(tty)) {
+		if (!test_and_set_bit(RFCOMM_TTY_OWNED, &dev->status))
+			tty_port_put(&dev->port);
 		tty_port_put(&dev->port);
 		return PTR_ERR(tty);
 	}
@@ -345,7 +351,10 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 	if (device_create_file(dev->tty_dev, &dev_attr_channel) < 0)
 		BT_ERR("Failed to create channel attribute");
 
-	return dev->id;
+	id = dev->id;
+	tty_port_put(&dev->port);
+
+	return id;
 }
 
 /* ---- Send buffer ---- */
-- 
2.53.0



