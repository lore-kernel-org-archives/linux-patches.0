Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445481;
	b=5AEaVjuY5xGZpnnB3fgNhq0zZa7GyGlYEOkaZYXq4J4YQYPJxgG2M/XGngf7dpbsuryQ
	 Rafd31dv4gbY2voKZNEivKu0JSIW5qHW9JtmzEDlw7iWBvSjdqzjSAHu28mewUR8/1kfm
	 6fk6swCwvmYFPWdGoWR0pK1ATD+Kr01DEeeOiYFrpmuxQhM6E3RkJIaHb1j74+fDnNPg/
	 Kw1WunJg7oFnM84hoEvep+NluDX22iVllQqS4Jslmi3ADtNdt/C+s4W1K8OyhBXkJxDFu
	 OdbPh88TCrAvchmYVkV6nVIn41+0/bzhF8PvgKCMlxmuN/SD8McBP0eo0cTYGxzN2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbHXWO9e/wJlbmiROSZraEF/vUtTjgvH+vswLDptMJo=;
	b=JSP+Ap2dvFQjocNq68UzAY2kulvP/OEa3e+4wC6TJd/yb+rjM64L9FSx6lHE71+aagFU
	 mF5vV8g+czu0iF8bXK2+/ZX2br8+9Q3C69xD6zBkuKVtC9GkCDAhZJ9KCfFg21Ze9nkqL
	 xVLlm+T4/ZffULBsE+2uSs+8HjzfcRjwxfxPxKdXskEEzDs7UqE+vklODFR6VrVWW78pC
	 Kb7JMhQSviB3u6x0rFFTo08qM6aBNzX8Pb2ygGmE472H0MRc5DDEziQC6xqNgQGlIRFE3
	 nyFz/YTEoLp6yD2cWq2xwpMh1ZYXEJfmTDDFcbHjyq66jgUOhWKIzYcUH4w3JB39NLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9iduETt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839A7606A320;
	Wed, 16 Dec 2026 18:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9iduETt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81801F01562;
	Wed, 16 Dec 2026 18:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445481;
	bh=SbHXWO9e/wJlbmiROSZraEF/vUtTjgvH+vswLDptMJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n9iduETt1BkGxRfhImF59uZnI67+ji6yN+u6ryEXjlTsi/Ht07XmiFd/5QSgcgQhf
	 ax3P4K0/Xqgb5cGgkiq//ECwZAJua9tDhfgkdxq5EYyrGY8eQqewwID9z6E2VPuTfd
	 F3lfYut+6m4c/4TYo/YQ+b6VfzHB6bK3iltpDzWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 476/540] Input: axp20x-pek - skip IRQ handling during sleep without input device
Date: Wed, 16 Dec 2026 15:52:13 +0100
Message-ID: <20261216145259.401152541@linuxfoundation.org>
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
@@ -340,6 +340,9 @@ static int __maybe_unused axp20x_pek_sus
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	/*
 	 * As nested threaded IRQs are not automatically disabled during
 	 * suspend, we must explicitly disable non-wakeup IRQs.
@@ -359,6 +362,9 @@ static int __maybe_unused axp20x_pek_res
 {
 	struct axp20x_pek *axp20x_pek = dev_get_drvdata(dev);
 
+	if (!axp20x_pek->input)
+		return 0;
+
 	if (device_may_wakeup(dev)) {
 		disable_irq_wake(axp20x_pek->irq_dbf);
 		disable_irq_wake(axp20x_pek->irq_dbr);


