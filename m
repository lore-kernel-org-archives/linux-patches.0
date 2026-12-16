Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433119;
	b=N3s9HPOPar85dD3erQFi9FubFqc1uKpMvHezs53aTgmLf/hkL5BmTZsudyForbKsdZK/
	 Jdry3dHZ3MTVUbt5hk4+F/r0caiNBofAtK2bBmM5WajaPWDnaBLJcetifQTUlEXC813vd
	 rZciAycuwiKgBJ2Qs1rSTOmwYEv7JtZcK7LzDrO8tb+v2ArPXi5WYAd+n9d+iiBs6/8Xo
	 qnB7C9S/hX55rGlmAdjxoCssO+KK7HCzCY98C/7fzo5rBpCCLey2RpBdN7yo2dXN7FYvi
	 QFXy/fPKXdCU3lo1C4bBXJDFGsWaySrw4DG4O1Ys1CTLwo4wioV7LLa9JJUp3rswAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XSTBTyTaOKkEfnjihgfDhug49F4gk+y7sIZuNnMqRkk=;
	b=XWWrNOY1SxRUv0JlElX6oJOvCGvRAcsTxwBmPO/rZplbPbpo69tAOo7XXDMXMKZfCyFJ
	 ioE6PUKEhJapW7XwkE9SUjr/l7I+fUy0u71f/lXcFcgCa8Yesnh9pD+xgtFkSIJNYt1js
	 IRLB0dquV2URwZLWaijMrLMw4b9g0SRhC/vyUunpyf0JOHcawYdHICFfBT1c8ripy4b4E
	 RrkegPVu3Gf/Brw1fpBdoeMbOzL71Em8xbhjQEibBzM1JIwIdDOtIdbYHh3ZOd4HtCKiT
	 qQTzNqmww0eIO7hD51FRoV9MdqaXP6DMsGR2FE9B5S+aQZBUEJUEo/ZU62D/z6e+ntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BYVZeYS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55641606A31D;
	Wed, 16 Dec 2026 14:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BYVZeYS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF9C1F01562;
	Wed, 16 Dec 2026 14:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433118;
	bh=XSTBTyTaOKkEfnjihgfDhug49F4gk+y7sIZuNnMqRkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BYVZeYS8VXkAMVITvpqXFtygVH0kqD7rlFBabGQYme6hiFlSLYawOUKBOh3K8Qisf
	 RtyBB9CO4/5aBVelhpfZE4KW2wh1KjjX3DxQJveVDc9SsFFFP81q0cyiBWIRio5bpQ
	 ADKp3siXO++3+rdZR990IJPVONZYyThi8+VHAMzA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0092/1124] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
Date: Wed, 16 Dec 2026 15:37:13 +0100
Message-ID: <20261216145344.940804411@linuxfoundation.org>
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
index b9fc584d7b8d9..c498e6aa06676 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1300,12 +1300,12 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 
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



