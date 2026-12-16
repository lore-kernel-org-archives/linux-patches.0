Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443884;
	b=Mc2RGf8Lj4ZL5l1kKs7Yd6W8RG8jD7t+hkoMwTsIzLVtaYcdFAWsN5B54zKLqpzVjG7k
	 YZtWxKqURb5VwOBT7gFDXqV2YxEKIgsAUVOHdKITLI6gmHZeV5CbxOM9O0iTfonHfljt6
	 fBxbmNVdR0/cidwZcR+gYDw0T/BPg2r8PT72fEvYszrPxrAiTtpNU3wAdA9TPaSUu5RVA
	 C5tfzEoydp27WsTVCgYjEM5BU2rUXlCWDrj/y1WrPVN9IT6kOoXmYjWuE7V5bTkybLnhr
	 UdU06L+ozLoEvDNz7W/wk4SKE/YCcDvLjQjBQkkMxvMXjJkhOqzbYIH4WK7jag0gmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G2TIbLJBYs3nI3D3SZNPb4A6lFxztVCi6RZVaE2gRFw=;
	b=OPSBmvaTsdilcnYtSr7zR3MMT4UyOCNGm4W9sXotZnaza17rwS2CiaycVXhDfWIKez4L
	 eN/17LiFhT2lihDa4tZfoS73c5NYEnCd8Ilkw93c16L+MyC5QNHdq7jSlLZ/AFRIzy0Fo
	 taLozLfoO2au4v4cVzc4D5gkLPrqwQOZmUI6qA1KhJTuIiHQUsepWvR34n2YqjyKouDNS
	 S8Om1NhtwDM95YbJQwjIfufrTHvaTXiVHuIIsgn+PAP4TnTMILcXrIcbOd5tm1xk/CCox
	 0xSNozUkD5OjFls8zYQMGTr7GjUe2HcA7JLzNjrK6FtmTkz3l5YddAthcN7oKdL+dGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRrgjWTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAF4606A337;
	Wed, 16 Dec 2026 17:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRrgjWTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7B31F00936;
	Wed, 16 Dec 2026 17:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443884;
	bh=G2TIbLJBYs3nI3D3SZNPb4A6lFxztVCi6RZVaE2gRFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DRrgjWTXRjn7oJyRyK2hx0Pfs67RnJ9LFr9i4ZMzqb4R5unQ8kbn5GWVrmGsoKPZj
	 +SCPDJJKU3ArDqXZ9tmZqHA21ylelBjv0G95E0Auvi7+x4/IhFGzsDx9h8HWrJlnRZ
	 8L0YrUKTOfd3FgCQAeuo+uoFUoT2XJq3/Jicbc1E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 545/631] Input: matrix_keypad - only stop and start active device across sleep
Date: Wed, 16 Dec 2026 15:52:01 +0100
Message-ID: <20261216145308.685475446@linuxfoundation.org>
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


