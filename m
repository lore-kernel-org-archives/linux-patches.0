Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443010;
	b=Yp5NPBZ246N/3JLVTr5eOvELfa+y2ZhIVmfD+gE6DWFj1We8QKIa2Twlp0AsBiWKcr0J
	 nqO9Js5mXJfho97e5fOY9D/7dJukyRnFR92UFwiUKKC6zD5zaAu5apIZYeUF3s7KJ+skH
	 056W7l80LL21GcDkvD/Oj54tt5Ip4Qa/lmZzyIgNTXYUAQOKBmToC1RBD5TXh6NQeIe4j
	 zrbKQJJ5gh91wD/26lc1bro5oaZ89bhsEpZd7XYPowIwBVckfIJH5dz8yAiMLzTAZ3Nos
	 Nrx0OQaU7GNkusioFzSzz7tToP2VgXdUxZDV5HViSd4QZQ3/xU7z+VCtT7kAOKSCQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO4i9zXRgpZkSQRVu90lg2AHoNr2+GulEF1TPO6Mi04=;
	b=LMSkEmAVgH2crhYJay0HaOdIOm9v0abS6jyZChtlHXAygYFdcX8AWn32Cm40+AnLZsW+
	 +tB+3E2a+ZonrfuqlNa/gzt5QPdugzxCU32H7ExBIeCliWl7rQuf+yYycjZx5DK0fEfgL
	 QyPXYmDuzqKT3CyQb+2URL4/UQIwldp2I4re6k4psyN8wJwb2WdaQtdWAKEaubObmPRVl
	 N17/uIvjIbwkYe75tEjZAUJz4a24rKOfCQKAI8USMLFvx6W0kkV676Ur0HQt+Smbce0X9
	 jmI0VicYXO1dOSvU5sZBGKrRFCGW7YxwbxF+FwehTUlsDX8YED7+asGHveU55UD9suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N+KeCxB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDC6606A320;
	Wed, 16 Dec 2026 17:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N+KeCxB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD9C1F00936;
	Wed, 16 Dec 2026 17:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443010;
	bh=sO4i9zXRgpZkSQRVu90lg2AHoNr2+GulEF1TPO6Mi04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N+KeCxB7x8b6jml4Imb/yyxf5wFsRrJgwI50fng8jc3nvddnXEK0NNWgNprioTyaX
	 yd5pBaqgVvbuwS50nw6S86Iwol94IXbEH/CpRUN+F25eCJ5w55r6huD1+Ii59Ymnpy
	 vuSqjVnWwRPPjgsfbqovy3p41jDmInOh6ztv3HEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 202/631] ALSA: compress: Set metadata_set only after successful callback
Date: Wed, 16 Dec 2026 15:46:18 +0100
Message-ID: <20261216145259.504647165@linuxfoundation.org>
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
index 79a10e258c51b..6791931b95897 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -691,8 +691,8 @@ snd_compr_set_metadata(struct snd_compr_stream *stream, unsigned long arg)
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



