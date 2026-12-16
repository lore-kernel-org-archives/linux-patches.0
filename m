Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442040;
	b=1OLmyZZi+PiMDN+w7NMDhv9hDDA/MpbtKtWIjdCUyvVYWkOIN3BWnx8Qq4p35/FA9gBM
	 /MqLgZnV2qmUED5K+4WaUlbKT/NbhMFsqUCHEeu6xpytzKU2LWClzzTiChD+uaguaXSZP
	 FK8mCGQ5TJKd9ZdPqZwjoxCyZ7iT7PCrsinADowz0O9UiRSOI9aG8XtRYxKqdaj4SOjJA
	 R/c+6O9YKnilUffv8xVdofNbBhmCtABjFU7GjiB3xHZ5IK2w9bTrSF9JsPQO3Q/6tC5LB
	 7wM8c0VUuhScWn9ZwmK9ROFIK0NyrG8T6A8rmG0COWAi8oCaX5LjGW3sGpuunJEHy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XsSIduRIMb1A7Co2sfxyYK46/VxNID0+J6khCl/7WxU=;
	b=nOwZzA5E5Vo+2fZ8fk3g8rKeFo2jtPzTwwRoTXg8m74YBSv9H1WTjGbRWYxd4tJtxYZf
	 AQalthQk1U919mEBqxNy7fkw0b1Sp5wB3M3xo1Pm55y6+7qtIqhDbkOXOiF7qJaFqjckh
	 bQ0ApV4NwL3Ous5JwQiPCecH5P+yglK09WGc0tcbpqZDPhj5A7GDP47o6Z3Ye6btqFS69
	 Jh/YHLtIaeQ38lUr4Tah72V033Hln3lSLD0xHIMga7/iicvqyB4WntJTjRIH8ZuH/tvJa
	 Rv093atjpKfSkYgMYw/SeL7XkvKRKVRTHBWkei8Ep6bNnP16gEL3qIq3iopsCzI/HuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H3uGMTih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E69606A31D;
	Wed, 16 Dec 2026 17:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H3uGMTih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FBC1F00936;
	Wed, 16 Dec 2026 17:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442040;
	bh=XsSIduRIMb1A7Co2sfxyYK46/VxNID0+J6khCl/7WxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H3uGMTih/gvQBWk1Mbh3PVVaNpBhliDg1bW/hqDhKf2n473E+Bfm4Vw13NX3UXEEe
	 Gm0bP2GN2sudI/KIypyqJcyNm6AFT+RE8RFA5DcJ9WoEDUA2PI8EWSPR706ch7n9PO
	 i3Qdvop8l8/niSFR4iL9btW0XA9O8no6OQQYEEeY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 640/747] Input: matrix_keypad - only stop and start active device across sleep
Date: Wed, 16 Dec 2026 15:51:50 +0100
Message-ID: <20261216145322.746950092@linuxfoundation.org>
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
@@ -244,7 +244,10 @@ static int matrix_keypad_suspend(struct
 	struct platform_device *pdev = to_platform_device(dev);
 	struct matrix_keypad *keypad = platform_get_drvdata(pdev);
 
-	matrix_keypad_stop(keypad->input_dev);
+	guard(mutex)(&keypad->input_dev->mutex);
+
+	if (input_device_enabled(keypad->input_dev))
+		matrix_keypad_stop(keypad->input_dev);
 
 	if (device_may_wakeup(&pdev->dev))
 		matrix_keypad_enable_wakeup(keypad);
@@ -257,10 +260,13 @@ static int matrix_keypad_resume(struct d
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


