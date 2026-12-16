Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434984;
	b=4fJ+BAy3UWK2EQP4pt6nY8PFLvpt7zicIBoq/4gR7WV1pWRpoxAPWjH/ieVDBeKCs//x
	 h49m7+SXPvi35kAcUjqM2nUWtgmCDn0oJjQy/FjgIglQmfyvhSVRlIru1zfbMmIYDAP+v
	 p9W++kJKyLasKHC8G8Jjw5TV0CGoGz0/jf13Tx/UoksPCw8cR8/FComTGXAfzDlLA2ci0
	 VsKQTYHulLQe76Nto0kIpJiFHSPBp8M3JYQEiDo6MggRGT13Vv9DehKXO0eI19BgAX3vn
	 AWQ317jlHMnHYYrGX0uswECkWN6Kuz7jVJ6w7uxkMc1amQ2znBhmnH8Jpt2sWi613ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uG6FNyqxIELwfAXm0ypX7WSCkVajOjehgIDr66LVlLk=;
	b=I0bWsZL0ZRaCBA2xJhasRwnxvikkbZ25nXhBMrIP/JmgEhV5fhT7WUEdi4E2QcNGkTk4
	 iDysX2VKik5KIoXm4DdhD75+wjpjiGyCs8flTmNBF1a7HSqLrD/0fMOMsQLx9mrv6PSsb
	 Waqly33yLqKnaRbFftDJizHElarP+/AP0T94wD6hRF/F5pmjlLhR46o8MffhBShuCe6W6
	 XsnAw3xkO29DK9csWODm96kpxe2w25j6E/r8zBS13I7cMJ5wycXOSsJQ6hq91uXamHUUV
	 OxfRzaA8C/0YMJuYTd+1H0l1USJX2UfYedZC/IrwpL2548yTNXaR5oU2H9qi9tIKrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ta0iCpkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02682606A31D;
	Wed, 16 Dec 2026 15:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ta0iCpkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EEED1F00936;
	Wed, 16 Dec 2026 15:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434983;
	bh=uG6FNyqxIELwfAXm0ypX7WSCkVajOjehgIDr66LVlLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ta0iCpkRNqlzyKBorg6H6KdvQ9E6Txl+dRjKiAqN4cdF1KDkjTxLbKJRVgYEupyRC
	 PtFyAYTWLbLJP2gAWdyr9wXf90eBOQAjPA740NuHKmIKdCe7QD+ZzyTZj7Hs5afS9d
	 4KmPEwximcWOQmzxVAP0ZzIH9EMWiAWkCdVzwo/Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0490/1124] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Wed, 16 Dec 2026 15:43:51 +0100
Message-ID: <20261216145354.746402715@linuxfoundation.org>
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

commit 38d4c914df0b5511274ce68271d4bb736052012b upstream.

The linked PCM is provided only for ALSA-native substreams.  Since OSS
emulation layer has exceptions and complications, we should avoid
mixing with OSS substream.  For more safety, add a sanity check to
snd_pcm_link() and prune the OSS substreams.

Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261203113501.1222374-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/core/pcm_native.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2368,6 +2368,8 @@ static int snd_pcm_link(struct snd_pcm_s
 	    substream->runtime->state != substream1->runtime->state ||
 	    substream->pcm->nonatomic != substream1->pcm->nonatomic)
 		return -EBADFD;
+	if (is_oss_stream(substream) || is_oss_stream(substream1))
+		return -EBADFD;
 	if (snd_pcm_stream_linked(substream1))
 		return -EALREADY;
 


