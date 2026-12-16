Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442049;
	b=VAb83/aH0stCzL0v3DIonaP39ozlYrycb70MoAfcG8aVgtWYNJ/glqiyuNxN22CSHj5A
	 8UCrDyxqPmBpKpwH4J5T0NUUMzEPSbUyFm3CkAY5rYSGD8c6LKj34AHm+/W2TAtFxvmbm
	 HCFV4g6OoirpJ1gO2iOgd8bOWge1Nz8bTIjfCITs/MFnKk+9++FBhz08pW8WWQU6GR9dX
	 EtpIuOlJYtouFZbB3cF5D8SMr9D7eqGNwAJfO+a5XMHKTMUN7G+I6ObWLsv/4RARKFP1H
	 GDNHdHQ5DYFLit5LB6/HcknyeNokCXXXghvnVcSzR9FwClxMtgN2j1UpZkgPimlmGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu1tn83pclke3ZxnQ1TqL4HgsPoXfgb3lXWVMDU3ESM=;
	b=xdDNTLJYaOmUTG9lbUiRy2hqbSO2JETm5uOYSSME/AFHnhJO7FYPCArWr3FcnhNL7C2m
	 NKtqGj5Io1R+PTNAwdVImMC+KvM2yx1e+hTPOCqZOzm1VhYObSmIQ8T19sCu4JIQqnYx5
	 AqdnG6o9lRAbo3FECdRAyZe+8Qw2RE6JUB4Va6q1HdbtPIlUFNl3B/POIG4rGPN7acVGK
	 ELoY8hHhgMo4uqF9sGgA4afUYZADUfItp90lJGJWsN1NOFnyV4iUWqJu7nDmKQgPbPIrC
	 SHLL3coXAEdYndQd8/2zRK6+q8mIZPNonLXHKz4ZBtRUlkmZRXTKDhaAH1wPWBVi8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLd9dgUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD8B606A31D;
	Wed, 16 Dec 2026 17:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLd9dgUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DAA1F00936;
	Wed, 16 Dec 2026 17:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442049;
	bh=Iu1tn83pclke3ZxnQ1TqL4HgsPoXfgb3lXWVMDU3ESM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLd9dgUcEtfyyiNuN5Jgbt/y3MVr4CG/TZCbcLf6/OhnPjVjHTMSecmn/CkAqVgub
	 Mg8acHKQCuLaZynuoazUu1I8pqTj1KO/jtiKj4UDYT1PFcpTPr97OxnVtOIDWCldXb
	 xCdq083yRVjy3vHpT/6Z6MMLZ5lnbUhqoiG5E2oI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 643/747] Input: pinephone-keyboard - request IRQ before registering input device
Date: Wed, 16 Dec 2026 15:51:53 +0100
Message-ID: <20261216145322.817383355@linuxfoundation.org>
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
 


