Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915401;
	b=y7dqSJq6ha3LSNUGZvNTXU+knzjuHQpW7IRB1jSidXbZ4Jr6RE7LWQzRvekaHMF78ja3
	 7O3eHaVJkbrOdYhM8dkzHdblBEnLO4dpo3PrbqxX7es4Pq7hSYFBbrI9V7AXsJ/H1TD6g
	 Z4iNIyZZzVy31JBvv+6szB0t6KmLAtonBTksxw+VU+Ehv30cvOUfFjTRjjHJfO93peGAM
	 Go4StGvSb7KOiGDecQ+YBN33teiBC1xt3Iac3p41UR2wsIZoM7H2Zn1HCGl//GO9S47Zi
	 Kvd8B6sl2fKe+Quaz81A+//6EVfC74f5lmtHnKJCECCsd+s7HPSfh9UVElHYVIdZfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UKGR7zGBB0r+7ypmDnvBAxzQcw8w9kXR4uD1aILrHm4=;
	b=TWoWbWdawSWZMm+AqCWGOHDgPcosHNexGPqYJyNfydXGT40wDAyD96VkyvGC9tdE1eAQ
	 J7SEVeZFW5KPmqGIdzpMsJhUDzGOtW2WsrOn4LNlqeuj/28VZdNcknqIH8IBoabB6F3ox
	 +B6sEJlI0QDWc1DOwnDzU3N10GhYJVHLyfm9wm+7q7oscrAzdMj3DPlbK/eqPIDzK7hWR
	 +y2/W2bk1PUJRayVZyjLPaNh47eey0YHCXznqnpuiANwnO7pMYmdnniQ7qj/zThqIC/FL
	 w7ypq2YqPGjPCilKxbick8W1AMmlKPBNNqz49EAtgPc/ryeiiuiq2I7f+7DB4qf9j+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEMK4k2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BF0606A331;
	Thu, 10 Dec 2026 15:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEMK4k2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EEA11F0092B;
	Thu, 10 Dec 2026 15:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915400;
	bh=UKGR7zGBB0r+7ypmDnvBAxzQcw8w9kXR4uD1aILrHm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bEMK4k2NUlnw/88iGROTih1rjUqnahi2aP8jPGFKJrMbos4HXoUCiQJfpHTd/hLM+
	 9e2oFRlgFvxujeIQihl5j/JxRK3q+x1gO9jJMkGbe7XEFnpHWughSmdYtKR4xVCcOw
	 JOFrm9qD54SyW0GRI9tPbPB4boX967vjRia9wHXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Marc Herrero <marcht@proton.me>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 010/502] ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
Date: Thu, 10 Dec 2026 14:32:38 +0100
Message-ID: <20261210134023.390470669@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Adjusted the first hunk's context because this tree has an older num_channels == 1/2 channel-mapping block instead of the physical-to-logical channel map loop; the two bits_per_sample edits are identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3eab43e9efb32..3a61961191f2c 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1088,7 +1088,12 @@ static int audioreach_pcm_set_media_format(struct q6apm_graph *graph,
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
 
 	if (num_channels == 1) {
 		media_cfg->channel_mapping[0] = PCM_CHANNEL_L;
@@ -1149,7 +1154,8 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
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



