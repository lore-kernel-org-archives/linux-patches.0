Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441460;
	b=S7tMQQmmCi43hwa77neWBCNFq1OHm0x5rBhN9sCLGMGmU7R+65fMyyuzQXEbxoY2h0gC
	 jvmUnHjvH1Rn6suAz2nQlVQmZo/qD7T7rwPByt8TyEk6RBbG/Xuu4pxmT5hGR9z8HmvNX
	 0DKtYq9usm44eswuvvbjrNeibob2NYjZPWVeGOe4MjDTJvkyKOGx/HVInMF9/D8BZSYSl
	 EEbv8c1vHaFu376smCNhlUfg55y5YYW2i+BhKQWh4mVZOIT06PR5CiDXKGhpTTf99NOzA
	 a/1k4zUAQisBcmY4HuV7Pb0l2O9GlzJv/YptbD89Osc/d1O7anIPL4kGtsKNM3mukCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yq0fLwPtqq7EE1nDTEzgYwJgzSilxmjsXhgMkNj7GNU=;
	b=EXr8YZ5giv0MVMCUAylsHJg15JatqZwUgpHuKn7m18qF0jacfZl4iwOO1h+SL9fW40Od
	 p3RsNFLYbzfmWq+Tl2CoVGC+CuIEaHLUivM9eXIQXXdQioBq2aZkbx4jgWKVnJmmSnedC
	 TkZP2skFJRooVHgfKzfZcONggJ3lDzusCQhF2IVaUJ6ypyKaFHs359gwExI2HKsYLCrH/
	 tpsHWRlgYeuYF8+ltzps+DkXx4Qfa46hjdpYPdbSrCJZ2yyEMLhP7j1Fk7jsbZzfNwNCp
	 rHvqo1KrD5CctaadhJwgHqqvaz9yHG00JgL3sE2xJYhcJzTFl8MQB46x1Bi7K/qMSlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGmZsxQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF12606A327;
	Wed, 16 Dec 2026 17:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGmZsxQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318A31F01569;
	Wed, 16 Dec 2026 17:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441460;
	bh=Yq0fLwPtqq7EE1nDTEzgYwJgzSilxmjsXhgMkNj7GNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGmZsxQOj3pNwkcS4mzMtUAlZ7V0C3QlNidr0Ywy3E81H1TqeOxA4egwQHCWzffhr
	 0wR9En1V6spxRVYn9D1aI07K+KI4PvILQNYEopoD3/YeF7FWum4FXD57ihgnkjWORP
	 EIGBIijDxe72WN+U8/ihRJBiGCddgwVBlEDU+tvU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 384/747] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed, 16 Dec 2026 15:47:34 +0100
Message-ID: <20261216145316.391201544@linuxfoundation.org>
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
 


