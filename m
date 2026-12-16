Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441324;
	b=Kk5OOd+4pYN7yVWydG/iPGJPJ8HJKG+QiZpic/cb2G6fkITcpzfelqnnH6uYT9p6z2Sj
	 Hgjo9nkOKEJ5ARe1BMU0lyjvjttZ5kK6H5jBZcgOme0sRd0VecrOrhNJD0E5DrQCs7Oay
	 +jD7Rh7yhDqBcPsgVt4+iFcSYYTHwXeYdbVHvdljnP9oRBUEktr9Lgvv1FyCtq74HEW1u
	 bCMpP4pELhtB6a+IqsGFjbUrL/lB4/aC6Py/aZORgU4CR3+k6PMmISasdDw81wAFdrnZn
	 /RlzfbsmpniPgOoQn9H/peGS6A5H7WEeH3+Ex9arcex4jDeKlRskOTrxWimTp5XTX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DetHh6uSEtghgG6znhVXUluaut40oJ6blz6fn3jg+fg=;
	b=F1UGS9qRTT8NBVn1cUB5OWnHj6TZtFRi0rTtlC3Rw4Gw4bNA3kxcBz22PkueqzUZRJA+
	 sXx4UuoLtvmQjZck2/BpSm3ahV5TjzalBiB2qi7h+cJny0hx/5CMQznLqmazXjU/R0mJj
	 9FgDQE/upCOGav5CvpEjjWDfcGaVVVF3H5NVSxSq61wFctggZjxP4I74NtYb4nDUYLzWY
	 i49UxZaAmDEbB51DG52VNXUM23USAhmqbuUS8WSfpjs1/o8xsCOyx5B+T4uFPhA68hhL0
	 DrHzQhHnOAxNOqkIsURXIEuo+2F3/6/1m+ATTuw7fr4sJrPHDBxQYcWHmjNaovtzFaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PfCO6uKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F215D606A31D;
	Wed, 16 Dec 2026 17:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PfCO6uKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520801F01562;
	Wed, 16 Dec 2026 17:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441323;
	bh=DetHh6uSEtghgG6znhVXUluaut40oJ6blz6fn3jg+fg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PfCO6uKV2espyzfvcAZwlBMi+8R3/TTk5SVCOxiGmRnQArx8Ywnka2aNHE9mtJL1L
	 wDY7q/BP5iXXcEZVVxJYkUE1ScQYUyyC2yBtRSzaYgUYhCSMuVxj9nIESJbgXUz0to
	 KzYablAH1CruCxqlDq9jv1oLrVdFqdXvunqd8ULs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 382/747] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed, 16 Dec 2026 15:47:32 +0100
Message-ID: <20261216145316.327344820@linuxfoundation.org>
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


