Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869698;
	b=qEAH5xBNnNdUaKiHbm+q0DNrE9HApGBXBbIyGSDw3lQvfIz5IgoRFBL5bST55Ebm+pOW
	 iAdWqnEdH1gy/Om/fEBxezgwiJkMRHpf0mMBqSRdmhDyEzJCMKTZMqVlNw2RFMJpo20oo
	 6neTr9v+x+iC5VQX6x2hmVvAdHrmB78XiT1LsPiz+VwPwDWntIlzIgdQJ+OPdwsCKOHAl
	 sVVsIQ2sLcBpFocNnak86azTq8xi2JSYZB9x4mgwptElszDdwpoP2CMa7+qbc5axXW28l
	 qKAgDXqxx66pGLutDJeh3Xim7B4I+CQ2tm9ZIsr9tDu7V24YoVa6XsSd99hqeQFTKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qBWYOOVcUVPKqbtqbVLfUKZOsWsPtWXAUWaDC/FS58=;
	b=Rh875GaZlTQy83LdcqXu69KIHrC5IshIUZE2ujAwKfnSpxeG8bLCLjKoWRdlzhCEXwCD
	 BMJAawXf4D0Cs0pi4oOcibIEzg0dyPf74bSJaSgZsaZkS0PAXEzMdLtshuvoXCPeJWWPf
	 0i2BPjWGXR6uaULO5nHB7ZK4IuiYKbABZ4Z+4BTbuxHnaqdCYUGuvEG3I2L5OZ74Ehzio
	 bfZXJ7bAZKDERtRg8pBvIC3phfqYAz+b/YZ24cZ8OFldCrmS8B2+v38FHfULVPPuCndkJ
	 oP9i0CKJwL6HZQbyaNL5+gE2bSexxNdQ+hcS/sG/daMuY9KMvwv4XihN7u854OKkwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LevA2N5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3630606A31A;
	Mon, 21 Dec 2026 16:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LevA2N5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFE71F000D9;
	Mon, 21 Dec 2026 16:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869697;
	bh=3qBWYOOVcUVPKqbtqbVLfUKZOsWsPtWXAUWaDC/FS58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LevA2N5OnntcC3OZYx1SUkVoFo7h2jqWe/cmVYBf1Iq7npzBr7pGLGusJroi0Q7Fe
	 +/fyMYqC1GCEFUw4ZVMfDc+nv5rmH8mBb/x9MGg88bxWLznbzzTsFmOtFs1v+RtUpu
	 1Mgk4wXrlxWakx0hiuQplViSlMBYPbVkI04a5jT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kazuki Shimizu <kazubu@jtime.net>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 141/336] watchdog: realtek_otto: do not sleep in the restart handler
Date: Mon, 21 Dec 2026 16:51:22 +0100
Message-ID: <20261221155106.616043857@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -183,7 +183,7 @@ static int otto_wdt_restart(struct watch
 	u32 reset_mode;
 	u32 v;
 
-	disable_irq(ctrl->irq_phase1);
+	disable_irq_nosync(ctrl->irq_phase1);
 
 	switch (reboot_mode) {
 	case REBOOT_SOFT:


