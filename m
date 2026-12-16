Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435471;
	b=hT78k3RrUWJ7JtUR4UtaWxmGJOqBElkC6vkPtREo5SYyIEyPX5crOR3dm5zGxzZZglOZ
	 U/qORtMfE4ZJVxorm5mFiCbvmhX5fOsB57nRrUIVoFGfJfU8Q4s7Fle6yKEEVblypBu6X
	 NlQ2TUh3Ry9UxArZqItJHzkSLgyIX3TbmZOehltd0SIBiAH7wxN8tN4oMQ1OQPcWTvaDj
	 n/Xyo+dSy4v4rDcIqnC3UZhnpxGheTVp0qjFraZooex4ZMDLYPsX9UY6h73ES1CdAFqON
	 jJlw8GLw2EPrXd+WNmd9R12vkxHo7SvRrA4id8sTaG/7g9Y+2R6MJXiCko3IUx9dp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejy4E4V44qmfOBkPo0RzRYgDejxmZHIAajxoPeskTTk=;
	b=u1zhnFCkbejKnmely54tPMBF/yLoY4q9MIu/BJ9bYVR0XhpTtKOTwhLA4hjwf3yJuxr/
	 s5NWj43ggyCDzN/KH0NpQy2mYhUjBGG0ev3/92h0BoWJk3NcBm9wyzZ3ngwZN429VgZ6I
	 +W4FmH3cHQOLWTYgQF1PewJTAqLrdoPSYLCudXLejHT6FbebXHGEfjW18Rsu92L+pasTD
	 KMM/T4bCCrsXrtZ/tmaKyUj9r1bBlye1F+IG1WUNEiyRYLEGt8n6XB3WqUkbGbyZy+qET
	 KpxUAYCgS4mQ8VWSc1Z3HbjlKy0aVKxZuOcOP2UKv6OFhtARRf9s19F6Y/pYaLmo4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TpqpAjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9516B606A320;
	Wed, 16 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TpqpAjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F931F01565;
	Wed, 16 Dec 2026 15:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435471;
	bh=ejy4E4V44qmfOBkPo0RzRYgDejxmZHIAajxoPeskTTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1TpqpAjYMtbhfYPvqecVEYorfBMrVL7ZT6rFsLUFb0jwWey3w2bmoCVxVw4l4P9jP
	 3A92l1DkcoZi+GvKMQSZFOiCP3Alaa3LL7vn1zDNFrUR0PHxW89pwAF3T1FRtTkU93
	 d3O0MJdLWBK/C0793FzQELSVnoNpburIUQQiWvOA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 7.3 0713/1124] usb: musb: cancel the delayed works after quiescing the interrupt
Date: Wed, 16 Dec 2026 15:47:34 +0100
Message-ID: <20261216145400.636037857@linuxfoundation.org>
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
@@ -2630,9 +2630,6 @@ static void musb_remove(struct platform_
 	 */
 	musb_exit_debugfs(musb);
 
-	cancel_delayed_work_sync(&musb->irq_work);
-	cancel_delayed_work_sync(&musb->finish_resume_work);
-	cancel_delayed_work_sync(&musb->deassert_reset_work);
 	pm_runtime_get_sync(musb->controller);
 	musb_host_cleanup(musb);
 	musb_gadget_cleanup(musb);
@@ -2642,6 +2639,18 @@ static void musb_remove(struct platform_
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


