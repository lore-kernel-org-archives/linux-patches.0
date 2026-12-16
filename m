Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439565;
	b=E8xNEzADLQaqIXSuqMldMPt6W/8jSK/Xs+n61c22HA1CtMaCmhR7zhpsk1lTLsAKkBsv
	 +gZBQeszbs85CAdkCjXbB0rZupz5CWAZajzL7RI+DijDozD5P5xbOIo9YqfJoyH/P/8cZ
	 8W87GtIG8kvkmBRHkCATPNUUzh8B47qZRsQlYbRWVVexUqw4H1PZzLo0RGmk4hVwTYRtq
	 WiqSDnPsLSVLTX65ibXkJJu+kvtCLL+uxNNwPD8KM7CJkhB8jQ5xeYoasUvtGKUyYvU82
	 cS++FIj0pZEQrM3hQQlZSQkps/tEtEdDU2cHgL0APxCZfbMcSepfoodATcdcq1B31oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TTJzHh1/p/TLlqqkFtVH/Ttm+amisLTUoXvgKqCb0U8=;
	b=y3DMCNjY3DSC/gCtZCZVFCvrgC1kOhPYY6NpJSUntVyzGHPvXiFIyU5hF7ceG1a750NI
	 h2OYH6ceGAUtajB0pwX8XubHPoAtflji5rT2hQC1gq0on2rA8hJFzF9hSvkR++QqxXvPM
	 jP8N9xR8H2YggSP/EOiRJF7Ut05pfpSJUhSjYK5A0NxGXCiegAaQqiLC+EeROvZMv3un1
	 tQmQKIr8qGguA/FACt7fSw+KGgROMHJJrb70Pr/xT8bl1fjM5a8vlSOfLsnGv/Zpth6E6
	 JAyD4wIp5rQPcY6IBrVIbRFKLZNkZ/7Ankb1URRspSg7Q7pUU1V/dpIzulEXP8W96NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JSWCgCxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F32606A320;
	Wed, 16 Dec 2026 16:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JSWCgCxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B4F1F01562;
	Wed, 16 Dec 2026 16:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439565;
	bh=TTJzHh1/p/TLlqqkFtVH/Ttm+amisLTUoXvgKqCb0U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JSWCgCxbKi/vj6yut8cpnGXrzSWvQ/kUEjerQS6wMKdeYtEf0eren4AOaKOscgvHd
	 dhCpTUED8ZzMhFeMWKt+1FGuTHCCRQ78AaspAYz8rCObeqfdR4HMiKBnh9x4ETsRzq
	 amCxS21pCZfJ4RSZKXuSOPEam0ACyv4EWAiw6gi4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 742/986] Input: pinephone-keyboard - request IRQ before registering input device
Date: Wed, 16 Dec 2026 15:50:01 +0100
Message-ID: <20261216145346.699097566@linuxfoundation.org>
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
@@ -423,12 +423,6 @@ static int ppkb_probe(struct i2c_client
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
@@ -437,6 +431,12 @@ static int ppkb_probe(struct i2c_client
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
 


