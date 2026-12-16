Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439841;
	b=JVzlPhKdNlBDbX+uOut1cqThQbsfrqaXJSiD1qKaQICI2Y9B9q77fZqsoBsqkqy5OILp
	 cgF85rFailCDoOhbqTcI6wQVgjz0Plwgcdl7FygvmrPrezqqpMMd+CwVr9F4KaL7I9mpe
	 TxJgjqo2OupEnNDTg+n98/0qNtotD2rWN+xgpRdN5tsgdT9YkilY9WiA8bE7W7WL9QJTF
	 r863LWkPJkh+QKKvJNqFA3Zrh0xT0/oqD8yzI4OY+5rD9FUNI6Hnh5TXiPdS0Ijw32Gs9
	 7aIiIFCcAXXf+h+66QmKYoXhtM+Ae4POUhN2H9Y1n5iWzD2eJwF1qxLdCAzh5lF+JrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JwA13b6iRXbOTtKPOQhYh5jXbw+vv4hrGnQQaHXUfo=;
	b=udsiQJWtU0aQxeVM2MWd0gAuKQBzn84/PgqNQZ5RAPr1tYDTt5My/wO5q95SPgI6HiDw
	 +yJu4JMsbOqcprM3qeqKQMys0Q5CN+ZfPgf57IGjLc2WReGw4hhSD1BAC3+VjB0zndkUv
	 LqCps/Ok1SrvPJ7TwjpFH8UvU9BCbZ+6Gkkauwdr5wlaQYaCZfGQq62UFZoljbdIidCd0
	 wiJZ4mDkpDAoTJ7UxgH0bAUSht4Xv0+11aXmxHQfs0d+ZCwcxFhUb4SE/ZDVP/RMlVxWg
	 Lm+y3z2BOBSi4gpmM6bxRBcOmd8Nt41YfNkvNY0OPLcsgKo6ywVtDLWHFEMu6Rmcc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l1YAtnMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B2E606A31D;
	Wed, 16 Dec 2026 16:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l1YAtnMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AC01F00936;
	Wed, 16 Dec 2026 16:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439841;
	bh=2JwA13b6iRXbOTtKPOQhYh5jXbw+vv4hrGnQQaHXUfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1YAtnMQ6e3VX1SVqGyC+8L06RSdF3bTDmS6KMwhva/JRFb31/dsw2ceRwwthPWWK
	 rNJGXaQoUcz8Re9yAivh6e9YDYZYrP7wPSMscli6lrRSR94uWrTYfsUcN54JHT0J+H
	 j6X6MYmkh7GYJiCQXuUoCrGI0mN/08d7Z/l4kGNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 802/986] parisc: Dont enable interrupts in ipi_interrupt()
Date: Wed, 16 Dec 2026 15:51:01 +0100
Message-ID: <20261216145348.140058056@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 644c62060ecd36f913771428d11f3d232d611864 upstream.

ipi_interrupt() briefly enables interrupts between IPI operations to
"let in any pending interrupts". That dates from commit 7085689ed135
("[PARISC] Allow nested interrupts"), before commit e58aa3d2d0cc
("genirq: Run irq handlers with interrupts disabled") made every
handler run with interrupts disabled.

Enabling interrupts in hardirq context lets other interrupts nest on
the IRQ stack, and lockdep rejects it:

  DEBUG_LOCKS_WARN_ON(lockdep_hardirq_context())
  WARNING: kernel/locking/lockdep.c:4448 at lockdep_hardirqs_on_prepare+0x378/0x490, CPU#0: systemd-sysctl/993
  ...
  Backtrace:
   trace_hardirqs_on+0x108/0x2dc
   ipi_interrupt+0x268/0x448
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   execute_on_irq_stack+0x88/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc

Handle all pending IPIs with interrupts disabled.

Fixes: 7085689ed135 ("[PARISC] Allow nested interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/smp.c |    6 ------
 1 file changed, 6 deletions(-)

--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -181,12 +181,6 @@ ipi_interrupt(int irq, void *dev_id)
 					this_cpu, which);
 				return IRQ_NONE;
 			} /* Switch */
-
-			/* before doing more, let in any pending interrupts */
-			if (ops) {
-				local_irq_enable();
-				local_irq_disable();
-			}
 		} /* while (ops) */
 	}
 	return IRQ_HANDLED;


