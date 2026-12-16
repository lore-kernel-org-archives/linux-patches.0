Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439584;
	b=0AYX1tBdwdgYIVJ1ty9Xq6vcwLGhXg0utb+NG0TqSSrzAViGDCkrdAkL8sJqnS1JrDWa
	 G0qebRYz/4irdhKhGO52JU90eWoFLmJ5FafsiaEkKYowgpELaxNaSkAo65lnhETYrNlAE
	 wesHWhEnqbkxCMrBNP+Ne4XchuUCM39cBAWELQdNcCfR2bwTdLAytdSguHY3xb9uErLKE
	 tvADe35oy5Ym2DjwDzvtCT4sG2XXOMCrRmkH4Bnsu3m1FDT9Ia+w0rsSEw43Cct2YVbq0
	 wViqQVh/Lu051rsYRlCKXeU+YzFf6ffO4qsRAQitAw0j4IAjqQ1+heDPQYbDzp2LhwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fB8+17hONTb1n939wvtLaZ+5ROgtT0O6BpsF8kVnNFE=;
	b=y5Svc9EH72MQEOQv07NfBtLH39E/e/cNr6csVm4YskJ9zWM643hKQ187DPH3mNwWu/pn
	 8C+aS1xd3yevW7OUjnolku9OYW4oBMkNm955KkmocDDvT6ssHv8eGf4kRuBggcr2dHX34
	 heVSi7Aid28HpZNA9TcdD/flX8xugsHCDW5z7V4xgqE/pQLjNqfgbBjJz94fBEbEhLbDs
	 64DAfXFD4kcTOyvIul8/h11OdrD9SzNs2xKe/lz9JVvYACRonsxb8WVXvn8VLqsJx2fxl
	 nJsILKPtdOV2n6nKi9C3NCJv9/2v3wX2AgBBzIQGQT1raFJia8Ecp2OJxso6P5iA7Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nzQ+UzQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56BC606A31D;
	Wed, 16 Dec 2026 16:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nzQ+UzQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A031F00936;
	Wed, 16 Dec 2026 16:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439584;
	bh=fB8+17hONTb1n939wvtLaZ+5ROgtT0O6BpsF8kVnNFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzQ+UzQ/T8FgAcsxgzVog00mfjevTJYoOGgTDqUDowfXj/QWh8GPIwB8jJfPB7wPX
	 XGj1WXthOPBoPYujqFj3K7OzY0tsArU8/cBEY1Nq1vPFcR5aM5xSfQXG5bU1EGqcRb
	 Wi7yReYPFMeOLQc8gRVYMj04EtCMxQLYrBxiAV2w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guo Zihao <guozh23@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 748/986] Input: xen-kbdfront - bound the backend-supplied keycode
Date: Wed, 16 Dec 2026 15:50:07 +0100
Message-ID: <20261216145346.842630984@linuxfoundation.org>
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
 


