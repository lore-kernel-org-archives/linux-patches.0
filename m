Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916538;
	b=yIzUxtaKYtmvef+0BYkUvlswxxv9uKv/aO3ZZKm4pB42nCkA8Q6sV1tuQ7ZP/Y8PLxr6
	 +X6DhCm96umq3hiFBX34G+QnO/QPm4LS2s2+Yage9fJI5p837VY9ErejWg39S4OSJYe3G
	 QsuRlWLN4WUoLHJjyYbQ9IHqpK/TfMMPIpHfKmZTmHR9nisKLpHF1h2NxC2yXGGI7godl
	 s8ajaXonKcpZIASSFd7cactbh47gcLhybo7XitqUxjhDmI6c1erT/nynPiEUDlIoIGILF
	 GsH0fj03/lsHiHF7ScsAnMVm7xrlKAsEZ56pNdnQxakXbj9QNQ24zPqLGJLgzazJZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67B9hhIYt8MzIjNcgtEcj2adbPZVz+bysnvzjyIaTgI=;
	b=JfekefZLOk9Rf6MmHV3SktlEb6Mlmf3q/hXI731FHv4lwZ2G620F4ItbViqrNs1K3s5o
	 viYd8Wwd2X/9ndS6wxT+g1+T/Z5a8oUv9yKm//1A34bsMAvWvIAz8bwa5FVtSCYXfz0If
	 zoDlX+zPW8xkFjRbc3RzChRSgKmN0AyEQqXT2AUv0ugmd6qEUvJTOpEQ3CVagWOGkxOjm
	 2l/WjgJuHfMhxoP3oL1xBXoTpL5zTJdasq78bZ/90vOY+j6HHziuwDk3wNCWXY0QfccIx
	 FApTbLVF0FE+X+ayihd6yTK6uRPYiQwf2H8uPkegYLhrygm5yjMBH5CuBvlafcc1goA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ubc1qG/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57556606A31A;
	Thu, 10 Dec 2026 15:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ubc1qG/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61A71F00936;
	Thu, 10 Dec 2026 15:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916538;
	bh=67B9hhIYt8MzIjNcgtEcj2adbPZVz+bysnvzjyIaTgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ubc1qG/boU6p4bPlCvEv8/9N9qSQ1d3s3PkflpcLPbZe07RVbTZDrnh3q8J7XZkRW
	 ayIyb5FLZOxWpvOlSKjiU5vp7juccnr8FKq5E9g5Avf6bYX4uO23xPiBmSjdG/IbWO
	 9OVY6jqqgH9hz7ckDHuZHTQzokyhNmHokHYyvYZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miloslav Brada <email@miloslavbrada.cz>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 411/502] ALSA: usb-audio: Dont queue playback URBs after stop
Date: Thu, 10 Dec 2026 14:39:19 +0100
Message-ID: <20261210134034.065131565@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Adapted the scoped-lock early return to the existing explicit lock pair by guarding list_add_tail() with ep_state_running(ep). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/endpoint.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 9736a7a72e77f..d94cec34e15cb 100644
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



