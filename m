Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445501;
	b=4gwAf2XVnzCosoPMTpko1bSNMeL1/3JC2L71tAodEANfYZIrhy6cYm6VgwoW451v1FTN
	 nboVtAN8QFtSi8PxJ6ov5KYWEMrpBMjhA4OfMprrDIUyu+1Xeg+J3e+MOE4GjIvmFtBPe
	 GSGnoZrj+btauieu40imjkPblPKcFpZx0iT7JSt1YVz5HogszpaStvUWDpcHc09acywn9
	 EwHQMWt9ac+AFw+ilF5FmPe315bbYUHqsZUN6WgaOv40dxgPQekES7X/RldFU4OcXWW0D
	 mNoifm+XvURrJmVQ3WK/2gTZE9ygpPFU1j29jrqRo6OoJl0PNPLmeUG0WBIytoIG0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lbl1ZXtG+oQkfbYt0bjxuukueo1kw/Y9vBjFatNscuI=;
	b=JUGdo/lTNq3XYBBqmBkCJttpTNBpjG78DilllKMUkNHD8qGbmFeaZT+XZJDeQ9ZygkO/
	 aZd4jBeoiyS2BrbDqXeADsN95LSkQCO/4Yx+VwNnEbfsAVTwdoa/ASpeJM/qbAZuA/fAH
	 0mOz99fXIwoT2d4pBSQWp8OrBeRtdYEvhk3TjHzVZ9uwQOO75sf2lGx1etwp7smBe5nsx
	 DBL3GNvMxBdJ5TYbmp+HecQRSXuo39NxmeQjaK/ykR8SQl5UxEvpuP++V7mC9DtZHgC/t
	 JIKflh9L6n2jKcj/gskQecQJx/k8bhYQHUV3gMSr4S8HPa0rsMUOxsL7+wmK2+E49oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7Rnlr+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A578606A320;
	Wed, 16 Dec 2026 18:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7Rnlr+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D391F00936;
	Wed, 16 Dec 2026 18:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445501;
	bh=Lbl1ZXtG+oQkfbYt0bjxuukueo1kw/Y9vBjFatNscuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7Rnlr+I/G4YsD3rbSnbjq/E8VNulPJMTUD4rJyuVGhRhF1as/rYAJzT061lNO1CR
	 UA4wfz6XaOjZMzgBQJ7d+UEcq7PjGMZZ/YYmunVL6asvQOKMtrO8aDDFo3jx2Y87UQ
	 P7L2Aw35JmkGyPsoouHDbVy0pDGnKCHGfAKq8Hl0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 482/540] Input: pinephone-keyboard - request IRQ before registering input device
Date: Wed, 16 Dec 2026 15:52:19 +0100
Message-ID: <20261216145259.550402371@linuxfoundation.org>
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

commit 90cc2f75cf72b2480e320f2fe5135cf5df4eb3e3 upstream.

ppkb_probe() registers ppkb->input before installing its threaded
interrupt handler with devm_request_threaded_irq().

As soon as input_register_device() exposes the keyboard (including
synchronous open by the console keyboard handler), ppkb_open() enables
matrix scanning.  If a key is held during this window, the controller
asserts its level-triggered interrupt line before the handler is
registered, causing the kernel to disable the unhandled IRQ.  In
addition, devres unwinds in reverse order on unbind, freeing the IRQ
handler before input unregistration invokes ppkb_close() to disable
scanning.

Request the threaded IRQ before calling input_register_device() so the
handler is in place before scanning can be enabled and outlives input
unregistration on teardown.

Fixes: 17406967ec0f ("Input: pinephone-keyboard - add PinePhone keyboard driver")
Closes: https://sashiko.dev/#/bug/linux-f24d8390-cd48-42d7-a3ea-c075b69c127a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-10-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/pinephone-keyboard.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -431,12 +431,6 @@ static int ppkb_probe(struct i2c_client
 		return error;
 	}
 
-	error = input_register_device(ppkb->input);
-	if (error) {
-		dev_err(dev, "Failed to register input: %d\n", error);
-		return error;
-	}
-
 	error = devm_request_threaded_irq(dev, client->irq,
 					  NULL, ppkb_irq_thread,
 					  IRQF_ONESHOT, client->name, client);
@@ -445,6 +439,12 @@ static int ppkb_probe(struct i2c_client
 		return error;
 	}
 
+	error = input_register_device(ppkb->input);
+	if (error) {
+		dev_err(dev, "Failed to register input: %d\n", error);
+		return error;
+	}
+
 	return 0;
 }
 


