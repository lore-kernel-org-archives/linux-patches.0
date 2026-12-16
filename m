Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436012;
	b=CZb642jQn4Lghuy2CcBiSigbY8hyXNNg3vSfsDSfQijfo1TPX9/6gtcb59LHSAMJIRwA
	 7bcZMmdAZxjigdLUYCt3SnA/H46/m+ga4H4ZLjyn9wyPCE5FlChlzOMo3RtPqxi9jwotu
	 4HDZ+39hW5K4y8VPdwgPl/USVmvKSL/NqiRkX+XPRCDzF5z21GsjyOkd7BL7HZNde9E4y
	 jEkFu16O7IcFlXo3IgufQ2ddlj26g6emX+zVbuCr5KJsj7ttW6ZjGiBYo+g+GfPKTbNZS
	 f/qTQu2svV4hn4kuEV/qYGIrsQT+hXU3a5906/MHwjwArtABVVbBD9wu5FW1HY3SfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nlvXoQ8gY/7/TJ0wY19DAkOcIZruSveCLKwsPujpQGo=;
	b=LZFmev4sVG8krRbLoSgvECL7XbaZuIgq8bsCEx9cvmdglZWAk3bvqvc91UoCOWgIG1V9
	 IoB87l4iCbWU3KHFoRf+mPDtIa4oF5JPQ/fEa78KdYaWWdSzJnbRJEzpW7vNJnIY6fAMr
	 NerTCqA5MZbn7BJ17e8XNKVY2U+CqpG6ZcyM0m7UBiVcM5BoVCW+lRfIGdItBbhmEko1D
	 fpBshDKI6pC+68vJlfqRmSwJbSX+u7A0kv27zwv5r/0vSnqL6T+PKSApHG42giGu4SBke
	 hfb8FVvZLat2mu9yKUuCl5B56wnBphLrHjisXAqTJ366xw/DTdslet5wtycxFoKmfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnKn41De;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A62E606A31D;
	Wed, 16 Dec 2026 15:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnKn41De
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4FC21F01562;
	Wed, 16 Dec 2026 15:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436012;
	bh=nlvXoQ8gY/7/TJ0wY19DAkOcIZruSveCLKwsPujpQGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dnKn41DeYFWFPKmGdAklbDvDH2H1iV4lEzHkidy4AdtpRy1Se8uAJUxEgFF8kOrP0
	 58QK+torNtcFQHravlQi0tzvIkCZXur+Si341iGEtfEG6JoNbw/GvmlaXOd9pl04Ni
	 T7tCsmEzZfSqNowFF18i8YYQbzZNjtsnf6P2DdgY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0866/1124] Input: axp20x-pek - skip IRQ handling during sleep without input device
Date: Wed, 16 Dec 2026 15:50:07 +0100
Message-ID: <20261216145404.530025620@linuxfoundation.org>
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


