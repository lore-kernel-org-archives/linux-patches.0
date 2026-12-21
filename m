Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868886;
	b=FP/cGlfk+z3xKwCVSvtWTeVDVZCsSeq2N8V0qLghl+FGugC62ErIb7Et720srMlGRDU3
	 l+7YyPvlm13PmJDXj229Y1psF/OyQo//1k8pBZyg9VlJfZBb2RRIsAG9uwC5FhqEdbSW3
	 FZw6GftjaHWxF9fv277pEp1UXdRvrvlcelWHEimosnLD9DONFSSwiNwwFicFLU8e2Xra2
	 9YhZRwkJUO6mj6OKztt1Y5j92O1LGawgc2hzsnHFi7Esp4AUrnBJKZ2ezNSPJ2a7MOE4Q
	 dCW1bzVGW4c6k4E5/DrZb6kRfQSx7bOukWGbkJOJBJMjNbVEm5AJyZWsL/LQdIxd0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SlB4NX5eVW3nTB/7H/Z46NqwNGAXD5IR06+Tgfpnlr4=;
	b=j4o3PaUk6EzQ595jffn3ZlcuxCrwvbFQ+6WoGtMlg9QIfYDo27lsNWfhTLkiZwEj2UsV
	 PLIkDJirzSIfyBTUsYKSTz59G8AorLYzHkgtixjxBdtrKmx505M6JQESKkH+7RFahci+h
	 C6fCInNr5Om0axYRHMiAISeZwoWNQaW5mdgIRjeGyn0L/pNbcPzIEiIZd3F4nPl9Fc2cE
	 iAFmQqeB7Pv0X7RuOUKt/kYoQ/JIkmxf2Eh+ujIE3FUIZWY4dhEHWp0buBqpEtFUMvm1L
	 GOfywkdn6s51CWxxy7mGUXYQJXl6wNUizD513Jz9tLUFVE8c81rdU6p8xrjgRCkTB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jEPpiN5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646ED606A31A;
	Mon, 21 Dec 2026 16:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jEPpiN5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F5B1F000D9;
	Mon, 21 Dec 2026 16:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868886;
	bh=SlB4NX5eVW3nTB/7H/Z46NqwNGAXD5IR06+Tgfpnlr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jEPpiN5t21p0DF7qShl715kXRdgTl4K2FvOUBEMd6dE41GT0FJks4re7RUC8i0BDd
	 jEtnB8R6KA0oQ+BhtiyPFdvZZgBNx7Qy73Fh54W5M0Jz2x+qFlPyDqEPYnzwGCUJg9
	 a9lLFZFX3CQGauQKIjdggTE0rHqb28Z8jiTT6q8g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kazuki Shimizu <kazubu@jtime.net>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 131/359] watchdog: realtek_otto: do not sleep in the restart handler
Date: Mon, 21 Dec 2026 16:50:31 +0100
Message-ID: <20261221155109.119862480@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Kazuki Shimizu <kazubu@jtime.net>

commit 88387e6152e90d4c8b06b67b2fa48cce66b8a252 upstream.

The restart handler runs after the other CPUs were stopped, with
preemption off. It calls disable_irq(), which may sleep.

Since commit fcc1d0dabdb6 ("genirq: Add interrupt redirection
infrastructure"), synchronize_irq() calls irq_work_sync(). On an
architecture with no interrupt for irq_work, such as MIPS, that
function always calls synchronize_rcu(). The grace period cannot end
when the RCU kthread last ran on a CPU that is now stopped. The task
that restarts the system then sleeps for good, the watchdog is never
set to reset the SoC, and the system stays up with one idle CPU:

  reboot: Restarting system
  rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
  rcu: rcu_sched kthread starved for 6002 jiffies!
  rcu: RCU GP kthread last ran on offline CPU 1.

Use disable_irq_nosync(). No other CPU can run the handler at this
point, so there is nothing to wait for.

Fixes: 7d7267ae639d ("watchdog: Add Realtek Otto watchdog timer")
Cc: stable@vger.kernel.org
Signed-off-by: Kazuki Shimizu <kazubu@jtime.net>
Link: https://patch.msgid.link/20261214153511.874938-1-kazubu@jtime.net
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/realtek_otto_wdt.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/watchdog/realtek_otto_wdt.c
+++ b/drivers/watchdog/realtek_otto_wdt.c
@@ -166,7 +166,7 @@ static int otto_wdt_restart(struct watch
 	u32 reset_mode;
 	u32 v;
 
-	disable_irq(ctrl->irq_phase1);
+	disable_irq_nosync(ctrl->irq_phase1);
 
 	switch (reboot_mode) {
 	case REBOOT_SOFT:


