Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443225;
	b=SSMYFZqBudjO8BdSodtC1BpCvLoM5ECFrgmAa/hPMEcNRHFUTAEf9XosFJB625RPS5a1
	 lPh+P/koFkWb8w1gw2VQpBgWLEHoSV1rDQELnO+IVRHXVa0C/blA/F82tUSMMtWrUmhKm
	 cl5zFEPkcdjK+5W2QpEk95txHHCksto2Th6y9zTQOsvnQSOkQleyYyqdoF3gxcHWxFFuF
	 zy63VVv1DEgupo+l62hWEmC7kuktOJpQvJ13VcyNi8L2Qv9g5ieUsj5H2tzaVT8jtOg+t
	 HUeIBY3gXnpe+1AK7kii/N0fPg087kZ+AZsgQebHG1racqckxA8xzv0kk/UDOi6tRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9XzBN7l+4rEOE6tw9JrbawFCDJP2+dpCtvsRFWz2dL4=;
	b=Oq2TO5QlvyHO2VzWNtlZPvZy+/cNFbIx6zqapzQEbyz+4Qyys08934ViklBgAUCw3ixn
	 ltTAIf37XZsw0dM3yKiFaseAAEQzFa0qkL2pP7ZLKrfDaCJLgMH5UcHPzPltErfSclvq2
	 gjDRYlSFDQVgBVZv+WHpyouH7LGtK+47KG4SP8dpB0G5Lpm5iaqgN4HMXf+/0ApWvI+up
	 ltUwOviUrXwwF4JNUUO4mOztmoeuqIokryodnMzomQmzl9q/M811hGbCRSOG10vKf6ZHq
	 owNNPyRoxkfjo5Kg7SxxCQVURAzcssoukUNOjX1O3q0qUzY0m9yJCLY+YZty8+utgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LG6sKXwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFEE606A31D;
	Wed, 16 Dec 2026 17:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LG6sKXwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FFA1F00936;
	Wed, 16 Dec 2026 17:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443225;
	bh=9XzBN7l+4rEOE6tw9JrbawFCDJP2+dpCtvsRFWz2dL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LG6sKXwKt2zrouqVPVWeZZW7QRMWea14g7SCYl/BGY9fPcZgFfEcwwdtFcpb1YG9M
	 sMuW7nefRTOedkWp/sF9jvY6lJwboh6BSGx0D9VS57EFMf7D82/YAw1CM42EGaVOgD
	 lDJqk7e7SptrGwCdVgy/JEE5nC+Ka/0CtO2E0TC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 309/631] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed, 16 Dec 2026 15:48:05 +0100
Message-ID: <20261216145302.272897249@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

commit d568a121a63aa81b0f1aeecde1c0c09a97261278 upstream.

It's not right to (re-)allocate or free the PCM buffer while it's
still being mapped.  Add sanity checks in snd_pcm_lib_malloc_pages()
and *_free_pages() helpers for more safety.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261203113424.1222171-4-tiwai@suse.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/pcm_memory.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/sound/core/pcm_memory.c
+++ b/sound/core/pcm_memory.c
@@ -429,6 +429,9 @@ int snd_pcm_lib_malloc_pages(struct snd_
 	runtime = substream->runtime;
 	card = substream->pcm->card;
 
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
+
 	if (runtime->dma_buffer_p) {
 		/* perphaps, we might free the large DMA memory region
 		   to save some space here, but the actual solution
@@ -486,6 +489,8 @@ int snd_pcm_lib_free_pages(struct snd_pc
 	runtime = substream->runtime;
 	if (runtime->dma_area == NULL)
 		return 0;
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
 	if (runtime->dma_buffer_p != &substream->dma_buffer) {
 		struct snd_card *card = substream->pcm->card;
 


