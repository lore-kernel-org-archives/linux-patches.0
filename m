Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436241;
	b=oGBfOL119HWJv4bnVq2Mu4d5pOR1xQnk5qqHK1ugRJBQKw929T6BRd1ZYaOCAKZeZdJD
	 N2ivmKmGgvPFHmvtN75JbtRZL11Rg2PoZAbDN2NcYtv4aTg19cM6wn28cBxc+m1Mz5F9y
	 4Z3KWprEN+GqtxvCgMZy2ncazFZtJ6ww4TTvh3UemaLgIeS2faicXBu8l5XfhU/LDvMda
	 HW53PLANEqiWyRYQ9O97fpNGOvv4Xjqi+8wPdiRco/674fYTz1peZY1Yd/2Qg/MFE6b1g
	 4UQWmxm2LCMhLKRUBKFbRSCtGvpFtRDI3Zaj1/xIniB55kII6eJQXqUgNJHRY70hahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRjNmqsJxutvp1ufUqjoY3zMWradfiSp+Wdcm5X63yA=;
	b=4J3o65UoYaN9cXfXtidDMdh4OeA0LeXTx6+hFMW2haUAQqSk74XGGPqhohIN+mZRGRKu
	 I59jXumoylf0SODbaaT3peciMg79+Iov7AJFLS/L0EWM/Lyd2xD1co8QLNSAqaBNqujgB
	 TPUn8LCn/1nnHkt0ssAL5G4iwIfKRhqT1a1GQ3DSyzM11/hlU0cJ/lFgSES0Cj1K5rZaC
	 BkAAvpzgUBY2yIUHEDJmFCwhjsemO31RijjHXlPDC/j3J90WVK0XB5Nq34XGhNrropXds
	 qU1aTnDrHIIZjZ/XdoH6GVlXxa1jQZTBVOtckcjtYjqBfm62Cna0EFbv5N3gFdpCH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2POEkRX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED43B606A69B;
	Wed, 16 Dec 2026 15:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2POEkRX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A55C1F0156D;
	Wed, 16 Dec 2026 15:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436240;
	bh=XRjNmqsJxutvp1ufUqjoY3zMWradfiSp+Wdcm5X63yA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2POEkRX+AwnInE9h4Fj/BclGjoTg/Jt+VYyrnSBMxPY25kqbZkY0ELKfN9NZG6dVb
	 Zwgi2W3YqUMhyXnrYs+m4vLgIGBcUMmRY9dAKflIOJBPJkwdPIs2oLOHRTQKN7K637
	 w0c2N78hHuJuICxjDuDe836ZyKjUEvEbELrwJ/xA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0947/1124] parisc: Dont enable interrupts in ipi_interrupt()
Date: Wed, 16 Dec 2026 15:51:28 +0100
Message-ID: <20261216145406.529104745@linuxfoundation.org>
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


