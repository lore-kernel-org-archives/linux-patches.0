Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445498;
	b=uILdTAQciibeCswXoxvdDDUxDY3ZhbiLL6fRQYQXVs3gZQlNoXm7t+hJbTb/Ao0YKkyU
	 HASN8eh0BRamC8y6B2w/lBHru4GUBDshiQKE829lYcNciUBB0LZOlr73vdob+xGrEE7Wh
	 ssWFJJNhPRh8uK45ddAJ/hDtqshj5G5yGsJb9ojQWfK5orPFp5MUQ8ALzNsIQD2KlW9ba
	 95JL37Qf9s9gvWqCvcwPUiPkRMu71gW6R968C8zZXGM9Zgt+nzyg8w7f2zIc+JYu5IGoB
	 cd+2ObjMFAUtlN/WdcVPJGGdR97apmy4r+ab+dl+o/lvSJfGI43uGnzb/Bj+7ZJrUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84SGuovDQp0aaoi6Mx2BSUJBTyrVC/UPrNT33CFKnI8=;
	b=qMIXiIZ7MxhTrc8S7d7q2E2HXkfaECuRG7nOVdude9HvrnSi+vCRglk/L7hK7WBL1YTr
	 TIsbsmnbsPseRSYtXyfPy2QJfVQmx1dOIWgNRtZNVdyLdXVMIcCVqP2Ar/myk1vqKpm3y
	 wOPdxtv5HFw9iMPeXtGr2bRRew2vJfiwivhs/rMkEpPedn3GHXCVNhygXne3UaYu8XB2E
	 7uUkMQsguDvDk/+p2U/TnW9PZQeezMkPO9YC5/wpt0+t7BWcEnd4xJeLFRj9j8ztrCHfT
	 BGb3IIbKPVyIXRW5EB87DOh35mjplfi0bXYtFMw7zl8SkC+ttp26kMKmqvzgj+fbTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eZr4NUOU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797A6606A320;
	Wed, 16 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eZr4NUOU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99651F01562;
	Wed, 16 Dec 2026 18:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445498;
	bh=84SGuovDQp0aaoi6Mx2BSUJBTyrVC/UPrNT33CFKnI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZr4NUOUQsd/mG0HE4l2Ay1qH4Kx/D7QNMi71B7azeMo37B9gnRzo9iJjp3JEiSCe
	 QHEprTgELccX2S6FEDDL/MH9biChd42BRRQLQGbigQ4KxXTbYfz1+z8v0blWiMD1Tp
	 l5Du/GMkLvSm1bl2gStTq1Lrh2IEGu3JgP56Vxd4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 481/540] Input: matrix_keypad - only stop and start active device across sleep
Date: Wed, 16 Dec 2026 15:52:18 +0100
Message-ID: <20261216145259.525840773@linuxfoundation.org>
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
@@ -276,7 +276,10 @@ static int matrix_keypad_suspend(struct
 	struct platform_device *pdev = to_platform_device(dev);
 	struct matrix_keypad *keypad = platform_get_drvdata(pdev);
 
-	matrix_keypad_stop(keypad->input_dev);
+	guard(mutex)(&keypad->input_dev->mutex);
+
+	if (input_device_enabled(keypad->input_dev))
+		matrix_keypad_stop(keypad->input_dev);
 
 	if (device_may_wakeup(&pdev->dev))
 		matrix_keypad_enable_wakeup(keypad);
@@ -289,10 +292,13 @@ static int matrix_keypad_resume(struct d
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


