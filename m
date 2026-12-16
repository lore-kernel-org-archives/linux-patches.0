Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442640;
	b=zHkG+i6KO97J5rsjBdloQjPmin7l3jihFeMFqeF09bdayL00T86SqYycmMeCQiI7JFiZ
	 rJQXKN2nZ6qtzhRbhrnxrz0tOo7yB2V+hYRwuDBIugEfF2DgCRdS5bFapWMOx/l8Ebia/
	 y+7/Riucuhmi35VEoErkQPF5NSXEh2HKj0BkFMh7nZBlW2brcICPy0fGm2rVTHhD/UZNF
	 Q9JwIegO5SfgVlT/698HAtY2CXJ2uJXG4q4PsZzgnAxiS7JWYW03qD4jC6TCsjRo1kQ2b
	 D2koeEfxfTy9bOvsmo0CCmRP1qpS5V4x8k6W+FuTQrdarP6v2Qo01WEYutRFAdMXifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+iFHhzDTciITqGrKehCofThGrugE5pesLyZrXXshGM=;
	b=1XtnOkBLoZ2lzuWZ0l/YFB+QqgE0co949TBm6ohH9Dw196gqHlm640QOyRq4seX5PqZo
	 7lov7js4tGPzGUiaTOgA6PQbQWf5QTOCeL712/G+eE2YjyW/S6vCp4bJJASb1z7wBuC7v
	 aMEb15hYRj3dwY1V33qDrV5BsHukcAiFwGVbSrtvNeneA7EwXqUa+n7MaoPiExKqhjgOr
	 VRd1PxNBg9WhJ3JnC4zkSwGw4BNJKGKzwmYs8cWBE69+ltBIMgBaAUll1Mz/owSWsLJU7
	 wJn3Cuz/5xrCLTvKv8vRwPLSGlmb0d8Nv6CP/jymWApsMmSDRRhQ2gdTrdLJ+MrfFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKb5LgDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38DE606A321;
	Wed, 16 Dec 2026 17:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKb5LgDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0299A1F01566;
	Wed, 16 Dec 2026 17:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442640;
	bh=p+iFHhzDTciITqGrKehCofThGrugE5pesLyZrXXshGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKb5LgDL28kA79xr2UpgIsJS3oPtc+dy81aVBBilNsAh45OM5WwvsGTU8TQu0gMzF
	 TAUVcHxOoV2RfIfuEh/7Si2fSy5m1HuRVGB8OdnPNadCSZu6oWaCQc0XpqSVepk7BA
	 mJXTzAK8DdogWz4pxsZoNFYYWDDqObCWd7bywrvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 107/631] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
Date: Wed, 16 Dec 2026 15:44:43 +0100
Message-ID: <20261216145256.925360855@linuxfoundation.org>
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
index 3a61961191f2c..e85ad958eb2f5 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1145,12 +1145,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 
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



