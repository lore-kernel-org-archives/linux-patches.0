Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438667;
	b=ifK8UdtVPTv4gZDs4rk5fqQKqbz++1QaQ9srPadK1FYsRPc3ABHMTgCRMHHnXtg94Kce
	 jBVzBmnWCCDWEFM4zamxp81qok7j6ieRTUYpnI+3LTtbazIuWRYJ3aSJj3juhzeGgivdE
	 jTWQpBG5/VVkSva3Fpfixl7yrwisBD1DxwDATIA+FPoLieQ17SHh/of6U3+dNn6hMwylq
	 Rg+7Vb1c6hbs99kSMKaCTQk8AZirghOdmPdUwVZk7+JGzXJAqNN/ZAxzXnKJ8TGRcA/FG
	 g2MauOCFSdbB7ZYZhqasDpIl8uuU2KMkbW2DqEgl8HXWwwepQ2i1PglhnWmBEHvDe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tv7iU9gyBjyZULH0FX1ahexTgMMq5ryB4Q+88v9o7b8=;
	b=tW2y6tVj/G/l5r9gzP0Xc2F/G1xYMzC+llplGaZtdwKQ7vq+9+sObW9HzxKDMJyu793O
	 XhgMbD4246i/dBotll6lgtCOHu3Xp0Nxg8EHGidS17i34ADhHmhXHsmSM+NV0MjFH4MzX
	 ALdGmY0yw7ACoA2Dce8KW1IITjWsQXy+yic/u6WaeQS2Uv8mSxbCy2meDHhAb10/47GPi
	 cdJI7fguB5qzm858CrWIRATjAhNxqh3gCUyOW2Fh7xwtD4bNyPAKfrQrDlN2MQYEECYxt
	 7ryqnPoVGc+8/CA8a5wE9xY2zwuK+0LLQLpm2xqf6U+R3PMw1TiIApxfNQFgHJ8xbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0MgmBT8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0954606A320;
	Wed, 16 Dec 2026 16:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0MgmBT8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248E41F00936;
	Wed, 16 Dec 2026 16:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438666;
	bh=tv7iU9gyBjyZULH0FX1ahexTgMMq5ryB4Q+88v9o7b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0MgmBT8j8J5lvT+kCQz2kujnBBab0wqi/pF6/KlnCoaEG4n+IewdUGdbiG5fdre7m
	 kKB6iB6IrVhuJUJiL61DQLJgV5ojwI9bfQnV/kv+kmhPY5zNZUks/Am9wKa2+om+W8
	 AyWmJSMNebAsI+K915DDWVzKKYJhrib7/EeWyExQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 423/986] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Wed, 16 Dec 2026 15:44:42 +0100
Message-ID: <20261216145339.269753838@linuxfoundation.org>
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
 


