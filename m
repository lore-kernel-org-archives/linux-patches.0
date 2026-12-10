Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913861;
	b=kPTGK+rOJYylfTxDI/ZLqDcQiKgjE0LAr1yfFqqp0vIHI++12VgsdaSVkssYND30ed8C
	 qT1nGVgJlETMkRd2sMPK5e3+NyXAk7mo0Tl9f1gwQxhiHl9clrnYWICHWGOSgGARc6J8x
	 T79Ubqi68KMz+ZJlzFagANzyAvNmSR3TBaKRNOw1WNHUHfVGxpPBWX7X6j/bgYxmUYiO/
	 IiF1fkvtRFEMHgCoSOzXTtti0NzTOr0pRBLpaEtOJvtLJINVF8ap39n5vJN+KF2qVlYbU
	 fA35ootwcaKNrtXJqq/YoteRGQyAQcASzEMPUrTwpNufZXCy4c4LaIc+WkXeLhHiUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zb0KndVHDTIif4iYDIpP+IOFU7XmbciMbdMyyZ4qrh4=;
	b=SEPw//8q1MPAjUtV7rKnHxoc5jpbrp0C88NCsy5G4LGD7CQF0t5QOmYWdUV67srgJLXb
	 GYAXi82XJF+pT8tt8tmpe3k7qi3tFXZo9sfYFctoMNhLZMLiHWL/Nbad1lNXwlNvL71Tw
	 1Ue1RRf2xyGRHpNTYpMVe7hUcH/6CAqvbm3E5XFsD0v2M0QeXQz5Ua6pYz1v5kpD4MLRQ
	 pwM8F0z3zQjcq9O6TknGWo/c7lbvrWUfmdloEXA9jvgG7vh+xlyOY4Rqzj714Z5B0XzcL
	 nuEwlCegRnS7oM3enae8zuTNhRLeLtSCMek3C9EJhzjrAZOnSgN4nPQabGoYizzM9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cZcuJ5eD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB9D606A31D;
	Thu, 10 Dec 2026 14:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cZcuJ5eD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61AD81F0092B;
	Thu, 10 Dec 2026 14:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913860;
	bh=zb0KndVHDTIif4iYDIpP+IOFU7XmbciMbdMyyZ4qrh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cZcuJ5eD9AqkE5x/gSzQUwW5vqf98S/MEsGnNxPMFDM8+yDrx3JkZ3w6T2RfmGwfd
	 ngp6KtSHO70clEFDf/4yV6Kp9s22Qe0IxEtSxbXzon84bJfkcVbOgM4eLKtbCtDCYn
	 a1FbjF+rkDcOX+npQ4BUblUBfSc6fe75w0CygB/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Marc Herrero <marcht@proton.me>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 013/592] ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
Date: Thu, 10 Dec 2026 14:31:24 +0100
Message-ID: <20261210134032.629831843@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Marc Herrero <marcht@proton.me>

[ Upstream commit feb416ba626e95b12fc238587f8fee93cae66c9c ]

SNDRV_PCM_FORMAT_S24_LE carries 24 valid bits in a 32-bit container, but
audioreach_shmem_set_media_format() and audioreach_pcm_set_media_format()
set bits_per_sample = bit_width = 24 in PARAM_ID_MEDIA_FORMAT and
PARAM_ID_PCM_OUTPUT_FORMAT_CFG, which tells the DSP that the samples are
packed 3-byte words.

q6apm-dai advertises S24_LE, so with a topology that allows it on a
playback front end the DSP walks the buffer with the wrong stride. On
QCS6490 (Radxa Dragon Q6A) this crashes the ADSP audio_process:

  PDM: service 'audio_process' crash: 'EX:audio_process:0x2:...'
  q6apm-lpass-dais ...: Failed to start APM port 113
  remoteproc remoteproc0: crash detected in adsp: type fatal error

Use the container size (32) for 24-bit data and keep bit_width = 24,
alignment = PCM_LSB_ALIGNED and q_factor = 23. With this change S24_LE
playback works on the headphone path (codec DMA RX -> LPASS RX macro ->
WCD9385), tested with the back end at S16_LE, S24_LE and S32_LE and at
48, 96 and 192 kHz.

The DSP then reads each 32-bit word as Q23, so S24_LE samples must be
sign-extended into the top byte, as alsa-lib's conversions do.

Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
Cc: stable@vger.kernel.org
Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Marc Herrero <marcht@proton.me>
Link: https://patch.msgid.link/20261116-q6apm-fixes-v2-1-ea89fb43316a@proton.me
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: adapted the context lines because the surrounding code lacks the channel-mapping loop and uses a simple memcpy of the channel map instead ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3f5eed5afce55..edf3837aac98f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1092,7 +1092,12 @@ static int audioreach_pcm_set_media_format(struct q6apm_graph *graph,
 	media_cfg->interleaved = module->interleave_type;
 	media_cfg->num_channels = mcfg->num_channels;
 	media_cfg->q_factor = mcfg->bit_width - 1;
-	media_cfg->bits_per_sample = mcfg->bit_width;
+	/*
+	 * bit_width is the number of valid bits in a sample, bits_per_sample
+	 * the size of the container it is stored in. S24_LE keeps 24 valid
+	 * bits in a 32-bit container, so it is 24/32, not packed 24/24.
+	 */
+	media_cfg->bits_per_sample = mcfg->bit_width == 24 ? 32 : mcfg->bit_width;
 	memcpy(media_cfg->channel_mapping, mcfg->channel_map, mcfg->num_channels);
 
 	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
@@ -1146,7 +1151,8 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 		cfg->sample_rate = mcfg->sample_rate;
 		cfg->bit_width = mcfg->bit_width;
 		cfg->alignment = PCM_LSB_ALIGNED;
-		cfg->bits_per_sample = mcfg->bit_width;
+		/* S24_LE: 24 valid bits in a 32-bit container, see above */
+		cfg->bits_per_sample = mcfg->bit_width == 24 ? 32 : mcfg->bit_width;
 		cfg->q_factor = mcfg->bit_width - 1;
 		cfg->endianness = PCM_LITTLE_ENDIAN;
 		cfg->num_channels = mcfg->num_channels;
-- 
2.53.0



