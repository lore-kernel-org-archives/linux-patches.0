Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442138;
	b=OHxPorGlDTv26/pE692Ae7dUmf6ATzdLa63MPt4U2apXRW9BbeZWfzr9R0wysprg6Vka
	 t886l78dlSKSPhAvqR4eNgVDIBn5Krf2KdFe2reMCW94BxzWZviZl2y/pgKlySJzaUMmG
	 m2GOhQahllW+dc19DdtEeMn8jaydYiIas4863tdkNN/J1ctyCU2twC8riC82bhQyRS+Ye
	 maItoEDnxl7FPZl6RoyX00zljoWWK3aHSNnNYxGrSDR/My1DspFRDToKVrKld149hhA8a
	 AHuGSbBOwmvDKSe9POgOexqj97KXeO0lCr6PHzcmzwAmTEncb3wq0eV8psaXaxBy4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KxvL+OiqHPhYK13yYMBWDjED9YII6Vd73aaqproURQo=;
	b=WCfuTnhXDl7iXT9TaKLemBZWq78aIUazevLGpcdDVZjmnpWW58riRCshntnUYzx8CtMs
	 jE827V8vqeWZ9OCBE1+ij8ZxcLMgSMu8MP6U4lB9dUDr49hT1fckaK/01I47N4g8rNbO5
	 cQs0mOX19qfkm8EaSWv1cAMtH8P7NASG8EDOQGoJzhuMZFd7f/TN2oKTq7jWQ4Z82hQYz
	 f+aSbdcxHrmD+oR7uNy0GfeG0J11z+K+CjdAfgGaonydhSIqDW1X4/MZd5ZuQdWb+i1mF
	 0uUR4e+mXFHq0JSc3sDrxWt8ygnIkSwymW0tgV5zPNuLhFiTf36IrQLm9sMS7fH4OAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b7SAt1ZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B022606A31D;
	Wed, 16 Dec 2026 17:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b7SAt1ZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF971F01562;
	Wed, 16 Dec 2026 17:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442138;
	bh=KxvL+OiqHPhYK13yYMBWDjED9YII6Vd73aaqproURQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b7SAt1ZQEVQAAYhz8cJemPA9jLYZrwS8SUJ/DJ1odCtTaflL+fP/jleLOjxtaxyFd
	 VlhUL/uRqEZ0VA2xUEA2YB4t3/+4PTrzQ2cDYZXtZMBnvFNRNGHio+Itlobs+zVPEl
	 8A5MD2Q4oU7PThdItxIno2vbQNUE1TCTNkpFQw8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 635/747] Input: axp20x-pek - skip IRQ handling during sleep without input device
Date: Wed, 16 Dec 2026 15:51:45 +0100
Message-ID: <20261216145322.629785739@linuxfoundation.org>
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

commit 47d4cbbeb51254e809e0cfd358db2552f89d1d79 upstream.

On Cherry Trail systems where an ACPI GPIO button device already handles
the power button, axp20x_pek_should_register_input() returns false and
axp20x_pek_probe() skips axp20x_pek_probe_input_device().  This leaves
axp20x_pek->input NULL and both irq_dbr and irq_dbf zero-initialised.

axp20x_pek_suspend() and axp20x_pek_resume() nevertheless pass irq_dbf
and irq_dbr unconditionally to disable_irq(), enable_irq(), and their
wakeup counterparts, manipulating IRQ 0 (the legacy x86 system timer)
across suspend and resume.

Skip interrupt management in axp20x_pek_suspend() and
axp20x_pek_resume() when no input device was registered.

Fixes: 8a78050ee257 ("Input: axp20x-pek - revert "always register interrupt handlers" change")
Closes: https://sashiko.dev/#/bug/linux-5ae6851f-784e-481c-900b-2e1686578c89
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-8-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/axp20x-pek.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/input/misc/axp20x-pek.c
+++ b/drivers/input/misc/axp20x-pek.c
@@ -331,6 +331,9 @@ static int axp20x_pek_suspend(struct dev
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	/*
 	 * As nested threaded IRQs are not automatically disabled during
 	 * suspend, we must explicitly disable non-wakeup IRQs.
@@ -350,6 +353,9 @@ static int axp20x_pek_resume(struct devi
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	if (device_may_wakeup(dev)) {
 		disable_irq_wake(axp20x_pek->irq_dbf);
 		disable_irq_wake(axp20x_pek->irq_dbr);


