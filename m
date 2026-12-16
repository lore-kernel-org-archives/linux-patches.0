Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441329;
	b=vAyEKd0OHr+7XRMb8RLzVtAVNMWC2f1c+B4tVdGW+ugDlnFyTD8VA4PQLsG3+H6+HS5A
	 lyybTfiCvT43b7uoL0GvQwlG6U8qgOLaN/7TVGCNyPgb37tKe3xz1tUGzgG1mVgDmKe/i
	 GLnpmLx10uTHpifcoqIhLPqXNh4PX+Om24tIGK73Qjl9DHvnGZ0hM+k/w8TK7nnI4a4pQ
	 sGrLi/hcpHIGpqxvqt/GiPIKcc5Mv5l0X3sDnSJ8Mg7ukUbzExQo6aYpaAlIyRserEjB8
	 dmvYEHMgmg+VrLN9EIjY41CJI4nMNn75OihsoFZC7AJ4yOU2kHu6KIaXOKXTFUQWhGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPAkQgVHmEJPkxNF78ChC2vnOWow8G/GIj9yh3d6i9o=;
	b=l6LBdF+HpyiEZvCG4h6ZapNa6JpybvLsdxjN5hYvj/NAxs/Hp3/rn8sUGwcbpqGtpj96
	 zoiTqg7VE0CEAyFWs5L4SRXbfKYixI958GGQXssO5pn1D73iOuUi9b203kynzp1x9qpIM
	 1d3XtexYKjNbys7KFRf1fksl3hpvU42A3EYJ19hRtfuowlsOEsF3qI8cFliL+A21igW2I
	 brTFfBqxjXK5CRmMdR1adUR2tHEa/08uk7+36ztH49m4awrlMGuquRu57Pv8/+wa8/lOr
	 I5gM/chOrvAPLYMWiUkpMqNqV5vfUdyAavex3fr38aM3+EhziQFIuLgWm3dKl/WJt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVekIE+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB06606A320;
	Wed, 16 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVekIE+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25761F00936;
	Wed, 16 Dec 2026 17:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441329;
	bh=LPAkQgVHmEJPkxNF78ChC2vnOWow8G/GIj9yh3d6i9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVekIE+S+WyXBN9Euf4u7p/sW3XZq9roHNUyBGKw/iNuIhhWxCjasermlAdFyVzz4
	 nYeWX7D7V2idhM5UiCoCeZBOkDnw6zriHwT8po4ow8H4XJqWA9AFyALAFjW4EGE5md
	 YdazMFDVArrc9tc666rJwimJyDal8lkdS1f54m3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 383/747] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Wed, 16 Dec 2026 15:47:33 +0100
Message-ID: <20261216145316.365087799@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -2335,6 +2335,8 @@ static int snd_pcm_link(struct snd_pcm_s
 	    substream->runtime->state != substream1->runtime->state ||
 	    substream->pcm->nonatomic != substream1->pcm->nonatomic)
 		return -EBADFD;
+	if (is_oss_stream(substream) || is_oss_stream(substream1))
+		return -EBADFD;
 	if (snd_pcm_stream_linked(substream1))
 		return -EALREADY;
 


