Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443867;
	b=vh63Vic9iE1pnOXeD+NpnkvkXbOFlJA8RWFsKWh8ao/u4EMOkjQVJM/z4qbySTkwjLt+
	 56AOCPn6RjhXOHgSKjziF0OsgOPWDBMWCFohD99MJJZC2djJOkE46jNlHIlXxvCvBGfUT
	 C6UcIPAMKnJPTPcYtrKEVi9zADKsXDixMqOeuD2bKQIQQhqMzK65m9yyMjHjoYpH7IAh5
	 NpUd2A40ewBFrOyO3juORMWGrOunOtBJVOFnhSxhh028iuhVPczIh+0GlLQisOH4M9odZ
	 vi6bYFtEFVFImJWI9iYS6Pw/bob5Jf7BZ9JSIhDH8yMnVMlVu8JV7xUk0erx/48PxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kwo2Hqrvb7qpTD4/WYm3A6RGE5STRzPtXbsA7Tpo4YQ=;
	b=qX4t2H+ifzvKPwl6q0hGyZ/5KaHCPCSz2HiAEdFvsZ/Jo9HZhf9X86CQ06JGpd/4qTeo
	 HH7jgi9dALfWKJfiy9PQzWMzSNDq9uNOPZU9dt1GI98KBBJYJJWHuDW/CKCxopqnsEhXs
	 Vlod50d+x7UUmNr1pKgFh76b404+KhqJZucQUItvergPldKtY4irkaxK3g3Jyoauwc67D
	 XI3jOlw3JEmxBFYx3YRyAkSbdJA3C/aBFZB+Ff+AAxWZ/Mp/+d+HUiIBp/S2P/40nzROG
	 tq2VbpytZmy9/niOTQdXMLyS9Y9KZE05tFJVr8JPG2rmPfBllhorxjb4ANpCN2UVUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s83fozFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D175A606A338;
	Wed, 16 Dec 2026 17:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s83fozFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9481F01562;
	Wed, 16 Dec 2026 17:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443867;
	bh=Kwo2Hqrvb7qpTD4/WYm3A6RGE5STRzPtXbsA7Tpo4YQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s83fozFpgBIt6vnskMqWoFY1wrYSsRnRBX54seAS88Q7/KKq6TUQDRuOiTgcsfTbF
	 MqiVgItJ6KifCXc9hQGIyJEajwIgrAyzgwR5IzwISu1BX+n4yAIp3asksW67STYpaD
	 sbL+g+t//98DfTbVrQw6W+JT2cfonEjhvUhanScs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 540/631] Input: axp20x-pek - skip IRQ handling during sleep without input device
Date: Wed, 16 Dec 2026 15:51:56 +0100
Message-ID: <20261216145308.554422783@linuxfoundation.org>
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
@@ -340,6 +340,9 @@ static int axp20x_pek_suspend(struct dev
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	/*
 	 * As nested threaded IRQs are not automatically disabled during
 	 * suspend, we must explicitly disable non-wakeup IRQs.
@@ -359,6 +362,9 @@ static int axp20x_pek_resume(struct devi
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	if (device_may_wakeup(dev)) {
 		disable_irq_wake(axp20x_pek->irq_dbf);
 		disable_irq_wake(axp20x_pek->irq_dbr);


