Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917116;
	b=MaaWli/5knvoPAIoP1XA1VFReGkvUuigLLBz6K1Lyh7N4ld8NkTjcsnHILQv+iwxEXiJ
	 OSW+kj/sFkcbbFUPUp4osimw9BhZUCEbDdvnGb/6f2k1v66TCSWbjIh3YmwcV8o4g3TWC
	 dLGn+HV7DN+CV/6ailVR3Y7ee0nsuP7yfofoH0LEZkv1/fm4g9XBcVJsaTJrPVbEXk6q9
	 UhLCKt77dyiKSIn8Ke6m93zeBi6KoaAKAHmLHQy7otXNflz9wKjkg2HuGQK+5QlR3ZMOF
	 mcWn50F2r7PJyQVnC5AS7Rl/o09Dffs6YaNEKdwPpODFhWRBOoFd9BAUteT9d007M6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wJ60YxDwgzcSB7ltY8VEH+7QCoGLp91O917tIY5KJmM=;
	b=umHnkH4Azw39+PQaU9MVCmGQbmZvRrHvKJD+ll9gRXPCYAw3mWNojhk1fUybPoBk9TOU
	 bSQhWwxblGHv9FAQL63uZb5anjzh2ydtGZeH8tHxb5ml9QhLdVXgFI1N0zKvAWRNn8dNc
	 M2+7zPVaRti2gHCJXryIGmJx56BCLkjK4IqzTg40kSpofikJGZvUm4CpWppdFC5ds666V
	 rlC0ykmyLWrUeXF5yNFyBATEbvuWy/BG2tBbkfBwGkaZcSAyjjT5iyjs8/eFF/MeX0ncs
	 wSGM0Th7NJRfwNe9Y4nSqWiZxvj2PDbCS/HZ4IPhWWo9xafvRY99Yi+CelGXgmbNaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1S2MprWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E7F606A31A;
	Thu, 10 Dec 2026 15:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1S2MprWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323391F0092B;
	Thu, 10 Dec 2026 15:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917116;
	bh=wJ60YxDwgzcSB7ltY8VEH+7QCoGLp91O917tIY5KJmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1S2MprWLKpPzzdcViDzloEhpxUEZnmnzrRNEEKaKUdw933S4XrtDbwd0v9Ts/+cfZ
	 /82+/ubCrUCXh5DOVeCCqIrnwVDuoIHenXo2UNOtMpotyrqku6Q0/jaRKhFsvHYhzC
	 nIxdtmMVCQMqTOxNROZnJ0cnCgw2ny/WQfzV2k14=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.1 117/443] ASoC: nau8822: reprogram PLL after it has been disabled
Date: Thu, 10 Dec 2026 14:35:20 +0100
Message-ID: <20261210134023.138705908@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Matheus Barbosa <matheus.barbosa@toradex.com>

commit 390cdd61a94732e60f69b435306898baa17f156e upstream.

A playback started within the DAPM power-down delay fails with
"aplay: pcm_write:2191: write error: Input/output error" when the codec
is clock provider and its clock comes from the PLL.

Setting the sysclk to 0 on stream shutdown disables the PLL but keeps
the cached PLL frequencies, so on the next stream nau8822_set_pll()
returns early and never enables the PLL again. Within the delay, DAPM
still considers the "PLL" supply widget powered and does not set PLL_EN
either.

A playback started after the delay (5 seconds by default) works because
DAPM has powered down the "PLL" supply widget, and powering it up again
for the next stream sets PLL_EN. The PLL registers still hold valid
values, so the early return is harmless in that case.

Clear the cached frequencies when disabling the PLL.

Fixes: 3ae190edc5f6 ("ASoC: nau8822: Don't reconfigure PLL to the same values")
Cc: stable@vger.kernel.org
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
Link: https://patch.msgid.link/20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/codecs/nau8822.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -737,6 +737,8 @@ static int nau8822_set_pll(struct snd_so
 		dev_dbg(component->dev, "PLL disabled\n");
 		snd_soc_component_update_bits(component,
 			NAU8822_REG_POWER_MANAGEMENT_1, NAU8822_PLL_EN_MASK, NAU8822_PLL_OFF);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 


