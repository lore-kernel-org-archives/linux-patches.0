Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445278;
	b=Qnuyk/2K+uyqtQu9lRKauq3guVPS4tNa9hxTllXoBn8EJZP2V14x4A29MEiE4SgJjTY1
	 KT1nkm6DGgT6cGRm7s948rBzjnjHymypCSVnCdQkN8lFAdS8wiYgVZNzMNlx7VQrfVHrk
	 ocKwIhdpi3Lga/AYrpYaqMaPhGDRLseMjAd7O6aWdMXZikh8LI9God75htlI6EIfVeShI
	 y4m8PUUZDSSXhVyy+yZyllpm1hTW2BgSY0sbxpCnGXoyhSNioEhP0Hpc3KIkMwt32jvtK
	 KQ/dA2wqzDvOIUjsRM58Wa0/6fFrv00nBVj+KsLkuPQ/Wg6ITdZgM0bMt/6805L+5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+UYN2WfhI2DEmuuS4k3bEBLOIgBMVxOC+yrlsiscOkU=;
	b=MXWBQOHQrRGQ9Jrf/oQDNiYqJwb3o3M5BTE9oqKeHFylg+VupsvBvpIeFPIBQ1QTuZAt
	 uQYKxfukfLIN3ay6u/8+n89E+rAkqa6BtT4KGoB5g2WHqCVTxwNOOKIwcVcAdfdrE0UdA
	 oi5EOXcGMAqiW/Qp5i+UCUlMpWKrW4b8pFbMlv45LJkjZu6Xb050hlMUFHhoEjUgKIpKX
	 gVoN6HUrNlNTYursdkQHlJGRAyaTQLID6YV9xyrMtraKHmEFcaJckB+x4ipBZkRaMtXyD
	 AFtJEV4avjNIA68CNXs8KsnilJNXqAKIgxWVMp/uBG+STtvh2S03GDKeSu8UwDWARUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="e//QCI6t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D06C606A326;
	Wed, 16 Dec 2026 18:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e//QCI6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788161F00936;
	Wed, 16 Dec 2026 18:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445278;
	bh=+UYN2WfhI2DEmuuS4k3bEBLOIgBMVxOC+yrlsiscOkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e//QCI6trWuCqA0LFhmr2i3z4RPRw0PpAN895UJjyzyKiygoA3icAcCBgqgt3WLIS
	 hsXcmqAhepOk3PXmqq27CSGNqW20QwDpvJQoDZIA+RL0OMPKYVg3Tb3gOkKjUj8HkK
	 hjAv6FmqJbCYwX6OQYYFRDr7u8sLxKMB9SDQa4z0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.1 402/540] usb: musb: cancel the delayed works after quiescing the interrupt
Date: Wed, 16 Dec 2026 15:50:59 +0100
Message-ID: <20261216145257.413150510@linuxfoundation.org>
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
@@ -2639,9 +2639,6 @@ static int musb_remove(struct platform_d
 	 */
 	musb_exit_debugfs(musb);
 
-	cancel_delayed_work_sync(&musb->irq_work);
-	cancel_delayed_work_sync(&musb->finish_resume_work);
-	cancel_delayed_work_sync(&musb->deassert_reset_work);
 	pm_runtime_get_sync(musb->controller);
 	musb_host_cleanup(musb);
 	musb_gadget_cleanup(musb);
@@ -2651,6 +2648,18 @@ static int musb_remove(struct platform_d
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


