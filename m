Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444003;
	b=yb3PPqi5P6K+Ottz1Z0Zya0lLsvK1Oj9m5cQ8IJVudDYHkn0s+gBauYbdNdyI93vZJD+
	 +9fp4BhMDrp4iIKn9iQDXnWDPubi/YV249aLO6rhw/VViKpxAraSKixTgbHYa6lgyRZ57
	 FI2VCs/Ah/ZjUa4jdPL9P9vhKyOn8wkZLtvsbMsKoxtzAVFeeG1wUux+beEJTmXIXCIgk
	 DT3aVHEjsCxnyOilhkhh8xLU9mnCPUukifWC0lI01RMOs3xXtNWZvJbI3mt143tdwB+sv
	 X9Qb6SsWGjujZZnQhDaZKG1bN+y3hRtRL4Xzx1eeyLvicqbnpXtP+LY2uaXzfDD/fVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2bx7BamxuSA5E0oDMAlhW/F7NE8loUWKstK+yGyj/L0=;
	b=fUVc/weeQggGhJGDynJ0D5uhia+UF2J2pF0Rv7jQReCWGWUT4Gp5C8xw4eyE/uIZzAVS
	 YxQ691pCMwtIwYAkZwaqFRIAkpk1TwREauy5/o7uY1jmi6Py4ZwbkzBzub0ByBYfr889x
	 rDTNzsk3L7kC1Y6RNQ+gE3Qn7/yYiSMcwZGWJArbGHvZdn+XxYH4Srzx2D9k6oWPBIhiT
	 EW9dX+CbS+O6l1VQSOtiYUcXWLgw7DF9xi1rQvRX2+3IOJ9Slk+PLTSujAxInvOQ8vbZ0
	 XJDBd+o068a5Op8odG6nOJEsn3WUGYEBiMKiU27qxncERKL/P+eQcWFBQnl4nCC3+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrvcJMuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70AF606A685;
	Wed, 16 Dec 2026 18:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrvcJMuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D13A1F00936;
	Wed, 16 Dec 2026 18:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444003;
	bh=2bx7BamxuSA5E0oDMAlhW/F7NE8loUWKstK+yGyj/L0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wrvcJMuTIM96cbVjjA9/Ft0fDYlO3WDkGjqNhYbyl+VqPRw5Mec51jZ+YPJIfj2Rx
	 CiMoKiYkxFzY697SV7B6cvEstRXpeCY8cyjS5kHc9JBtXTZ7R6OK//nz5c4dNwNSlh
	 AZWEvkJHCoQ5vnQgyHMYocGkmUsE4AH2eo4HcZ2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 587/631] parisc: Dont enable interrupts in ipi_interrupt()
Date: Wed, 16 Dec 2026 15:52:43 +0100
Message-ID: <20261216145309.835468890@linuxfoundation.org>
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


