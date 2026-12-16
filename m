Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445512;
	b=HFLd8/mBN26VicLO2QuACS929CxrNMTnubnAqf4nYhPXjcGQ5o5sQItUk10CiS3F1Rpg
	 474jGWwwvNdwLPQA8UAk/0nAG0nHlMPFTDfprLfcwuEjbK826PuH3qZMuazVpeLb5peZv
	 2VDs+togXRCb92IA9MIH9bAnj5GC/YdXlr9wgYCPQEo8uaXrDURB/HUz+/z0LB9KaNXrU
	 /v9MOBaSUD9MJYPFTrSD3gCfvSkKJ+0EmcyWaVNCNvPzXN/Nd3yYwox8HxRsCoFAzgeGH
	 azdmSDoC/TvxCVXJjtMe1Rt6zlUQhQfGP2LSL1xHUhtvFWTIf/bpCDfG4Yjf1zNs9dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y20ErD0cnfbu/njvl3pdETV40WCG55n43EhZ5GwWuoY=;
	b=ISQ/haPDbxEhF/hNDgDzlg1U1tZJhqLhDp4tLOeGQOl8R2ueSlZ4WaEaq2krU0taQH5A
	 KDdufWoagzW8RhuH02lU6ymP5B0K8U0JEZBrnWPkBD4nL2Qfd6J2aCRYYoa6WMgTB3jrU
	 lsnR/5BnY9HhZdozFJikoJ/07qifAQWJVxNIKxyIvDXlHUykOgJswSQlCPsr32FjZS4de
	 RmjDV5uVBjC7GsfF0+zDvYK6eb8ZQ6tXsslvW9AThrLIcd8uR61k8dp+xk0O+0L+3FitF
	 3RoM6HvyREztk3VJ02uck5GeanIoGcNUBYiPRoOPDw1fbRCfUTsZGxnu7N00kGy6ygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nKP371si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0C3606A31D;
	Wed, 16 Dec 2026 18:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nKP371si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA73B1F00936;
	Wed, 16 Dec 2026 18:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445512;
	bh=Y20ErD0cnfbu/njvl3pdETV40WCG55n43EhZ5GwWuoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKP371siozm24eT5RLCKzWBj/ybas5VUamI6GfHUxP9M1k1bCtvrPrWDnL87X081x
	 28YP4lA9VwzleEiOcOQpjRA5Aiiy1VQo+C9dPYUUqbKx3GX+M4pma14VIf38weneZw
	 sQp9IYuzHt6x50x7q9ds/RNpQKfOVhLeuODBYA9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guo Zihao <guozh23@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 486/540] Input: xen-kbdfront - bound the backend-supplied keycode
Date: Wed, 16 Dec 2026 15:52:23 +0100
Message-ID: <20261216145259.658358088@linuxfoundation.org>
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

From: Guo Zihao <guozh23@xiaopeng.com>

commit 141bafd1ff19e080676accff7ece4ca8e91017b6 upstream.

Keycodes arrive from the shared ring the backend writes:

	if (test_bit(key->keycode, info->ptr->keybit)) {
		dev = info->ptr;
	} else if (test_bit(key->keycode, info->kbd->keybit)) {
		...
	} else {
		pr_warn("unhandled keycode 0x%x\n", key->keycode);
		return;
	}

The keycode is a plain u32 from the ring page, while the keybit
bitmaps it is tested against are sized for the KEY_CNT keycode bits
declared to the input core. A backend that sends a keycode at or
above KEY_CNT makes test_bit() read past the bitmap to decide which
device gets the event, and no keycode at or above KEY_MAX is a valid
EV_KEY code in the first place.

Since the event sits in memory the backend keeps writing access to,
the keycode must also be fetched exactly once: re-reading key->keycode
after the bounds check would let a concurrent backend write feed an
unchecked value to test_bit() and input_event(). Snapshot the keycode
into a local variable with READ_ONCE() before validating it, and use
the snapshot (as well as the already snapshotted pressed value)
throughout.

Ignore keycodes the bitmaps cannot hold.

Fixes: 4ee36dc08e5c ("xen pvfb: Para-virtual framebuffer, keyboard and pointer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Link: https://patch.msgid.link/20261106020217.48481-1-guozh23@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/xen-kbdfront.c |   16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

--- a/drivers/input/misc/xen-kbdfront.c
+++ b/drivers/input/misc/xen-kbdfront.c
@@ -91,22 +91,28 @@ static void xenkbd_handle_key_event(stru
 {
 	struct input_dev *dev;
 	int value = key->pressed;
+	u32 keycode = READ_ONCE(key->keycode);
 
-	if (test_bit(key->keycode, info->ptr->keybit)) {
+	if (keycode >= KEY_MAX) {
+		pr_warn("unhandled keycode 0x%x\n", keycode);
+		return;
+	}
+
+	if (test_bit(keycode, info->ptr->keybit)) {
 		dev = info->ptr;
-	} else if (test_bit(key->keycode, info->kbd->keybit)) {
+	} else if (test_bit(keycode, info->kbd->keybit)) {
 		dev = info->kbd;
-		if (key->pressed && test_bit(key->keycode, info->kbd->key))
+		if (value && test_bit(keycode, info->kbd->key))
 			value = 2; /* Mark as autorepeat */
 	} else {
-		pr_warn("unhandled keycode 0x%x\n", key->keycode);
+		pr_warn("unhandled keycode 0x%x\n", keycode);
 		return;
 	}
 
 	if (unlikely(!dev))
 		return;
 
-	input_event(dev, EV_KEY, key->keycode, value);
+	input_event(dev, EV_KEY, keycode, value);
 	input_sync(dev);
 }
 


