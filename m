Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435923;
	b=4vTWSxoRAt21eAVzbEzPpva6diCNYtwQ+nucsaaLYm7/b+7VdGXEtO0JR339bp1HRODd
	 xUWAZMCxVIF9sAFuKvVX2YxzO7yOFt9nfkzyoY4NuLufoBfiJ2Vl3uEYJgU5ijf6bEBHx
	 xsA/WgwDq2ZDMfo5LxxlhbsayWIkPSVpx3ivmgqD/jwEZ/wTyRofxnr7eG7y9IfM/M38A
	 ldGovGy526IH70JcSxfJrNv/vjnNkyAx/jWdMbI0S3qGh+ciBCZLiD8NaUwp42vxSq79+
	 9BhC31t6BicuKrm3e/Fizj+UMxduN3z8q148zy+YhuVMx2LMwda80RVL8GWFHWCyqRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9F9rlRVbhno98xOqUf2ONx4bIkI86hC+suPYOkUD9s=;
	b=aT4v7XWrsHJPNXlzGL7oxT5sWuRrwmLdwC2AQBIpi3Mmfv/lfbNbAV2tizQxHXTb3lyM
	 tNxPmVmxBf+0bfNSzD93xRNpxBiSGBljHVE6QBQOEQ2M8Xj1eZsA4k+Rue0jcu4fRHmFB
	 I+IYYwhF2p/KHx/Jdz5blxyamIuLVMdaHox09l3QYfL+kHrin4CH5x2tKFgA4ZtgJbg6P
	 gxeWStS6p9iX0kgFoPr7XXreZWpZAXRZDcQSlDZCwLpdU+Yy4p8Ogo2gZDC2GiD8WLpwt
	 mSD03OD32N+IzEmEPbPBJQFSoawiUe78Yc0LH5C1wWdvsT8//z6hcFEYFgQN/W0gCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F68qdven;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4B606A32C;
	Wed, 16 Dec 2026 15:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F68qdven
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C241F00936;
	Wed, 16 Dec 2026 15:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435923;
	bh=T9F9rlRVbhno98xOqUf2ONx4bIkI86hC+suPYOkUD9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F68qdven/uLVbsX8fq8zHWr/OKryeZH/yMxslVpph+j7irkLr0pK4kzWMsGUd6bJu
	 7gKqYWWsg1yoUjSkK6Nx6ASzjxQ7lY7lqvz6NiBYOPJ4EJ0CjwT806F2KlZX1ILafj
	 h6c2hswpT3GzrhHbPu9WqR3eB7thmlrZJDWxmi6U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0873/1124] Input: matrix_keypad - only stop and start active device across sleep
Date: Wed, 16 Dec 2026 15:50:14 +0100
Message-ID: <20261216145404.692894115@linuxfoundation.org>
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
@@ -268,7 +268,10 @@ static int matrix_keypad_suspend(struct
 	struct platform_device *pdev = to_platform_device(dev);
 	struct matrix_keypad *keypad = platform_get_drvdata(pdev);
 
-	matrix_keypad_stop(keypad->input_dev);
+	guard(mutex)(&keypad->input_dev->mutex);
+
+	if (input_device_enabled(keypad->input_dev))
+		matrix_keypad_stop(keypad->input_dev);
 
 	if (device_may_wakeup(&pdev->dev))
 		matrix_keypad_enable_wakeup(keypad);
@@ -281,10 +284,13 @@ static int matrix_keypad_resume(struct d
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


