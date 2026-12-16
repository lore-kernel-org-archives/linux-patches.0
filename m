Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434871;
	b=bVYXU4pRZBKnBPHNNhFGkT7LhoplL2gd2mnvCkX+BWL7DitgOieQhwZs723QP3vBvdev
	 w5Vu5OwG2/jwtalEiswzXl30S3ca/uWraDF6fRUVNgMJmpobvZQM1abHkTB7KvH5Vjaj/
	 PBccpa99gWPkZjpA15y+MBTqe01HMmlo7ZneoHKGC1rl9ci2D2MBHkaeb6Wq7cIDeHHcH
	 4RUEuCXifuPtp9Sbyd3hgycmHCdedmWvcaifysf0rNekSsyCvg2g7hqbdnRzWaG9AqdRv
	 MC3/UFUOzIokN4wIeqhedQY3Ka9ryy+XAlz43vnZ9yENeixJZOpxyTYkV2KkpDORggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6a3LKonVPJiQY3Ckic3DVe5onIbVRoivyJn/5O+Rw6o=;
	b=Wn4goKfsL7EftudoxJE+xbqKt/cJcg/Pk7EAeCNfWqK7OBPa+4/Jy7AQLtC0fqiHupBw
	 1sb2rEaaVZbHZlohPyG4aDpXsWxmiOc1e+gbMdk0UTVDtAZvHgSsX7YIUZFlYRNxnBgv4
	 uZul2ceZpBKxaqPWrBiYmSR0GSZV165eF6Vgl/s0j8iCn5K+pZrGxOl4XLNpn+hr5TYaU
	 Ws5BER2+/SKOVE9MC5nkHKHkVp2JHS1g4st+ipAOlPiD79dXvbPDUiNrYpr/A3ey1dt0b
	 x7IeN/c+X+g4erDObo9GQQfAdlocLAeW0UILeVUhZhPFLFoMTWclxh9WyaHwVkL+z6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7x7Slnn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F83606A320;
	Wed, 16 Dec 2026 15:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7x7Slnn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC961F00936;
	Wed, 16 Dec 2026 15:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434870;
	bh=6a3LKonVPJiQY3Ckic3DVe5onIbVRoivyJn/5O+Rw6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o7x7Slnn91OA8CsSyAUyXYNbgk5W3fXeTlpsAucZjr8AhvGSowmt5zIpUmmNs3uVm
	 yizM0kHVqhITpdKCTmJYDmrbdM9qqTu2/Pe4KZs1rC3uIu9NsZUFplPRSAoBG36Ec/
	 WiITyL5eyziKqSi/KFGjZX+PXewk41YxRqxzrABI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0491/1124] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed, 16 Dec 2026 15:43:52 +0100
Message-ID: <20261216145354.770461298@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
 


