Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438664;
	b=dHVKx0+B8+W+51FcbkV7ygfCUpXLzpth9YJB7AqYg/h2WTVWAgJICFdgPHdvUnvAeSXv
	 jEsZpB8YRlnjK0bhskF8EBe/rjUJmMmljeAYg9VT1M8XhiLHPHi7P9oIXw9Z4XP/NBZvY
	 oWb5iQ2zNVd7G9Se99zRKVHBkQK/j9phFduYB+YVBg526K3VrEVRTQRPITCbX+jlekBnJ
	 UoRQwHY0vRtRc+JOBibrVP+aWPNO/FvbRGOFORQGNshKDHBtv4OFaUHt/z65esdqiZehS
	 og4uXBja4L+AJeqEVTpf5UbCG1eT0IlQLCy/a/LlIfSUtNZDLFuooUIgQBekPFZdqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zvN2C/m1WxwgwNRbUEJdVXuRcrK9HMRdSoWsYBBFGrY=;
	b=Y8b22R4axGamb6h9Cc+zBlqN1TRq5BqbaxUD/jz9UeEXq91okYbtd8OdPWxugfixKfr7
	 wIgYIPW+w98kj0cjSwgxFQ8CeIi4emXNmH2nqFYaM7mA1HH6xe99S0QL9rJqJCa521JN0
	 j68fXtGCxGsCNrWpXNtYXWsUXrbGn0RRAw28i2fkiE8WAE9u+fK48btCpWSLSN0MzAR0q
	 ox09r7qBwgZk2HFk6udwsLOrrbG4Yp3ub+iSJnMT6Jiix0amRQWJUvfYjamOZ3Hk5CI3z
	 PAof9kJ4Wjtczd24SmwXZKMvNstpYtmgWOf24Na0CjAZXY2hdepMl81rQppXNqoFm+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wCVvv2Cl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECCD606A31D;
	Wed, 16 Dec 2026 16:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wCVvv2Cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E701F01562;
	Wed, 16 Dec 2026 16:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438663;
	bh=zvN2C/m1WxwgwNRbUEJdVXuRcrK9HMRdSoWsYBBFGrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wCVvv2ClnHSb3AmUK88JJY0M7sFXIzdL75SJ2mOc0dV/GxSbv0LfEA4jU/NPx6lz1
	 ee3Qf3+U0bWlgW53JkeS27ylamSd1gwh1FP4VK9EEmljOw+UbfiC3EFka3UF0AtlB2
	 JYFc80SfaDIdtZwjP0D7+kfog5X5qeTlsqo7op4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 422/986] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed, 16 Dec 2026 15:44:41 +0100
Message-ID: <20261216145339.247446276@linuxfoundation.org>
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
@@ -818,7 +818,19 @@ static int snd_pcm_hw_params(struct snd_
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


