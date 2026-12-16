Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434849;
	b=xkq7fNgbTa0pWVkeWnl0UnbtZ1GpDYhOw7z6mZESjXjmuBb/NynjxLez4yd38XhGlKq5
	 jvpk9hQQOt2d/eN/DlLfJ+oUK/ecsFtTlhIraLLs96VwOxdN9Kcs4Xj6bdUyRAH9PV5Jv
	 VFHQhEHeDMIbz/Wtb5BwTsRRbfJwAdBuX1uDWgFmnu2vIeB0NMudg5tealKLpWeoNY2r5
	 Nvk1x6DZAAuQKs16/Vu5n8TxUAtYk5F+qua8w/gBjegP/2Vyc/ocNTihN9YGvw3SwtHwo
	 Soec8Q1XbO2fps6of71ZOaz/bcowfrio9HWJ+wqCac7rPzZO4grStTRn1r40FtHgK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W8Io34rzr0KhWrCU5oLseD4Q20QwwsRtq/cJhyjMB8E=;
	b=vGmFnWLx1dH6bIwr1ynUhcU3UB9DhC7QIH4xmZegBH08jDiGyFzjEaKkaBu0cJMlbxlv
	 uQ66u7Zsb1+F6J86GDmlC+IOxBue9xLFvy9vK+cuZrG8RP4WTGW9MynRRC75QSowK2ETn
	 hQCa4ics8OWdUy7VlxtRyUqIDfwgJbp2++YSayceO0Bclz+vl76caRP+fIRfRzMT+Fp4i
	 LrIzGR9CrXqAB8HO0JbAjTnKsWyfBiOhxMEv1x165UpAKmAVWrvZ38xgrbjJhj4Kw0Pas
	 Abg8e5EC5q3755do+TyTuHqT9I+OUdcfDw/cRkHyc8FwdYBHuDBhy9MkTeH6vlLDgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sSjXZeHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA0C606A31D;
	Wed, 16 Dec 2026 15:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sSjXZeHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6201F00936;
	Wed, 16 Dec 2026 15:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434849;
	bh=W8Io34rzr0KhWrCU5oLseD4Q20QwwsRtq/cJhyjMB8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sSjXZeHwSVQLXAfLS8LUKzE7alcmN9/nfMPvrNBJNCt/TX2w6xf4U+cTtfJaSYzZ6
	 NWVOrl+/6a4oaXtYDq8q1vKR92pLqDS0iuLLQZ44qvBJ8Sz9gaODxQUyDkvJ2kVcCd
	 3nexyoRVePpbJLIAm1VJNhVFlLnp0Ge5sWwcFrgk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0489/1124] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed, 16 Dec 2026 15:43:50 +0100
Message-ID: <20261216145354.723050480@linuxfoundation.org>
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
@@ -845,7 +845,19 @@ static int snd_pcm_hw_params(struct snd_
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


