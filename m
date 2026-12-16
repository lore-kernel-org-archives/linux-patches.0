Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443627;
	b=08ok/Qq7NE8pdj0YOO+3lJ+7dp5adVfWM60N7fCb81Hl02qZOgVJ6FeRp0ylA09ddJOU
	 vAjmn5OcqJWRXQDecr7ksvC2Wup2SbT7WX7lGQqrLrge0t7MGJlNblVqIsGasxRli8G0T
	 Ep5OzH14OX2VNTh6XsHg3gdT6bzLidQ76L2dG4baeq3fdqAzIGYunNVFik8HTC9Vv6U5X
	 gl4hwWbQ/UbxZ7+zV0CROx2b09e32gpyNs1j0alrN8HiCfWvXO1wLeFBERURF8AagZO8W
	 wRVi4EToyiP1T7+Coru3NF4X0aAeeCdY2a4m9VUZ5bN7+70qyYCEnJ8P3+4U/wmi50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/1TlAs9UgBlKzLcLRV6Xyp/phNbq5qxwqequvFsMAvk=;
	b=fYd0p3VlVYrmEpytZf6k2r76MfirgbcixmfL4b1G//XK/il2Ins+KTxV3ayK1mbIKGgY
	 UCOwQOQaHNQyJbvMItXEIrjKZKSj8hVsGwmYUJ/rcXP6ojX63/wECwxjKQPbjtm0BMKJp
	 rQeYyLomO11QFAsM75nfvu/ULmxXxwc2fZ1HIWVKbkIM9jtTThojHF++4eaakRQS7aNWD
	 h73ImQ/Uo1lU5mnZ5kDgH6hhAMFqqJa/7H+UF/MwIl2krfQ06yUuTfjsZO6qkY5MGSqqy
	 PiTBjuafqsVi9BINUTY79I+Ikq+MQbnmrioQu+a+dyeJX0OCBs6Mc6x5rMfi//L+S4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HsSxOEsL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BCC606A31D;
	Wed, 16 Dec 2026 17:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HsSxOEsL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2461F00936;
	Wed, 16 Dec 2026 17:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443627;
	bh=/1TlAs9UgBlKzLcLRV6Xyp/phNbq5qxwqequvFsMAvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HsSxOEsLxBVARy6R8K1bQ3rvf7n81QHE73bJlpFQPhGCviUpkybRCotYcWAidlW4P
	 FkTc1Yi+N53+smvGCMQAM3GaoM6/ukfwjG8bi9vHjkmBCnz7QPEpyJnYI0uEWxcVAZ
	 Z7CI96M/JZMPWz4L+UMEu5wXz70/nN+lCqyh74o0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.6 454/631] usb: musb: cancel the delayed works after quiescing the interrupt
Date: Wed, 16 Dec 2026 15:50:30 +0100
Message-ID: <20261216145306.120639327@linuxfoundation.org>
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

From: Chengyu Liu <lui2012qwq@gmail.com>

commit cea2b866edae835cc272cb7ac5b4cc5f99db3ae3 upstream.

musb_remove() cancels finish_resume_work and deassert_reset_work up
front, while the interrupt is still enabled and the root hub is still
registered, and cancels irq_work only later.  All three works can be
armed past their cancel:

- musb_handle_intr_resume() schedules finish_resume_work from
  interrupt context (RESUME in OTG_STATE_A_SUSPEND, via
  musb_stage0_irq());
- musb_hub_control() schedules finish_resume_work (ClearPortFeature
  SUSPEND -> musb_port_suspend()) and deassert_reset_work
  (SetPortFeature RESET -> musb_port_reset()) from process context,
  and the root hub is only torn down by musb_host_cleanup();
- musb_stage0_irq() schedules irq_work, which can also re-arm itself
  from the session recheck path (musb_pm_runtime_check_session()).

A work armed after its cancel runs musb_host_finish_resume(),
musb_deassert_reset() or musb_irq_work() after musb_free() has
released the struct.

Tear down the host and gadget sides first so no process-context
producer remains, mask the interrupts and synchronize the IRQ line so
no interrupt handler can be running, and only then cancel all three
works.  This also restores the pre-f730f205cc51 ordering, which had
the cancels behind the interrupt masking.

Found by static analysis.

Suggested-by: Neill Kapron <nkapron@google.com>
Fixes: f730f205cc51 ("usb: musb: Split PM runtime between wrapper IP and musb core")
Cc: stable@vger.kernel.org
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261113063409.47485-2-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/musb/musb_core.c |   15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

--- a/drivers/usb/musb/musb_core.c
+++ b/drivers/usb/musb/musb_core.c
@@ -2633,9 +2633,6 @@ static void musb_remove(struct platform_
 	 */
 	musb_exit_debugfs(musb);
 
-	cancel_delayed_work_sync(&musb->irq_work);
-	cancel_delayed_work_sync(&musb->finish_resume_work);
-	cancel_delayed_work_sync(&musb->deassert_reset_work);
 	pm_runtime_get_sync(musb->controller);
 	musb_host_cleanup(musb);
 	musb_gadget_cleanup(musb);
@@ -2645,6 +2642,18 @@ static void musb_remove(struct platform_
 	musb_disable_interrupts(musb);
 	musb_writeb(musb->mregs, MUSB_DEVCTL, 0);
 	spin_unlock_irqrestore(&musb->lock, flags);
+
+	/*
+	 * musb_stage0_irq() arms irq_work (and finish_resume_work on
+	 * remote wakeup) from interrupt context, so the works can only be
+	 * cancelled for good once interrupts are masked and any in-flight
+	 * handler has completed.
+	 */
+	synchronize_irq(musb->nIrq);
+	cancel_delayed_work_sync(&musb->irq_work);
+	cancel_delayed_work_sync(&musb->finish_resume_work);
+	cancel_delayed_work_sync(&musb->deassert_reset_work);
+
 	musb_platform_exit(musb);
 
 	pm_runtime_dont_use_autosuspend(musb->controller);


