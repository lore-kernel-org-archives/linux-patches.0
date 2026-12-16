Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444916;
	b=Nr/340LxMunmxtHPQmZ42+zmgAH7Z/ZqAx/vPxlnygAzeGwa87ZVYtCT+ME0JhHswgmd
	 9nPAhz7yvDaCwIB6i2J/3oDW4MmqFc+ZXCiUmSxvbM3X32IZCyFc5PLzDe8YnTsAgvxAT
	 lrQQDKUELB5dPt5xvgFI5Qn/Y4WSVTg/erjZkEbBnhH3Af58RJ4jUouDMQoVzmsCzcWP1
	 69Nsr3Wwz5vNBDHB/S1wJo3q0YgkCCiL2rrEYbUPpMkAdN6RESe7V2OqmIAfgCXITtjEM
	 jOJFx3HF/cWnD5g09l29hup/KuxHGCwxC5ALxZD5WpJprrGBWDXyV6I54HM9yUS6Owg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GgABMA86vjkTLb3oFuwhkbDUUi14m2TFnfqtCLm4Ghc=;
	b=eDnw+/504s9daDO4cHpcB6d7aONgYlkLqHwRwkDGuK9WKldsKd1SZ+JDAF+r1WRYjUWd
	 3BUEs+xNLCaNfFTWh3twJn0GZH38esk0EUuz4LG/b44do/ngFVdsb3kXH4imnp/jg8KTR
	 7XZ21kJzSkTdTEWK8XqSHQlBLs4iIMER+Ag5y7auQ5TX7uRPTpoM6h+XbKVrUFxJ9Udlq
	 xc3pwAxIj+j2qsQgh/RsFck3My6QYyeYVH72rYKyOa2s0bk032eFfUnI6sBselLUOJL8I
	 r0gDIpnS0/ePUUUVkgWzj/5PVLbd+eQALL9sw7yTgDVZOhvo/MSZksgwlka2vzAiCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WaPcZreF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9B8606A327;
	Wed, 16 Dec 2026 18:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WaPcZreF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56B31F00936;
	Wed, 16 Dec 2026 18:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444916;
	bh=GgABMA86vjkTLb3oFuwhkbDUUi14m2TFnfqtCLm4Ghc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WaPcZreFG36Cx42DYTbLfPSQEtdUguzNKVPZqYjUYmrcruBlpMhUbH2zth0RL64rl
	 e/CGCUG5ULIRgyUcMXitwr3KoHjcoXjwZQzrVKBKnEVcLY6DwT24T92nKnjKB4nqnH
	 lDiQ6H8OrdHV+et5TrPS1fRTAfS5ShrtByQ198k0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 276/540] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed, 16 Dec 2026 15:48:53 +0100
Message-ID: <20261216145253.822163820@linuxfoundation.org>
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

commit 3fc55e92b5ab921591f128f3dbac141de888dca7 upstream.

Due to its design, OSS emulation allow switching the access type, etc,
during the buffer is mmapped, but the actual buffer shouldn't change;
when its is changed and the buffer is re-allocated, the mapped memory
may point to a bogus page.  Even a period size or number of periods
shouldn't be changed, either, as this can influence on the buffer
allocation in the driver side, too (e.g. cs46xx driver).

Add a sanity check to restrict the buffer changes with the mmap, and
avoid the buffer reallocation when mmapped.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261203113424.1222171-3-tiwai@suse.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/pcm_native.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -786,7 +786,19 @@ static int snd_pcm_hw_params(struct snd_
 	if (err < 0)
 		goto _error;
 
-	if (substream->managed_buffer_alloc) {
+	/* OSS still allows hw_params change during mmap -- except for the case
+	 * where the buffer needs reallocation (that can go wrong with mmap)
+	 */
+	if (atomic_read(&substream->mmap_count)) {
+		if (params_format(params) != runtime->format ||
+		    params_channels(params) != runtime->channels ||
+		    params_period_size(params) != runtime->period_size ||
+		    params_buffer_size(params) != runtime->buffer_size) {
+			err = -EBADFD;
+			goto _error;
+		}
+		runtime->buffer_changed = 0;
+	} else if (substream->managed_buffer_alloc) {
 		err = snd_pcm_lib_malloc_pages(substream,
 					       params_buffer_bytes(params));
 		if (err < 0)


