Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444925;
	b=nDvF77jxsZXN2L45W8mrY5MSs8ijN7IFdQit/Brh9fv/lkyIf5YSXf6LU8oJWvR6Qo+F
	 efB3g+uyHePuV+cHkxh8SmmVn04vgEkdSCqcVnqI30oEscX0ZkDL7glmtFveB1IfIjEzA
	 a+3l+bfDgPLSaNDgKaJGSdDaHGkX80AfvXaDW1sF5kHLJaU1QygonRau0eYIoPqGUPIcN
	 ztAAzls6K8Xg9ZksDed00H+XCMTJcSUJUt1Mn5SuldE/CRmNvAIf/u0GiKC/ugMuXmPZa
	 10dzMLoWLaFIAUZFI6KXCPH7IzKrEDjALimPVZLMv8a8qZCTfAaFvqn75n14waAjh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TPobb7vZTBmSN4KAR0dg+LT/Gq542kGPX7oI7B0epYc=;
	b=wmNoLIxgFQbS215D+fnIx6A73Ut+2VP1k46O/qHScXkPexLpo2gXEaAA2kRRJUOTrrpZ
	 iDEcQ+072q9CjXH5/BD4ODlfIceIFpy2zRs0mN+SGeX3DCBe7WNjWEa3x8JQxnF/EqUHV
	 et8hmJmqlDeZ0AdjXo6cpxQ/JrOl08WTXEc/Nur1mMvCFXcnJ7BD53u4Np7LR8f8Z78Dt
	 QC6GSrf7oITyXUxkXwIJeZRMxJktwae6TsrKYPQ8WE5rXgYHWu2V/9nicgFYbOJfeWcwn
	 AGQ3+3Ivix5Fw1+oM3jJF0pSK+0QHy//9b4jJXFsYsHyzZXfOPupYEhEBRsDZ3enRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NhwYRGGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D68606A329;
	Wed, 16 Dec 2026 18:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NhwYRGGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4667F1F00936;
	Wed, 16 Dec 2026 18:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444924;
	bh=TPobb7vZTBmSN4KAR0dg+LT/Gq542kGPX7oI7B0epYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NhwYRGGkXly22bLV8h7K24JVwUOLI+7AMPM7p7XeyLC6q07Fz2Kknf4C9ly65fy+6
	 nwExmaUXAPaILcriPQXVj1v6P/Ct15R3EkohOhbyZhQKNuWHALf2sLIyZLTT7DQWzd
	 v51PH6j2i/F3oUn3UU5D0PksdeQJh7OQwinznF54=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 278/540] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed, 16 Dec 2026 15:48:55 +0100
Message-ID: <20261216145253.871433641@linuxfoundation.org>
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
 


