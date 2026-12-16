Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438223;
	b=mcTsmJxtiH8oWg1th7HHjU//Xxfmc7WutZh75xuA6n7pog2tEaMW/xcvtq8linwLpeEJ
	 u8TeS6arBSJiwFAxivcOtgD6cqp18rATOTBwNvv7jiSDxVYqMUts0a1wJMJwSQ+VVvHwi
	 wR7dJWdrx1S5WFc9EpINKERvkJjfNmUK2MKe9cHDFnWTUain5dG/BE7CkFjQDMVwbI/CI
	 Kq6QZjN08BE8zcH93ByOa1ePNSYcjVz2gH3TrN8Zr2FDhQ49DklA8P+8010AyuuYf71zI
	 svw2I5aMuEOglVZ1OdmApOdYe0mPR5MtPTeAJZtauOltP4DKnqWQ3FX7e61cE+09d5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhrDv09zIMSG8BHVjbSJHlD9l6M5+8kIbtZTztOEzQ8=;
	b=vg4GzVQUVD7H/Wp2rmkaQ3HhX1AIlVOu19hhIV3d2IX+RNDCo0ut8jkEUhJ3mwEvA80e
	 5wQ1Q/VgsBzADpJBPrJC9eV1hF5IhBNL75ta/tsyvYqHs4d882j6Bsp8ceSfTxN4rUtNs
	 OcgsJZKSrUN/z/SIn0RjM4HnJLmgBm0uF2NzudYlaRWmCBmM6qKgt/hmi/Qz65SUmmM2H
	 UZn4QBb/SfFGxLtpFy2Um3gJw4TGXmJSp74fPZvoq30IOLVSkzfr+rySq97PLJlwnvikE
	 +x6o3+6SNBkutWvrhb3Hkg17rSpFXN7ip1Z7Rv2tNKN0w8ebRcdGGAQBSze4T6mkZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdGU2M8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7E1606A31D;
	Wed, 16 Dec 2026 16:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XdGU2M8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B201F01566;
	Wed, 16 Dec 2026 16:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438222;
	bh=WhrDv09zIMSG8BHVjbSJHlD9l6M5+8kIbtZTztOEzQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XdGU2M8NdhG7enw6Z2jQg7mo1PsOmenGBBTa38e6p9s9rf8m8JQ5CjYXk4GiPMoNF
	 l6rA2HidWW8qNYjg/UnGFpvNu7CiFlyt6Z5Ry58U1y9kH7oFMmQTg8aNEV1AnIWFU6
	 AxJ/VTllVmDW82Vpw/o4fxrWkRP0Owv6pTSSUKz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 264/986] ALSA: compress: Set metadata_set only after successful callback
Date: Wed, 16 Dec 2026 15:42:03 +0100
Message-ID: <20261216145335.707209076@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 8794e2454799701bfe658de5bf16936275d68468 ]

Set the metadata_set flag only when the driver's set_metadata()
callback completes successfully.

Previously, the flag was set even when the callback returned an
error. This incorrectly indicated that metadata had been applied
successfully, potentially causing later operations to skip metadata
setup.

Update the flag only when the callback returns zero so that its
state accurately reflects successful metadata submission.

Fixes: 9727b490e543 ("ALSA: compress: add support for gapless playback")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Link: https://patch.msgid.link/20261113092559.3283-1-sreekuttan2156239@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/compress_offload.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/core/compress_offload.c b/sound/core/compress_offload.c
index b965eabf96844..f33ca7601a2e2 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -755,8 +755,8 @@ snd_compr_set_metadata(struct snd_compr_stream *stream, unsigned long arg)
 		return -EFAULT;
 
 	retval = stream->ops->set_metadata(stream, &metadata);
-	stream->metadata_set = true;
-
+	if (!retval)
+		stream->metadata_set = true;
 	return retval;
 }
 
-- 
2.53.0



