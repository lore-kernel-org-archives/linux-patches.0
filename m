Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437887;
	b=x2G8cm+a+s2ZczN42cy4mfQGsy4gA7hMTjrP2wCS+TVyCBmZvH29y+H7i9h0FssgbPIA
	 F6E9wgvCu52I/2zK6komHhnZxXnMI8PLr0fBlzAp1Z7P+As3YaHBr2MhhKB3U6Gm7MYGv
	 km4ji/9DAjhx5bCPJUkMV7VCCz+xZeALrsrvnoi5L6kplw24YaVmxSxyw2pkYltIYYCBZ
	 s6CwUiUeZZFpHQiIs2uovMfooDIZXibRdqh5mEsKX0MGwKB1oXQ8yFt8CWdDwWHCnKpPY
	 VO7jidbEHn2niHixtDOa5Aw0uVvDsIJklWYIddsDgddTSjXknnwUfcB/WsVm3evsIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ibj6fPMDDwWNKk6loeXcdicmrCIzkVB3sH2ienXBSMY=;
	b=4cEJznNEQWvsjmdhb+mPyk2glfwoCfxwcyaJWbGRz1sgfEL5ZYIrbl/5bgbajfoIX/MT
	 RJBmweHHK+y8H6wMN/zcBwcOWSGjdZlljBR6SjNrRuZq3DwMOnNXtGKZWsUPzY6SbW4IX
	 KsVwYN8hba4gjffveXSOc1heIf4orqsN+879xuR8U0pfW1myfEz+4gTBZhl9X3Y3XOtb/
	 VmoGjljy79ysiIGjRgZ+Lq0O+7AlY50EF2fVyra8F8J9ZWtCn5FlpiJBFFIPbyREw1o5N
	 J1ODAZqrN+eEcUfvG8YdMrCdmwHIhHTEO4KmPA4K6oU4Dw/Vkc6fPCASoL5oqhpNYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wEIUGW+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA72606A321;
	Wed, 16 Dec 2026 16:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wEIUGW+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DA61F00936;
	Wed, 16 Dec 2026 16:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437886;
	bh=Ibj6fPMDDwWNKk6loeXcdicmrCIzkVB3sH2ienXBSMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wEIUGW+0m5VC6HbZahGUewznhbk4MlMTW8WTrKstDH0oWOJwNjCcczhlhm2cAmIuD
	 tON3gfwdDsOs9JdBiU3iBoRJeF1N//zedSj5awK+ca1w762Q1qLQZXQMVmYb5sheMD
	 QuRLu+JvKRzaeHJcLxB0cRlw9fFi0vzHesr9hkZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 107/986] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
Date: Wed, 16 Dec 2026 15:39:26 +0100
Message-ID: <20261216145332.189016688@linuxfoundation.org>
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
index 8c15856543ad0..c5cf20783a023 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1193,12 +1193,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 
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



