Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440632;
	b=E3dseBGwOebHMW6tN2BZSMQIPRQF59dv7/LO21Dp6A1amGyWkvnRhoigDRQ+ept9CEpK
	 tG1l/FLDsjvQeXNFuBGoGYxW9zbiceRfNj6ME+D0YboWkBSv5tMDndHkudAek2BmH4pW/
	 aLFojQFZ54Bm000GszcUBmfHB4L6UPp5wIVLCpey7EHwmABiq54rBXIjEt7E1InUJ6wsM
	 wlW/x3YW8nzoBkQGGEMbLGeWWXMCLuaV/howrtr2pZfu5d3ZaEJv+rumefKW+LYK8aCzA
	 dY+jIBG0fcg1l02KgJ5Sz9fI6lCn+mGLQ65BOIgpxi6KPEeIdjGPAymutvOaRyolXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yz9k4sFSDp+gTFAFtlFj5CJJck5PtQ/4XaTy3gybUaY=;
	b=l+nq6FLnE7BBdwGY7tK+J/EYNAk7Jy0r8HJ6N+NjvZzF3C/btsEgzkbOea3EB+pDbS3i
	 UuW7iNsXaCwtoeJBFFBRafow6pOWD2UXf3412C7B4pV7mQoBdTRRcC8UYSjisEMeO3eUh
	 mVtg9sJeeFr7QbG7aCAYs0BsIPicdRPsGuYQe7xqY/jwzABr6uBXZsE/A/q78/cKWwtNm
	 IZ608YlnExNaaqSExEbn22mZ9aGqs0c1rFAtaYwLRuRLo6r5GvyuVHThQqKZdO/vuSUad
	 X3f6MBBPt2MEScq5c5Q8kBbFr0BluFN9J6O5eRAF9dD27/0pQNXUO4HwYFCWZ64wbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="j0d/6ar0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B16606A31D;
	Wed, 16 Dec 2026 17:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j0d/6ar0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97B31F01562;
	Wed, 16 Dec 2026 17:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440632;
	bh=yz9k4sFSDp+gTFAFtlFj5CJJck5PtQ/4XaTy3gybUaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j0d/6ar0tZMdx3MLx+0mRQXmWwIAu+jLix4Gj4Q7Te89/wJJkIeQnGkmW2Qjz+dZZ
	 nQF8KHllpp6hLhkz42nKkFqrA2VRt3E2DUH/cRfLZ/HNh8Nr1HSQUOIu0Hesu/PsL/
	 aiihoEVg10RkG120Z190/A/Ax94xOY/FH0Aj5tzA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 136/747] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
Date: Wed, 16 Dec 2026 15:43:26 +0100
Message-ID: <20261216145309.338009011@linuxfoundation.org>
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

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

[ Upstream commit 394e1d6c5edeb9c48c7e550202c732763c061ccd ]

In audioreach_shmem_set_media_format(), payload_size includes
APM_MODULE_PARAM_DATA_SIZE and 8-byte alignment padding from
APM_SHMEM_FMT_CFG_PSIZE(num_channels). While param_data->param_size
subtracts APM_MODULE_PARAM_DATA_SIZE, header->payload_size sets
payload_size - sizeof(*header), leaving APM_MODULE_PARAM_DATA_SIZE and
alignment padding in the inner media format length so it exceeds
param_data->param_size.

Compute header->payload_size with struct_size(cfg, channel_mapping,
num_channels) so it matches the exact PCM media format payload size.

Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Link: https://patch.msgid.link/20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index edf3837aac98f..eb2c3e3cee3a2 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1142,12 +1142,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 
 	header = p;
 	if (mcfg->fmt == SND_AUDIOCODEC_PCM) {
-		header->data_format = DATA_FORMAT_FIXED_POINT;
-		header->fmt_id =  MEDIA_FMT_ID_PCM;
-		header->payload_size = payload_size - sizeof(*header);
-
 		p = p + sizeof(*header);
 		cfg = p;
+
+		header->data_format = DATA_FORMAT_FIXED_POINT;
+		header->fmt_id = MEDIA_FMT_ID_PCM;
+		header->payload_size = struct_size(cfg, channel_mapping, num_channels);
 		cfg->sample_rate = mcfg->sample_rate;
 		cfg->bit_width = mcfg->bit_width;
 		cfg->alignment = PCM_LSB_ALIGNED;
-- 
2.53.0



