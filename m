Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912047;
	b=2Lurf5iAnbHsCAO0vqmP+YbVtdv7zRw8YvJ/r9KlzhH3M8FRJBMp1YuuNIQo2FIXrpbF
	 A39e1TW/QFmaBazbwLWhfTj/PJkn0vvijpRza3pbnDCKWkjusLP7kSchmTUi9tOGs38Cf
	 fHkD0QsEt5MyRQP3FtDLLNo3GdEz26dv8a9dL/4Gjqmy0rdUV4hVwYA11Jsc0mowgZoUp
	 X8bZd+r1Sfb/dopiU9RIv/pkoXvV+MV2wlZU8ITxGP+ctSXUgc1LbvLT70id1WkRr6jU9
	 WcwOEVNnE5G/2hYZFeZ5GQvMTjQPOLS4HJF1kvTA/vsIkdIpf4QgKF4cfhk5VMsPRqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sq8KMbZ1KqgDo+6Cri26EhivAHw5WMqaA80AQCs2Xpg=;
	b=dQ8w88JXxQyeZOROz29UhuhE8XhBcNozlYA7fMk4/WrBIPYjFebn08Rmv8THi4mBTl9w
	 WpPr+pCUgK6Q4uFXEAPhF5XCU4moESA1VDMM+a7cD745QYMcLiyIafG5g3v6S8Y0nf3cj
	 40uAuSDaBlvHc1iRvw/HW4mSo30vE7lh8rEWZco/qYGC2gYGVA5mLSbcJ7+FY9a2kiGOW
	 CI5Cxi7+nBDkVvgCgHP3MtKxo1IEe59iEmG5/it2HQbXE+dLIEPRHf+a18AvmQ0O2qi2d
	 FCoSpsQB1cJ98648WL4QgsXXLahrwAEJ+WMEvCg3rJTO0/o70s7LDVHax3Ih0gktv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fRBfQlWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED14A606A330;
	Thu, 10 Dec 2026 14:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fRBfQlWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E79F1F00A10;
	Thu, 10 Dec 2026 14:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912046;
	bh=Sq8KMbZ1KqgDo+6Cri26EhivAHw5WMqaA80AQCs2Xpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fRBfQlWRGeXgBY0LmhAwwpZDkRx9tfLuLRZotCCDg9bQDbqegviUx8dBG8A4FxVAe
	 m9Qoed+sQqE1kR1puvTrMZliBl9roTk1l0T7QTyctIuhZDRX/qj9TAhrpcivVS0lTM
	 oo2UwiIrNG0X9RydnXLgOArox65/k6xtFS1TxMoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com,
	Leicheng Xie <leicheng.dev@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 174/588] Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()
Date: Thu, 10 Dec 2026 14:34:06 +0100
Message-ID: <20261210134036.582880107@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index d09f3afbb79f9..2b1ccee160c33 100644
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



