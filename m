Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915038;
	b=Rr+YsocZc+5ZQnsc9PczquxrGvnLr9GiiWPLMWGHZdcy6CibU6nX6CPBw/nD33WULCBz
	 i41ZAnai4pVe5cz+3F6xEn2izlboLm6GWrkKJPcadVh9Z4Sjz81hbDGkhNLFASGARPUMS
	 55vVlz55KxaiuB2H3InCp1f5u7u5DPNuzyIChkrUf48rk0NjLv5DqWq6zM0RDC4WkBzLA
	 EhmR4EJMWeKXCuvtsrkzzDzu5bw/IeX2N8Tb0tiCjjaOw7D585iteGWapT7FJ1yIAPZD5
	 7w6j39Y8zOe532J4szndNzcIv8l8q8MpW9T48/mSZweB495EXK/FEYm9reFvSN1KnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G3K+Igo6lOGKnNNm1u/ZbwbswgOjklRfCozlvpsBhME=;
	b=dMeanRInfcEb32SZ1Thf30ZS+mjttOwpL1Wp62cYLnzBrGZIM1a6iNUtX/ShtziYOYyT
	 oz6BMyhumZ/5bEMrEaXGh/NEhrmYW29mj8sLFxFR1r1pGsIAEXkaUsba2SauZKgmIngMI
	 Nn6lReUIIYaE1Qg+qKOSZceX6gNLqKUU2gDmUZxbUULrUBllnktIPgEqF+ccBrX+Fib2k
	 fwuWfq1Dgq80YC3/foXWzCddJnL02lc7UrUyMinVRtl+aAK2ui79dP9/ZdFyItxgUra86
	 rUkvz9/FaOgWvgc11Ew1+lQW4jZFn4oy7rgq4vkwrf30F2oe7WVJI3EbqR08lhaExfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SbTsyre0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114C5606A31A;
	Thu, 10 Dec 2026 15:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SbTsyre0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682931F0092B;
	Thu, 10 Dec 2026 15:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915037;
	bh=G3K+Igo6lOGKnNNm1u/ZbwbswgOjklRfCozlvpsBhME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SbTsyre0/X9NyusfLGLi0dTMqQP/tA9lLsu59pGe3TcYiU5U9h9Xz7kxYuun5oMX1
	 24ZY3uWA+aLXJrY+U0TruYi/m01ANkBOMXFOrgtGz6NCY+6G2qWLIMrxKxplDo8qon
	 qqu2H6sJMxMGWjxYxOlOttAMjhcX9pIERuX3Zt7c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miloslav Brada <email@miloslavbrada.cz>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 482/592] ALSA: usb-audio: Dont queue playback URBs after stop
Date: Thu, 10 Dec 2026 14:39:13 +0100
Message-ID: <20261210134044.484347972@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Replaced the early return under the scoped lock with an ep_state_running(ep) check around list_add_tail() so both paths reach the explicit unlock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/endpoint.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index a7ec1e31da383..8d3e1cf87b1f5 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -451,7 +451,9 @@ static void push_back_to_ready_list(struct snd_usb_endpoint *ep,
 	unsigned long flags;
 
 	spin_lock_irqsave(&ep->lock, flags);
-	list_add_tail(&ctx->ready_list, &ep->ready_playback_urbs);
+	/* don't re-queue after stop_urbs() flushed the list */
+	if (ep_state_running(ep))
+		list_add_tail(&ctx->ready_list, &ep->ready_playback_urbs);
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
 
-- 
2.53.0



