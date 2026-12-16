Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444922;
	b=ZUIOKqfPiHq+BGM+MpcScJq/i1xfslDT8s/ONTCU2A7gKGBjTO1PtCa8Sx8HjdGkojX5
	 ojZT7iE06aOZCJBYfSOWIIpnHNcf2vzUj6KDox2Va7SIsbFj3WzWHGQPz0z1hPXhjY4VG
	 IGf+pflMmeChfbgJ1QfYDUytD94zmJdp0wgWuCxr7rLxCyYOVh5s/6QIIgXXULgLpDfg6
	 xuFFGvC6YZPumnqtiXqt7smECYNxYJWivGclUlXn2gAxPLbEmjuFiCIQrpoAtRgelqOwj
	 R+s740WV5AeTfO64VerxV6ELKkSpPblWKcJPaa45vU7EDQRk4MpdwYTcPCaw+wHsypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okYk6nnjW8jABzQrR1lrVOHncahgFwhXR7KqPg3haCI=;
	b=y9uIaaiDuOyDHkGRw3NYfhHX1tiZLNjTGzDSm+1cKjwPqpHPfLZGEN3QQkg3LMUcGnv+
	 HbSSqZllSMpwC5YilWpGG+eyb0pZ5DHBrL2qlQcWLUk+NodqqIBQ0IA/cwve+LF2I6OYD
	 /pTAQu/l3sqnwi9VjORlkstvDxyT2Dtc+SGClFWFoJD833gwfO9MlHpRt+fOw9sIC//iR
	 MpSraP8wDlqc0ZtYA+6403o9FkRjb7PO50F/LsLBbtfcrKyNUhKoe5gZmQLfxXBh+BmfY
	 hcYIKClk5aizoXsl9QV9tmPGlZAKzVkSOYztHJWMo9zYGx0CYZmITsMhVf4QCSHAXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8LUfzfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119C0606A32D;
	Wed, 16 Dec 2026 18:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e8LUfzfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659761F00936;
	Wed, 16 Dec 2026 18:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444921;
	bh=okYk6nnjW8jABzQrR1lrVOHncahgFwhXR7KqPg3haCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e8LUfzfnmWe6tM9OgU3uhJt+p2YOPaeSjHBpd1/oF/74qSV/FQNbORPJCDFdxejvG
	 2ltaGRTH8yh681KEGm0atuYLEukO8onYdKn6SyjprZyz3kZqoBfUyP+eOT8tJGg2+b
	 Q9yJ3JomKChjJjTvwKAV292fKs53c4Ae0f5dPJks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 277/540] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Wed, 16 Dec 2026 15:48:54 +0100
Message-ID: <20261216145253.847734344@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

commit 38d4c914df0b5511274ce68271d4bb736052012b upstream.

The linked PCM is provided only for ALSA-native substreams.  Since OSS
emulation layer has exceptions and complications, we should avoid
mixing with OSS substream.  For more safety, add a sanity check to
snd_pcm_link() and prune the OSS substreams.

Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261203113501.1222374-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/pcm_native.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2327,6 +2327,8 @@ static int snd_pcm_link(struct snd_pcm_s
 	    substream->runtime->state != substream1->runtime->state ||
 	    substream->pcm->nonatomic != substream1->pcm->nonatomic)
 		return -EBADFD;
+	if (is_oss_stream(substream) || is_oss_stream(substream1))
+		return -EBADFD;
 	if (snd_pcm_stream_linked(substream1))
 		return -EALREADY;
 


