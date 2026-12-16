Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439275;
	b=qt7+MxC8+4/FMo9gq7Dqi2Fh8OhKEGXsAjj+smlBj4chDbC4+DjxN1ybNcMUj5pAEfGj
	 0rcmUu4ZIKW2ZzDrT1CD7xhf7qRLdBnyEK7Gi6+uDEUop+MeuzqqovDeI/y/TaZ60o7+P
	 WdLKgtd0nmtYRQNFBQPfdYog8x2VviL3zROxSl2YI+13ignuZa7QnS+9Pi6IgRd+Aeo7C
	 E0p/pHkwq7mwtA+KQK4uzUSfGnBSEx1HJOC5Xwi9eMdYIYACN4sS2pQvTrV6uBCBwccXr
	 k+tK4f+1hNHRHLK9as7aeq05AMFRqF4/Sje9XP90fLoCCLh8B/QNZlCUxHtsZxuKBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpLjyMTE+Zt/lpfWNHK9kNbSapsHHm9tHVj+MB8RrE4=;
	b=btwIy9M2HOXLapuEhE7EYG/NSPDZyg6QHEtsUOTg3APxcctEbzpZfFXVT/RFr0BmOMpt
	 tpAny01uoziHwx9n4Tanb0fkYBt8RW/FfLARSaCoa1Es2VBjqMeWSKDplOzGyOYbN3sIq
	 AJCQUehE+yvL2Q2tmqw2Xh9onySnYyMLDQnD6rVJ714haqk6y9gL5hvbEiuYysuoWo/Db
	 hCwbGK/80L2bgpn1xE5C/sShyHralfR4H2LAM+dyzv1siDuZPRIJ1UTM5NbV25HZb6QFr
	 agecMNHKCg6dZlMYE4AtI+uDt/dUV7UemWEKlmmHnzpzpFXK4OW2RvRwkvPh/RS5RKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sQE+4tEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB27606A31D;
	Wed, 16 Dec 2026 16:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sQE+4tEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8301F00936;
	Wed, 16 Dec 2026 16:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439275;
	bh=UpLjyMTE+Zt/lpfWNHK9kNbSapsHHm9tHVj+MB8RrE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sQE+4tEffauLGRLo+95ehvsstrgxRkcw0u9bCdN9cVLlHiEokiU3HPs/GxtC+1Wil
	 uYhlvAvihC+88ng5GK7unEpYWYz8yYfu+WP8ADls1XMkSnpSU/Fzoyny1a9/CziS2x
	 ExKbjdVgTLABIKyfhORUZOaHIo+JNWD4WSFF8Iec=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.18 600/986] usb: musb: cancel the delayed works after quiescing the interrupt
Date: Wed, 16 Dec 2026 15:47:39 +0100
Message-ID: <20261216145343.286751784@linuxfoundation.org>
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
@@ -2634,9 +2634,6 @@ static void musb_remove(struct platform_
 	 */
 	musb_exit_debugfs(musb);
 
-	cancel_delayed_work_sync(&musb->irq_work);
-	cancel_delayed_work_sync(&musb->finish_resume_work);
-	cancel_delayed_work_sync(&musb->deassert_reset_work);
 	pm_runtime_get_sync(musb->controller);
 	musb_host_cleanup(musb);
 	musb_gadget_cleanup(musb);
@@ -2646,6 +2643,18 @@ static void musb_remove(struct platform_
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


