Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444664;
	b=inqQeNPgWowFo4wVLSAFCFC0S+V8qBzG849+5hQOC0Cju2aIzVogrE7J0vwtnbY++1GL
	 7kA+pMQN8t9v4TingFchOHUSrYFNIOUMZxMjON7gR7TkZ4PXb9V2tcKjJwBHNZceg6+Cl
	 Q9gD9mJpCg5KHru/wGFZG55fX/BxNw2+ZxRLsf3McKNC+taVqzkDl3e5H7wFeRTR2uQZh
	 snvV/Suo/mN24XCMI4vYYXaGWtP7mIE8AVJoLyhKcArzZSnBN7NlMq4bTckMb3gu/UR3Y
	 W4xUu4vZsgDpob8sjgWmadUgmYhGPHFXqZdnXkIjoe6TmLU89vhBrAlIQb9k/4CVeNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIcFSJ0LVcpFPQxcbp3disAD0nd+SZolZxHYj4PJA7E=;
	b=dXPjgAd/ZMWOVQJ7kjSD1B+3yKUJrVY6c/0vN35/3dXwC/ItxNYOj7zfmh1vOr9+sf83
	 oyjGKLfodVokn41LvanPR6sA/FRp+NPobnwpEP8QK+6zR9M1eaNBlyEzeuEDl9+e9Mfor
	 2oOLFUF5qpiPnWPPY3YgzfFzYzRnrarCgUOq/Ek2hr/dQgHG03aZYXnZetliR6nYHmDC/
	 m4lwISm0MWalYfUBSvy35JR0SeLB9vkABtMHQObfDoQZn8G8ldGLJqjM6YTIut1GtztGm
	 t43Yrm9/RDJwGYBE3GpG0fveRvS+QjwyB2hHuTlXgj6arg9drtAoUkMNjQMLQbNUNnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0XFgQZ3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E7E606A321;
	Wed, 16 Dec 2026 18:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0XFgQZ3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F861F00936;
	Wed, 16 Dec 2026 18:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444664;
	bh=ZIcFSJ0LVcpFPQxcbp3disAD0nd+SZolZxHYj4PJA7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0XFgQZ3UhT7AMasQH2pq0ZK7T5kO4U/Whmd63BPhUjwvROrE+Ec+17pNwim577Yct
	 vw2xenngfvNiP4gFxGcLzPe5hYCIwfanjRt266J5WyO6/3QeIFCCK1V3QyDR+KWReG
	 GHff4Cyt/62AeVoaohA0IO7sSvFK4AokPNZiCMKo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 188/540] ALSA: compress: Set metadata_set only after successful callback
Date: Wed, 16 Dec 2026 15:47:25 +0100
Message-ID: <20261216145251.329537510@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 8794e2454799701bfe658de5bf16936275d68468 ]

Set the metadata_set flag only when the driver's set_metadata()
callback completes successfully.

Previously, the flag was set even when the callback returned an
error. This incorrectly indicated that metadata had been applied
successfully, potentially causing later operations to skip metadata
setup.

Update the flag only when the callback returns zero so that its
state accurately reflects successful metadata submission.

Fixes: 9727b490e543 ("ALSA: compress: add support for gapless playback")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Link: https://patch.msgid.link/20261113092559.3283-1-sreekuttan2156239@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/compress_offload.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/core/compress_offload.c b/sound/core/compress_offload.c
index 08289fe8d5519..8e107f395c04f 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -688,8 +688,8 @@ snd_compr_set_metadata(struct snd_compr_stream *stream, unsigned long arg)
 		return -EFAULT;
 
 	retval = stream->ops->set_metadata(stream, &metadata);
-	stream->metadata_set = true;
-
+	if (!retval)
+		stream->metadata_set = true;
 	return retval;
 }
 
-- 
2.53.0



