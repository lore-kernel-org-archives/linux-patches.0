Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443904;
	b=GOCZCmbxpoihHQobcusY5Dv6jVjHgLuLVqStVrvg5pN74xLsdcnULKNsBS/hVxEFm0j5
	 jhrsQDt5rImP+AHxIGlr6BxYFYCm97JryxJLGMfVgCA9LE/ABwzdlOjddAAM8NMkOieeR
	 5bBhmPhFndMNcgToMdk5rN7S5WZhsddF/Ikv4Lt0sCN6vqaPspdPpUttd5qevcknPRuKj
	 uJoADbpXqGM/0xdmnFiPijh2vZRpSb5kVR+Rh7P8b7jFwAYWxAG9qhGS6i5NFCJ595fiY
	 Hz1nZouFdgpnNp097GEy41hFB7QJFTJxD+QJN98tdia8InBzsi73uLGUaZIpPvi0+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2+sGFR7oP9AHdJm/TlMsRJsN7X+w9/vUMPAJsgs29U8=;
	b=zUSWJBGrGOwsd72c4Lx2TMeo/jxeSl/ppcYRYVPlIWCDctP51JH6W2MurpFMmZwgC9ns
	 hB++IpVasxMv8XbM2PKX3MUa3NiK1O3fO1Fn0XWHJ8ddh26AiA3ZN1Vrmm9cz2wZHRBF9
	 HHKGGROm1Xaviil/vrYhthaaWcHlTX4+HFdo1AJBAonosJjconsuLe3d+GR3u6/hagAm6
	 /35WRGlQKzwKnKAJOAjxd3aLWhVK0PxbclZ6GoFixOe3YnebpAdhU8+xqidCcFCF0PoKV
	 RWEfICAckVPVNkuOp86fMdCWHQHqOar9uX9aQrkEfQb8tVtVteYSsIK0CtOXXivw1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sT9twmJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DF6606A33A;
	Wed, 16 Dec 2026 17:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sT9twmJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1F21F00936;
	Wed, 16 Dec 2026 17:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443904;
	bh=2+sGFR7oP9AHdJm/TlMsRJsN7X+w9/vUMPAJsgs29U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sT9twmJ6keVRoNf8EmOnnVWqZN27XjTuI+0bsXezs9WWQP7VYcdfE8zyeEm5To+II
	 6joKQGhUsjPrAA8bONnxU/Yut934EX2fKlITFf1Ez0nte0roC6dL2NgORRtiN5nZrC
	 FgCw8TRfsCEWZ8cfN36SzHZvVzfGGMqaMiXDsPjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guo Zihao <guozh23@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 552/631] Input: xen-kbdfront - bound the backend-supplied keycode
Date: Wed, 16 Dec 2026 15:52:08 +0100
Message-ID: <20261216145308.869707928@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
 


