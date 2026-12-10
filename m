Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913380;
	b=D7g5FQcHmP9ggB8Ig0LqdkFBuvtQXPuKtQSlrTMLVKUazPFf95In4v3KdUjkqofVoPRE
	 P6/jRR8WvTOObMpTLLHbN+NjqZy+Wq3k5KiXJS1P8IlMde2rorGUAo4x+MZlDxk+Kexny
	 jxPd8Idc16VL9kZLrAgQ51dPCYa680qiCG0R4rc+y+lKm1AL6iqnAbwTuGLpSbqka1gNn
	 dge0nzM09Vs302BCeAXEenXOi173YYbwypLnK8V5ZgvnxIp9/9zLvltTiGBqICjRH7YVE
	 uObcky4tOy7VUIgBMTG9WfTVUWrOAUnoTqiwKBs9GK9RdzCaN4IKFxS6vFLD24Hk/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPpd5ZTs+YRnGcSTmHc9SF6NrGCilBVn0WSkM35EkBQ=;
	b=afdoDAROYPJlIgK0EBjFnVa1Pp+nqskiukYYV8uIoOw2vcFXqstW1uJNLSfy/uiDW2vm
	 ZcyFG+Y2eAPDP61v00eNjmcD5xCrJ8iaACe+OwicM9Z696Sm5HY/CsR2xDVrJfbCRRFVF
	 GAHoYdhEYvdk1MbPnf9VbWNtoCkVJdwmSKk8ZvWFu5/u1fPzqRy9qQPNGG/OJdOhACwar
	 td3fEcicZowhgBn6KMS/xndma30LChqPmC7jBkfuNMA2YWJlnjttYfvhgOJSITc0ikNK/
	 3N2B+IQOKDQ+O+Z5WauzSkK0XdBTMq/2nNmr75Np/fIR8ylcWLNuMX8nCkJdFhH4w8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2FUYjTsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C54606A31A;
	Thu, 10 Dec 2026 14:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2FUYjTsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75651F0092B;
	Thu, 10 Dec 2026 14:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913380;
	bh=pPpd5ZTs+YRnGcSTmHc9SF6NrGCilBVn0WSkM35EkBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2FUYjTsUZUMXafIEyMmZCC6Y3J3W543Pq+eDVFKs3U/pBY7KekBqai7Pzgd80DdP7
	 +g1qm313K/tOh0HJ7aiw+T9TgZ2vaYoFcjDZIkxf9VSjc3EfhgIRxJlXKN2LKDdFTH
	 hf7hppBozDoMt32DAnfxRoeltgFeM/xbvcD0mP0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miloslav Brada <email@miloslavbrada.cz>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 437/588] ALSA: usb-audio: Dont queue playback URBs after stop
Date: Thu, 10 Dec 2026 14:38:29 +0100
Message-ID: <20261210134043.043787569@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit 5a6fcabe156e91c6ef2435a74f2d16e6dd39f7c7 ]

Although we've tried to address the corrupted ready_list for the
playback URBs due to the concurrent start/stop of streams, there seems
still a slight race: namely, in snd_complete_urb(), the driver checks
the EP check via ep_state_running() and process
push_back_to_ready_list() only when the EP isn't stopped.  But since
the EP state change can still happen between the EP state check and
push_back_to_ready_list(), push_back_to_ready_list() may queue the
URBs unexpectedly even after the EP gets stopped.  This may result in
a list corruption when the stream is restarted.

The addition to the list itself is properly protected by a lock, so as
a stop-gap, just add the EP state check again before actually adding
to the list.

In a long-term, we should reorganize the code to cover the EP state
changes more consistently, but this should suffice for the particular
race, at least.

Reported-by: Miloslav Brada <email@miloslavbrada.cz>
Closes: https://lore.kernel.org/awZs88beIhMcOchv@genesis.transkript.cz
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261125141057.2094719-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/endpoint.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 642463669a27d..65832d74a6258 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -446,6 +446,9 @@ static void push_back_to_ready_list(struct snd_usb_endpoint *ep,
 				    struct snd_urb_ctx *ctx)
 {
 	guard(spinlock_irqsave)(&ep->lock);
+	/* don't re-queue after stop_urbs() flushed the list */
+	if (!ep_state_running(ep))
+		return;
 	/* ctx may still be linked: a stale completion racing a stop/restart. */
 	if (list_empty(&ctx->ready_list))
 		list_add_tail(&ctx->ready_list, &ep->ready_playback_urbs);
-- 
2.53.0



