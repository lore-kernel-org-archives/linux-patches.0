Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435959;
	b=QClbUsGfc+hVHC40pMdAE/bkz+B7DVj2CQnnD+cFpdIYBQJ2+eoaXJz0oZHmVO4PwovW
	 chm/dw9DCwq1moWfv284/h8VCo35Lo8/WR05hor546i67ee1emzDsXKs/YqUS5yxPgtwy
	 0gw+odN3or7ZlHLKxLJFThI8oimNiFqACIlXNuN8WkwcddkD2BgwemlLJCWcC77DF2dDH
	 +/YyG+QOsIJhbKssMOaUyKNYBU+5uKMuS9QR6K1eTFUgI4xFGXinT5oL6LMrVO8haO/4s
	 N3Sy35vzZRFirxPZiVk3GiDZWAcQrTr9+PEdeDQaQaZG3snO7p2hXHvovg1U4LPPO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=631O85q8DpgQOzlXe4DIlbqUPb2MpZNdAJuq6zwmDmw=;
	b=UlQPbFJBirqDzS+l9HtTZwCKw7CrMaAF2xbtHjU4gsy7WuPJ25ict8BrRzC2FobYvG4L
	 c2HG/1Fi18Xzq/iX7qjGHZBtj6zpa+hIvatkXWUtOhsfQU4OO4wB6o7R3RWfreKFvUCbc
	 V9Tu2A+RiQSGEWd5v7KpLK8qOdhoURFvPjiAliklLUvOA1Tq54ZqGC+OwkJkkbHijTbVh
	 yKiL9fyLeHNCG8779kZnn0n16OSZnH38sdMblc49ui/l2o3d4a9RMz2AbmMfaoiGp/RxS
	 Qcd+3qaksSXuhzvUrfz539n4SemByWIItXmtCEMnW/I9HKN3iHgd9ETXuOuWck9H80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NaqAVCCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B81606A691;
	Wed, 16 Dec 2026 15:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NaqAVCCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EFD1F01569;
	Wed, 16 Dec 2026 15:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435959;
	bh=631O85q8DpgQOzlXe4DIlbqUPb2MpZNdAJuq6zwmDmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NaqAVCCqqqfTt8wwG4wKn1ksCSUsUXzpmPVkclekEktml36lKL3wyuv2yZZ+B1exb
	 ngMqmUYlbbTHp/+WZLvBWJfqxzUxiYKtFaa6TUI+VZ2wq5wWbJUmehA1EHT+v1Y6CV
	 F3UpTzOpSTZAukGKwzfbvvKs/BDlO/iFHjvbg9vs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guo Zihao <guozh23@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0885/1124] Input: xen-kbdfront - bound the backend-supplied keycode
Date: Wed, 16 Dec 2026 15:50:26 +0100
Message-ID: <20261216145404.971045248@linuxfoundation.org>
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
 


