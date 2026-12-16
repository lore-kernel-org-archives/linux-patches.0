Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443222;
	b=uqot8BTFcZ3ff5yVQikJba6rHDm9VSxyEjSDdINYsxReSXUNxOBqqZldZUQ88FVdLh1H
	 P0z69TcUVUW1jiprLT8KSu0gzNdj5dWJYZUp5H/QfBTFCvdPuP3Qh1N06jvkYuNto/46S
	 DHJDl2Ga+55svAqn3r50clTk4TyysUtePTnnSOsogrLaJQCaRqar7+pVIGPsMR7MOIL6s
	 Ceu7VSfHt0Y1TXiclMUndo4RReVM/9NGQqX2gtzpKmQWFAd5lqkHL9xFG3TJmcIYaCxFD
	 LZqAdilnMlFrcxHb5EGHA5pOvF9ZVveWh6KFIJD5GW3GH1UteozpR4tLlLGHYd/WTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrMBmZF+/XTneBk087Y+c0j6YH1qn+LCFuZiFjobl7Y=;
	b=SjCMjOAqNxjqXjyxHMuBIvXdpGiCc+kQAKyi8UEFh1FaQixJoK/UWhrBiSYUmeVgMifW
	 1w6oJ1KPfiPRosUf2qU5nina4KfjpXQ5fW/9RkEA7gMNNfh83iFFRc/12fUMKDljZeU0r
	 tr/3geRaO+tyem6oe6IYmGicKmGbfRf/KEza1BnmeBtKNyKIlrWVX2EKtmi0b2Idh7V7I
	 QI2O+KiMaUJBAMA5e7kItdjxrF5rhM51UNjNZoLT/wy6jzhwVurZg2x54KBoAVceDCWCQ
	 ByBv9burRNmhv7rXtNIIypCuf05M2hRBnSOkI6FDk8uX46gqWNOp/1fUuJ/u5kTv3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BaHh9omB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ADE606A31D;
	Wed, 16 Dec 2026 17:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BaHh9omB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084AE1F00936;
	Wed, 16 Dec 2026 17:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443222;
	bh=jrMBmZF+/XTneBk087Y+c0j6YH1qn+LCFuZiFjobl7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BaHh9omB8EYHjASR9HchOaZPOVdjdXA04O4Wm5IUkQ0+C4R3Qk4o2ieMckPgC7tUb
	 vL4an2bQ9Rz8zAewSiI8nFnWfe0U2u09iy0IrM/EMqe0tF4+Z44Qpvn5NSlWzEX0x+
	 zJ2GfxhRHW3xsm+xt6tCCFlrEcBpan7o5Ob79IYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 308/631] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Wed, 16 Dec 2026 15:48:04 +0100
Message-ID: <20261216145302.248816976@linuxfoundation.org>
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
@@ -2346,6 +2346,8 @@ static int snd_pcm_link(struct snd_pcm_s
 	    substream->runtime->state != substream1->runtime->state ||
 	    substream->pcm->nonatomic != substream1->pcm->nonatomic)
 		return -EBADFD;
+	if (is_oss_stream(substream) || is_oss_stream(substream1))
+		return -EBADFD;
 	if (snd_pcm_stream_linked(substream1))
 		return -EALREADY;
 


