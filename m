Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443216;
	b=Fh1Bbq8I15g6tcM9zI/r8KdbT6W3x/hpmmGwhAn/9Opkqo6po4W58pRrP5os1tsgca3h
	 sghkhOpa2WAEy2trx1xNfRCTO0bSB2aosgd8IWcfi3WT1/gz0l7OaY/Tth5emWZXsmXE3
	 SYGRl4TFQCzxSevf5KULoNMGoCEVh+N8DjYpodi8NijvBRMUwauFcPElbvOwFo9fcjWeC
	 gjMB+7KkhPkPdu0ZliEvBzI+emx0AGc0KnDW1P9mc6OLqYI3Yr1qBcPUlCjF4Z1+tivCz
	 AoAslDFVw7720HD818Hup4bjJimWsaZMDqugLRIeJJ4hR7yeOtvJ34g/oh3wht9y+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YuC8xpUdrh4NQb4W8cMrb4clgIVbgW+9t/yaAK6ZcPE=;
	b=MTQqrm3I7EIVpBH4pi8f5IpZ8lMpF+vg2T65DDEPLudV9BLWwL+WmUCMpcg2T+X+ZFX3
	 UR+47rrIZiVtkfLEB/VJFilG3Hk9kCYGA8OjurVsf7Ahu/gUlU6wIbdJ9fGR2lUehX+YE
	 M0pj4eR/L+oibOjjqj186u7Wl6DACC+M8geArpgCOwYt8JjQT5dGWu/QGSW8KnBTdGpGI
	 WBpVGWyyGXn0plqT5l3CigIdPd4XCd8T642p6xNneXyGsJxi42VTJ96UdV9QxSJBtRZY+
	 6o4FuRgYWvn4vGGsx1dKIcKyEOyWVHM03HZH0rAiyEOVFIrMkkHLFepU/RVshdvZgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKEOuMKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77E7606A31D;
	Wed, 16 Dec 2026 17:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKEOuMKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF9D1F00936;
	Wed, 16 Dec 2026 17:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443216;
	bh=YuC8xpUdrh4NQb4W8cMrb4clgIVbgW+9t/yaAK6ZcPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKEOuMKO3Y8FRhRldP7KEd5MYv5T0/ozMAxZWQjuueBT9Dx1c7j53RW/pJlZ78y7I
	 f7oBjnZ28n05ydmm4NnSZw85W7Db5xG02G/Z7Bs23sInV2Jk1sHpZFnFUFADIUUKDX
	 ARnaRipEqzDfpNtESxBsnqYJ6qVh8mAXIq/7qo+c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 307/631] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed, 16 Dec 2026 15:48:03 +0100
Message-ID: <20261216145302.225290383@linuxfoundation.org>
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
@@ -803,7 +803,19 @@ static int snd_pcm_hw_params(struct snd_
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


