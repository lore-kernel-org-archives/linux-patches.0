Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439557;
	b=LB4yqm8JAx52Kc6rz00lsWdNp0241vlnFLSQyUAnn9S/pxDY81xRd1vuFUTTdq95n/O9
	 oXUwewALiduSr+jAm51zoM9GxmbF0HNE1zo6pI3pI6A9UFTQlV/2s3d/Yeq8688Dov0An
	 kq9IdZJlULdYiF2M6VLTDcmxzhQ+yt7lIypEV6+xaaxXr2OVV8VZpgrGpTF3Fubz82epO
	 jTp0GfOg0qnFEOB/jh7hv60seLTBpnZlweZM8F/Pm/wusDTtevzi/3uuI8vhj4xkSJonx
	 UAqsJBkcxevqq2d2QZBvuPRp1ZoWG5VrUqQzlBQSi903qM5o86s6wMU1LfxoB7ZsC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u+hHuzCdy0kaMAQXKN4IPSObCAhMJwlnVKu91E5dznM=;
	b=UyhrmXn/QBn1mj1Cb901kW23SbEzU1K1RdXjgvwVOx+/5HOZ0t8OS6EU4+JfQ3MS14Cl
	 2Iosx7J+Yl2iNMA8c7GQ3EOZl+RKDEzK2su1QpiLZbGvQf6wyCwZWY6vaoOHk3aKVRIYn
	 8ZCv+PWvh29fketDbvxwVfJR5LC2zrD5PQ2pTmODggIhwr87xp/PNq4Do9a9XiDrZJk97
	 Ckmjjyrtv1BwYrXHziN7KqfzTL7Be131UmLz++BMRrMtiZ2ks30EeGbZgSQ/DEUEuBhlV
	 sT1MFHuQ4N96+Ev+fKlN9amJ27jiyEP/PhcTaoMl+nlVq2DSn2YwJf4lIvJMWDPBr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TNuAT4kK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041FA606A31D;
	Wed, 16 Dec 2026 16:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TNuAT4kK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA421F00936;
	Wed, 16 Dec 2026 16:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439556;
	bh=u+hHuzCdy0kaMAQXKN4IPSObCAhMJwlnVKu91E5dznM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TNuAT4kKuL9D6EWeQH8QgZ4P816TS2Bs9K1FhzikBJ2eQ5mkz4v8CKqXMZSalmM9J
	 wZLUShDjgGL7tIMVORpkWZhKoLx7wtlgZzNDoB9XeygfzqpSgTzwaZ8NoA7//zKGnc
	 RZEa5rov824/sz7cexAJjZfZtZiCrFdbKpadSdso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 739/986] Input: matrix_keypad - only stop and start active device across sleep
Date: Wed, 16 Dec 2026 15:49:58 +0100
Message-ID: <20261216145346.629511625@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 853cdc5a9518cf7db444dff499ffcb530fe99560 upstream.

matrix_keypad_suspend() and matrix_keypad_resume() unconditionally call
matrix_keypad_stop() and matrix_keypad_start() without holding
input_dev->mutex or checking whether the input device is active.

When the keypad has no open users (or is inhibited), row interrupts are
already disabled and keypad->stopped is true.  Suspending calls
disable_row_irqs() a second time, unbalancing the IRQ disable depth, and
resuming clears keypad->stopped and schedules keypad->work.  If the
device is subsequently unbound while still unopened, Input core skips
the close callback (matrix_keypad_stop()) during unregistration, leaving
keypad->work pending or running after devres frees struct matrix_keypad.

Acquire input_dev->mutex in both sleep callbacks and only stop or start
scanning when input_device_enabled() is true.

Fixes: bab7614d6d1b ("Input: add support for generic GPIO-based matrix keypad")
Closes: https://sashiko.dev/#/bug/linux-340f2a74-becb-415d-b1c2-6da8f05a8bd8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-4-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/matrix_keypad.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/drivers/input/keyboard/matrix_keypad.c
+++ b/drivers/input/keyboard/matrix_keypad.c
@@ -269,7 +269,10 @@ static int matrix_keypad_suspend(struct
 	struct platform_device *pdev = to_platform_device(dev);
 	struct matrix_keypad *keypad = platform_get_drvdata(pdev);
 
-	matrix_keypad_stop(keypad->input_dev);
+	guard(mutex)(&keypad->input_dev->mutex);
+
+	if (input_device_enabled(keypad->input_dev))
+		matrix_keypad_stop(keypad->input_dev);
 
 	if (device_may_wakeup(&pdev->dev))
 		matrix_keypad_enable_wakeup(keypad);
@@ -282,10 +285,13 @@ static int matrix_keypad_resume(struct d
 	struct platform_device *pdev = to_platform_device(dev);
 	struct matrix_keypad *keypad = platform_get_drvdata(pdev);
 
+	guard(mutex)(&keypad->input_dev->mutex);
+
 	if (device_may_wakeup(&pdev->dev))
 		matrix_keypad_disable_wakeup(keypad);
 
-	matrix_keypad_start(keypad->input_dev);
+	if (input_device_enabled(keypad->input_dev))
+		matrix_keypad_start(keypad->input_dev);
 
 	return 0;
 }


