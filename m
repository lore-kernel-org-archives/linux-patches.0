Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443890;
	b=TX3MxIj4Ko647lw3IMdmaT282vEn34DVcKnW0s3xRT6U7jvg49VEvr/0glHCBcU3ATqB
	 1UJ0aP0OZqwZrUEUJMCPmOtb+fcIfIAjkLfuTUX7SWWDtK4ZSEEVPsQMCEcYjWckEourZ
	 gEiZQZpTReTyM8GC/QdO3+8037Dq06N64QulNFeRlWd+v+9xkM2DRTx8ZYI7gYU6ZAIEt
	 F5H3l9nxbFTrmfM7pYcOxCGdQzWJmkLkkBp/eRmiILm4kV/VKHqB5PHUdRUK3iRwyhvh+
	 VodFTvP+95d2Ij6xdLKZAF6juOunx9WIbqkExlDuDdlIFnoO0LlB4w4CKU59vthslZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Up3JJLNdJ/j22LGcKnlge0uJ3j6fTwkKM/XZuBd+b3o=;
	b=uUvGgsPb3+y+DDhGE/JUxcPPlWVpk8CTu/MGp2W/JlqzFjrh0/e88IipMJqVCRdlKVWJ
	 oNB6EBH766HpOQ4a3KasxbPAgxp1Z8oVmsoKH84keQgtSUMhTQbYuGR+QY4Oed8ylCb+N
	 IjMnJbfactjBJoKOt8osHzdFFPvH/pwNnAmVra3dZ48n4O9NYCAMekXlepdptTRechhgs
	 VeibmUwtN/hKa1jHKXn6BFDWsJ610+Zp6Bwc5PbzNbzbjK2iMPSJouU96vs2BaEf5e2Qz
	 +JCTBLajv3pbeY58aBNJxPhwT6O8rzIkJrNXkq2BoUIowjJH7gE8SqaS55HQVVJWYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvLKh0L9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68406606A683;
	Wed, 16 Dec 2026 17:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvLKh0L9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61431F01565;
	Wed, 16 Dec 2026 17:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443890;
	bh=Up3JJLNdJ/j22LGcKnlge0uJ3j6fTwkKM/XZuBd+b3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uvLKh0L9CPi9OIU7wNmawyFhfFEiSvyc9WQzaMQkg3jFfN5vJwivHTNI0Q/eT5sXj
	 EFH8DOeUGBxL8Qgjm0u2R26musxr8C4Ad8m980CuEVat1wVS3bC9QCZ83DP/uzcTC5
	 8Gxjs1Wy1jpiiNMqso0ELF0Q/08EQCo6GdEMLbq0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 547/631] Input: pinephone-keyboard - request IRQ before registering input device
Date: Wed, 16 Dec 2026 15:52:03 +0100
Message-ID: <20261216145308.736593060@linuxfoundation.org>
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
 


