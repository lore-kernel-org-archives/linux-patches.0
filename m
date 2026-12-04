Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386554;
	b=XtUwj2VI2vU+glvV55z1NCzugatiKJQVFDt+ea7LkyqP7ScGD6Z0iwgyrtaayRspjeM3
	 aK2M5S4SU8hPsBsehivKkHSYr1POukQ9Pfyoz9rMVpK+gVURe9tuXzi3scMa4SHTew3Ye
	 QngrKqDAeNsB7K7UP1t2WSGBLT/GlNdRmKkdmlWyjxsqhob9pHld79kL2xxbbz71Qevin
	 9gmmgjAomaMIFnouyFZSIiTrfSMwl/L9Oe2LRSfhTBkwMmoBR9A38YH7Zg+FKsHFsOtg/
	 wTjq5NX7Hh2Vuh7CG4gBu/gVpB7JiDE58kVeubgBs+BJBX31Nko1rP6/dAh5gsV0XVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yoFp1lJjqLIB2WYxLR17Eu5ZzMXAlxh3rkhftFKhbPE=;
	b=mYHbVrGcrE7r534DN26KBim1Wn2LAYKhi9yqDtU+YudZCp33XJO0mKBCD5qtjrnPecvg
	 zxgQnbheEYuMMZmg2ML+I6451C0jjK4tKS81z1GJWtB5ggDKk82OQDWBy0UsE1dW+AKRF
	 kSpD+x0CvBqKwOtqhgPm9yaQmrPl6Ony8h/blwPv3PfzVodnpkLTcs7U3J20NQ1Glt/uA
	 xPLxWUMgMTMpwqK0313n95ZCdC4hnK6yL2lMhrs6tpHDwspRsU0GZPA5OW8mfrb33PROV
	 Fw+ssdwfIhc0QZ7XJ1u+vwcqLp2GVlIlKugQIdXa9aPg8RGS6ERyYP+yE/2JC9yz4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KJfomHlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E092606A336;
	Fri,  4 Dec 2026 12:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KJfomHlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAC31F00897;
	Fri,  4 Dec 2026 12:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386554;
	bh=yoFp1lJjqLIB2WYxLR17Eu5ZzMXAlxh3rkhftFKhbPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KJfomHlBrivyaobiaklQE0iPfLWqgrs/Ex0n/ORkxh6NquZZrxt/TkIpLzlGiCbgX
	 rYAuvbFUeXgTfg7zeh7BVgQCRQbtjkSd8bSMkGAYAy1k+b0PCpQB7BsusWglG3UKdq
	 jTqf+RIlMPnRiUFzs8Enr4JI2zoIFwr1PCnw2Un4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 1011/1167] ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
Date: Fri,  4 Dec 2026 19:07:18 +0900
Message-ID: <20261204100728.539398407@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

commit 3857bc06e5a40c5ebb62917147375a811f010aa0 upstream.

q6apm_dai_compr_open() allocates a fixed 8 MiB DMA buffer, but
q6apm_dai_compr_set_params() takes the ring size from the fragment size
and count that userspace passes to SNDRV_COMPRESS_SET_PARAMS without
checking it against that buffer. The compress core checks the geometry
against the runtime buffer only for drivers without a copy callback.
q6apm_compr_copy() places each write() at the stream position modulo the
ring size, so a ring larger than the DMA buffer lets write() copy user
data past its end, and after SNDRV_COMPRESS_NEXT_TRACK the copy starts at
the next multiple of the fragment size.

Reject a ring larger than the DMA buffer.

Fixes: c317d148a2b0 ("ASoC: q6dsp: q6apm-dai: Add mmap and copy compress DAI callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Link: https://patch.msgid.link/20261111080624.244291-2-julius@bairaktaris.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -658,6 +658,9 @@ static int q6apm_dai_compr_set_params(st
 	if (!pdata)
 		return -EINVAL;
 
+	if (runtime->buffer_size > prtd->dma_buffer.bytes)
+		return -EINVAL;
+
 	prtd->periods = runtime->fragments;
 	prtd->pcm_count = runtime->fragment_size;
 	prtd->pcm_size = runtime->fragments * runtime->fragment_size;


