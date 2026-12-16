Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440982;
	b=R8M6GJaFO/oXu5jHI1QMxkda+bhVWc/dNVTtmluBBVdCOwCAFaPH/us5IVJhbxotfFzl
	 wvi/JoRI4LZcSELhPDUlMy6q6SjPG1/4oGLwB6YgT/neT+9wHvQgz+VRuGf7fdOZEzOaI
	 ldZ5HkHpASc54owG5Cs5pFPawV90HNo3PNtrRPstH7N0QM8j2D2zbw9iO70I1/XSBxFf8
	 QipNR642jnrB/fQVe1hhs2vWm4jsBLDgGCScBvRvlK81cGUks8PHux0yFZ/+tYLumf94D
	 Xg4s+7nAdLOJ/HgNy8VjpcAo2fZkpnQ3u6cGXIps14xrwpGwsMzhfsgGxh4yJrSEZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PrrRbciy6VA9VcmQt9gBD1QcOpi3P3eLbIXvAY7fZtA=;
	b=M4u1zphuRyw0NCZ2UeEAP9XnwqyvrOBlBc1DohlvxRGtUIFhdZjEfEiGG9b5ZEOvOfVf
	 2WC4qp933TiTxSSi2q3nNRq4AhnO4L/z4WZnsp8B2aRTOpBsOz3481J9aGnw+Wpf8g91X
	 KFqGbZgYG+KN9GN6bvSD5Go156hAb8Q9uwD/p88YhkLlPSzle0Uvn6yNXt15Cy7wr1/MD
	 EZrSpDm8GYYXZNeigoThH4UDO4n/4x/IgW2kc6KPmKzFOixrlmwmBVGpd9Zz9BFksgLFU
	 PxC+XEvMno/MNjT3tYFN/r2W/QpG97GfXZNBn0Xt4X+tO7mIBYJGtNknEpmnxnwb1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Kx4w/2EZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC8606A31D;
	Wed, 16 Dec 2026 17:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kx4w/2EZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A101F01562;
	Wed, 16 Dec 2026 17:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440982;
	bh=PrrRbciy6VA9VcmQt9gBD1QcOpi3P3eLbIXvAY7fZtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kx4w/2EZ3WL/wWkjEsLrd6tS4VIXB+jZ1z49MFc5ewSSAk+XjvbAz0GWQITc0hkPS
	 D3Ox+znj2m9W9nLH+mQmktaDqT2mLHGZ1xETi4aVuD3KLRr7xOiV6msD7wPg2Uyw4S
	 6baqGn0StN4hku9kMhnouhBPKLEEzeAZIFK/vP6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 260/747] ALSA: compress: Set metadata_set only after successful callback
Date: Wed, 16 Dec 2026 15:45:30 +0100
Message-ID: <20261216145312.887638411@linuxfoundation.org>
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
index ec0d4f34404c8..90d73c36c2091 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -679,8 +679,8 @@ snd_compr_set_metadata(struct snd_compr_stream *stream, unsigned long arg)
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



