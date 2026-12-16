Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438669;
	b=4aEtnq3zzkQn4bIFPW8YO4rCAOYR1t7xx7M75iXbKQDh5RjmNOyINAPiaPccW5x7edr4
	 SbQTEpv9MF3CowB2Rq7n5BfAYx6cNx/BYxV3fnF8czsrT3nN4oM7O/oLWDXfSB4Sx1fOo
	 /3rR663qlUZOIA4eXmWVbZ4YN2mTLnxw8Fa+Nf00rwdzWX0KVmZ6j+mPhfI1V5GcFMiLT
	 bggTg8v28Y0y3DwTD0QZ93uI6RNojRIIKrej15R6rrPo7OY1rsr1ot1p4WheXp1JGERKF
	 8krLuGx7yWWUPEj/I5auPUFK3ePUZxfDxIfAB460pAa338VUc/lXgcLHY6L5TWxL8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+TgVzifnZoD1jscZ9VJN7froYLz6ZSjzWacbqQ15Kk=;
	b=w7XXBybKvfDCoIopXM22bOAwzaYevT1S5zygfbWZKOaHuRN5oBW6LSGhlmh22JKccCv3
	 fQF5AU4TZ8bbhidUHGmdtDz9UKJvhu71pY1Q5NPITnU8Y+pcgiD7I4cAdsNsn31fKgNul
	 CquwNtIl3x5Ws861D1YwU1QTYlX/WAV5aUH1Fe1efp7Nplnkps5lK6TFdcNnAgUU9nYa6
	 b/KZGTQrlvIuVQ9diy2oU3QOMRCxbzmBZryXITrOzGkI3uyUeLoSC1VUZmD7ev3LNS7V9
	 7cSoVrHrkTu4a2ZGqSYpE5msE6HqveMOc/REiUnA1cwx0nNOj9ZnYiG3oHgQLR04ecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UoxyGHXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B079606A320;
	Wed, 16 Dec 2026 16:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UoxyGHXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A5A1F00936;
	Wed, 16 Dec 2026 16:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438669;
	bh=3+TgVzifnZoD1jscZ9VJN7froYLz6ZSjzWacbqQ15Kk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UoxyGHXxRIH2w4vBe+nZxOUrsIw++SjSNeHCMJxYiH75syBgchOpwRqlwoTKNTpyk
	 UkD52uikXgphCbQdgRIACt2I1OW8oQGgRfGQq4IlnNunPvxuv5HreNjbCaGkWyoupB
	 0/1okUWvme6eFxTpYxtzf4VmFMXGOUp7WeoV9+9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 424/986] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed, 16 Dec 2026 15:44:43 +0100
Message-ID: <20261216145339.292606975@linuxfoundation.org>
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
@@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_
 	runtime = substream->runtime;
 	card = substream->pcm->card;
 
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
+
 	if (runtime->dma_buffer_p) {
 		/* perphaps, we might free the large DMA memory region
 		   to save some space here, but the actual solution
@@ -488,6 +491,8 @@ int snd_pcm_lib_free_pages(struct snd_pc
 	runtime = substream->runtime;
 	if (runtime->dma_area == NULL)
 		return 0;
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
 	if (runtime->dma_buffer_p != &substream->dma_buffer) {
 		struct snd_card *card = substream->pcm->card;
 


