Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389240;
	b=l6pWmI+HxofZ51CDYp0vNfKQWZQTouySY5GVJuU6aZPCyMOroOce7/9IQx/EFa8OCGjB
	 2G8EIPqloKvJ7utXMl6sDbXdkKzg2Du83iJbMtCywnsUfjHgCERtYCsRAVMWQzQSmiDOl
	 w9olkRFvCSroZWB28cEdJOT878jqRupHtIlSdMqnur8GD0Hsmx11iOW97rwSI81hpTvRk
	 T532JcXzfVsdyMuNROhCH+83eODPZwxVHmSWV+rV3B6xf6OmBhpJJ4OEdFcpHmm+bPLpd
	 gaL57iVGi0I7o7tp6B1f4G3Gf4cMYcdSDYELYNZYkO2fgU5IO90RPbnEqTMwJQTz3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=juB9O2nOPvZYU6O2cZjFX79uh/+XXHA2vOADeidVGJQ=;
	b=TXrCeBPkLZUoi/sCfrAeXQ/n7IdCCizHTzorqNmLnnpePdf0ByMgWFaN4hP9UQUVNvHc
	 SsdgdHltqkL767QHY1dkMQCU0KljCZ9XAWYrqgry9Cgox5EOaj6CDvrrN+gZGc0qh/AsN
	 NxHHDReOGD04/y8zw4LAlOJY+OrSSdNi3VFHv5qNG54SQKmTCLt2JOL87ZzYCiGOb627U
	 NG7SIfnZrXkf35hP3r8uDUvIesy6G1XqalpMX+j98hTUL7JzyuZQ3wfMK/bSyC86OkyEY
	 aFnKMK2453kaxbVbYaSZ5WVJPzWuaypo2TZYIDGHO1Uhdj4fSj6hyk2Fs7TeMfBQWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbMQ9LuI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C00606A322;
	Fri,  4 Dec 2026 13:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbMQ9LuI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F93D1F000C2;
	Fri,  4 Dec 2026 13:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389239;
	bh=juB9O2nOPvZYU6O2cZjFX79uh/+XXHA2vOADeidVGJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HbMQ9LuIlh39OFZfI33mG4uM4pueuq5cmgsa/fKPgpdYVlKdym/lRuXHUyj0HDhRw
	 EuI5u6W2OulbRo0riifDRXwLnhInYiybgXW4tOOPQ2pw6xV0Y+zLPWPKXM9iQ+I0+N
	 cdIxvgSuLfLMSSpJ7pyBscu4/joLz2jIY85X1xO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.1 0916/1059] ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer
Date: Fri,  4 Dec 2026 19:07:27 +0900
Message-ID: <20261204100707.749291339@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Julius Bairaktaris <julius@bairaktaris.de>

commit 4c15e549b7ad03183d10826da91e9ddc207a02cd upstream.

q6asm_dai_compr_open() allocates a fixed 8 MiB DMA buffer, but
q6asm_dai_compr_set_params() takes the ring size from the fragment size
and count that userspace passes to SNDRV_COMPRESS_SET_PARAMS without
checking it against that buffer. The compress core checks the geometry
against the runtime buffer only for drivers without a copy callback.
q6asm_compr_copy() places each write() at the stream position modulo the
ring size, so a ring larger than the DMA buffer lets write() copy user
data past its end, and after SNDRV_COMPRESS_NEXT_TRACK the copy starts at
the next multiple of the fragment size.

Reject a ring larger than the DMA buffer.

Fixes: a08cd56a4524 ("ASoC: q6asm-dai: add support to copy callback")
Cc: stable@vger.kernel.org
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/20261111080624.244291-3-julius@bairaktaris.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -895,6 +895,9 @@ static int q6asm_dai_compr_set_params(st
 		return -EINVAL;
 	}
 
+	if (runtime->buffer_size > prtd->dma_buffer.bytes)
+		return -EINVAL;
+
 	prtd->periods = runtime->fragments;
 	prtd->pcm_count = runtime->fragment_size;
 	prtd->pcm_size = runtime->fragments * runtime->fragment_size;


