Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442188;
	b=cHGdmNmtuxC1stOWkDZ+Rqt3inx3leuDu0Uaw+p5yA86qDL0sfxXoFW0JcaedTBZUjWy
	 0eF1zvm4f2hUf4gwDwVDlg3wFaRn8m7zN6mLMrMlTw2jTt72KRUF6ii40kZFTjuaFIW7d
	 H8qSshr4KtFKvVQ7jZ69b6e6hbd4QZufwbBWkxXMtWlCz4pRpOR6ajg6x1PaWQQW/0+tW
	 WCjUZPOHQrHTCDGLoRYum/VZPjE0S2mXEAyD/2VxUHn6aaDW8HvthXf5bZkjxc+2iyGdR
	 MAvkLqClmQrPjLsGovXt8CHvZCs6yHmhtZrusRsBr62UzrLIOpAJRxTaJ5MJkZUZDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f2d4c79OFzm1aY9wlPinq8pxO1u4gSWS+eyoOeanlvg=;
	b=Wdz4X16fKF2nN+uvdEUdVM4n1SLbBB9VtvdRLgPaXH2L5BFbCNNUANywWNzrbNFlGJLZ
	 Eo25F2NgPkrrJdXyi3lz6XN+CfEHE3cUUxgx5buqMJ7wnN2owb9juizRIhUFXuAAMQSIi
	 jzzW7HSg0YI4pYpJUY1sMujhgDaFMxChOK+VAhHj0Gw1QytfRLDPBqPtceJEtVgB0hu9S
	 JXjIEcK+8MEPO7Jn3tDGBdcA4OR4WPC5PV4Fszs7ORYJVoiuGN5R0+acO+ONckisI5Dxl
	 OUQSPsqQdMxOPhbeBr07Mbcvz4TYNCIIqDSf5HD5bt1E2HdMYciEq4PS8r7IPRZsQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0nKaVU13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D972606A31D;
	Wed, 16 Dec 2026 17:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0nKaVU13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F571F01562;
	Wed, 16 Dec 2026 17:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442188;
	bh=f2d4c79OFzm1aY9wlPinq8pxO1u4gSWS+eyoOeanlvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0nKaVU13AE7BqONdrbNV2qCD3r6wt8my0JcpfjCfveDh6TKnH7d3RyG290VLAvMZT
	 4ovwY8ZuQQ2DEwFNODKYyQeeUwAnTNF9ZElWjsjnhZab473oCFFfb6Y8ev/BZi1LUd
	 DpBPMRUjwJBo2YNqb8FANMxTpdT6ATntJaUHABwo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 692/747] parisc: Dont enable interrupts in ipi_interrupt()
Date: Wed, 16 Dec 2026 15:52:42 +0100
Message-ID: <20261216145323.960221506@linuxfoundation.org>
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


