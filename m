Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917839;
	b=q2ua0i0UyHN/diPt5PscujkdSYMWR6UFSQ5YCk40pGab8ntqTDHF88FiYP7GYvQUilKr
	 j2JPz635fEp3yUbb9K6aqcRxPvUeFJllRFLsyLK4+9ynzXpvBg3gH8SneUBC6zwM+zM2V
	 Z/i7A+uqHyMHBz3KFvHtRGi9GkxoIR+WbMIDE/bPUCt+tYaUvCOBysSjK5JY7AG3YJWWN
	 pc+6eIbdpEvu7zLI4I/Srq7PC3rUa1b04C3Z7kHP/JKPtd5tuyFo0HjVeH/jdZbSrtdNL
	 uy8yRfzLBf4n/9l43kGSa699vKENsmCeKr7RyTPsEqcQjCe0ZRnvB/PikEk1jytPnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QOkrV8OaZOBBtuxgMnIjoX9nqt+REU5jHvDF9YIfdIo=;
	b=ZKX7bIpnZW0s7HP5ve2zq2qKm7RHl/N1x4WVYjFBY7/NXLG+ATO1gd+WRGJu1M3lwHea
	 V3ziVMp2/aZXCllPLfW4L2hlDWvjXiIqsrG9St6XcCe7R4NGWYGzH9+BJDRd/HF0Lih79
	 EA+A7TmFIKeYLCa7O5Qxn8utkV30fodaXIi/odXlSQNpAVhYDr1awPLUjoJfwjJ91Yo28
	 1Ns3H+vCIXEZQ6GWtgkZYXpCqCt3g8TTDBcdQrlKSBbKfKPXQoQEY0rk72qeOCNbEuyih
	 9IUVbz2Ee7nu+peoigc+Z5IoF7PSXr9ZArfSRjss4XBxArYHYubmKxzt5IWOX8JSdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lHWspb1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E8A606A31A;
	Thu, 10 Dec 2026 15:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lHWspb1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685961F0092B;
	Thu, 10 Dec 2026 15:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917838;
	bh=QOkrV8OaZOBBtuxgMnIjoX9nqt+REU5jHvDF9YIfdIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lHWspb1o3TSC6toLeZM9NLCZrVWVpIHb5vwkHTmdK5/wjnYI14jXxpny8MFk3LuPp
	 NsHHGsNF2R38rVt4zAOHfyGmI+wL4h3BueLUulMSF5nUrkbQw4qlLrsxRZ8Ht9dF8p
	 5YWkM34VX130CCRjW9yTK0oE4HUcroVe4qa1BfQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miloslav Brada <email@miloslavbrada.cz>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 372/443] ALSA: usb-audio: Dont queue playback URBs after stop
Date: Thu, 10 Dec 2026 14:39:35 +0100
Message-ID: <20261210134029.983024482@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced the scoped lock’s early return with a conditional list_add_tail() so both paths reach the existing explicit unlock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/endpoint.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 167eefc14d82d..9c5ae02e5f6ab 100644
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



