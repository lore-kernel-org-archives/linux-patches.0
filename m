Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442068;
	b=MT1YMVa1g6+qGzVR3mohu/t1tqE0OZ1ay3j8hUCf9rxieCsEsY+l41wDG8l4mAapw0xF
	 aDHUDbLps/3qwGyk0Kp7/0YOG63gZN7WB8hIHxA+p0lpgzMD1Jsu8ySaq/arLucxjlvqu
	 TpFLJbZ0LYzX0RPNg9uy9N9+QkIuQVxBx/JOKDjcd+RsyVQ00o+TBZxV0U7feJj8MPmrW
	 AeAB3w1N2EzKMeXLoaM29X89/CugXUGfiF1Bxwh6Dq3bELh1sUmQFpcCEEd54dkltH3dH
	 dUoqp6wCI++mvDb3hINQqrvAlLAms1ZIF54dl9llZegm/xprYzlRuZdNnkMkUSuHX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cEzFvsrSLgcM1lGxT0rf8Cv4jzlAojyT1kqjTFSF3vA=;
	b=1JU22p8k1bKvNG2WDdSKYBh1PpTWg0Ou37Sp2VN8JIe/FekjLNCTqQvVJv0QFsGhgwOz
	 gpZY9UDNIlFn7OHvfbSt+2Jy+eo9Q+235+xdAi/Ndb+Bmr8iD2u3vOOf4Jp2+ubg3/Has
	 6kZPEIJ6AicyALDKPpD7BzcKedSyxJW3A2mfkvVQlG0G68MBww8lSpRbhNUuq342DHZd8
	 Dxc3dnv976Ch3d2+zdRGCg49oiz1fDVYyvBCDl4x931qTcbxTdJBaeOXEEg/UJA7Cm5z+
	 D96dX9g0sQrxjJlB4VGhXyVKjXvmZeJo92oRw6Cav4CiJxHtitQQNFB9QQhQFxd0wrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=orG3S2IE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5465606A31D;
	Wed, 16 Dec 2026 17:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=orG3S2IE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5B31F00936;
	Wed, 16 Dec 2026 17:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442068;
	bh=cEzFvsrSLgcM1lGxT0rf8Cv4jzlAojyT1kqjTFSF3vA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=orG3S2IElLlz0HvDwh9o9+9wIwzAKmXRFixCs3+CLZtYjvHwV0CCMPH6beRAdcSUn
	 mvZEGRhEHoNZ2VEhFJhU2OykzMN+rJ3/hD+SJNXJusXi5V/Hyw0Cv+KefU+gsC0a6I
	 qub66GpM7ys0l0s1nbrpDjBgkzGw9GEKiQoWDC0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 649/747] Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
Date: Wed, 16 Dec 2026 15:51:59 +0100
Message-ID: <20261216145322.960767653@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 19ac3e9cc71193de1036320cb2f6daaeb2feb905 upstream.

When XenStore disables either the pointer or keyboard device,
xenkbd_probe() leaves info->ptr or info->kbd as NULL.
xenkbd_handle_key_event() dereferences info->ptr->keybit and
info->kbd->keybit before checking whether those pointers are valid,
causing a NULL pointer dereference in interrupt context on key events.

Check info->ptr and info->kbd before testing their keybit masks and
remove the unreachable NULL check below.

Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127201050.3532488-7-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/xen-kbdfront.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

--- a/drivers/input/misc/xen-kbdfront.c
+++ b/drivers/input/misc/xen-kbdfront.c
@@ -98,9 +98,9 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (test_bit(keycode, info->ptr->keybit)) {
+	if (info->ptr && test_bit(keycode, info->ptr->keybit)) {
 		dev = info->ptr;
-	} else if (test_bit(keycode, info->kbd->keybit)) {
+	} else if (info->kbd && test_bit(keycode, info->kbd->keybit)) {
 		dev = info->kbd;
 		if (value && test_bit(keycode, info->kbd->key))
 			value = 2; /* Mark as autorepeat */
@@ -109,9 +109,6 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (unlikely(!dev))
-		return;
-
 	input_event(dev, EV_KEY, keycode, value);
 	input_sync(dev);
 }


