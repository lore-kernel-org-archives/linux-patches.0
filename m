Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433645;
	b=r9wgmhTfoKdn2lw1FQxnVqJAj31gVSh+nPxdtkMR/OLE/+ay7RPZUWDyAwP0hhHEXBDK
	 ShkdfIZLw3KHHqLd05/m2wffbX3lV+/LwOUmbA/7PipHi1CFyqIh2+oYjEpGxRh+kmTtV
	 /3ZXLLXxz0S6EwuUsqhYQx4iMcLJlTH/0wzulvs/UEK9UEOADPzRNJL/dCeegvjpJOG65
	 41pRZOLdg6/9AUVgL8+yltMUHHyjzpTmj6U3Tq+57daC9HBz6/AgP5TlBkGZqFrpJjs+2
	 aXZOShTJmow8+c0+Xn5x40UfKtWbPzF1TnhdA5gJDpdosSWl6h8INe/FTjFBGPkqsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pWg7X5k90Y6vD65ieKxk19R1KgmWs+gncaN9V95P4vc=;
	b=CaoHSpIiyg5bvbDvaptaR19+9WeQfQPrcvKUD0svnsvoa0qNRI00zDBOp1Ch6AU3x8VI
	 43Lyp9NZckI3H2/M1RhSwqtyx5GOoLlWEvKXIssNZ8uZLJxIV/KVIlUae7iECWW6fGoxT
	 v76rE8GnkytkLa/O6Z71YA6KCthSUrAgRHqcsCd0E0XXR1hDTWF7031hDiLWtwWXW+xTS
	 9pyrSa0FRGoc4RIpDry3Pv1F7g4S8M8Lomt78c20yjQ3nvgaOoisrnNd3o86ATYPeiAwD
	 6i84egSbuASr0WoEKwve17jyxLTob97iW4e3jYfS/JkDQbLVZgYs/2HpfAD3FYltgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9zoBQ+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6867D606A31D;
	Wed, 16 Dec 2026 15:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9zoBQ+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC92E1F00936;
	Wed, 16 Dec 2026 15:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433645;
	bh=pWg7X5k90Y6vD65ieKxk19R1KgmWs+gncaN9V95P4vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n9zoBQ+ljdgHuZNMnt4+9PyyNOHEqABGmTW7bb4exuHttqdUQRctl+58QsuJXq178
	 5/I0rgoXKOfKCFbLfO1GRZiNYw4fiQvAfGiSYjeF48Rd3dEyfcHxQqF2s4l+ezL9Xo
	 cPSlldcy4QoIPnDrxZxe2GYbdg7ZuE8s6QDZjn1o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0277/1124] ALSA: compress: Set metadata_set only after successful callback
Date: Wed, 16 Dec 2026 15:40:18 +0100
Message-ID: <20261216145349.399751225@linuxfoundation.org>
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
index 77503bcdc53b4..20eb4e95c2006 100644
--- a/sound/core/compress_offload.c
+++ b/sound/core/compress_offload.c
@@ -768,8 +768,8 @@ snd_compr_set_metadata(struct snd_compr_stream *stream, unsigned long arg)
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



