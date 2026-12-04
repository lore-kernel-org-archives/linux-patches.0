Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386556;
	b=pe8KfyRPKtninUSRvX6XKqJYhLbGIHVQlsn+ZSbwJH+PibhuDzFGJmQmkP/E4BXSbMf6
	 NudVHO2OPNB1Tblo2IAkNYG/X+dxqYTrfrVgN/z2HUgqARRopQZ2xxT0sPcGMhZG9NjHp
	 e/gDIKDua53RhI/MHY/VpkdkY7X2n/1MyFuZP1VtQk2GfuLvFyO+o3mxlW4+pGj6YzPPD
	 srPPKHBtx5ODxbD0zMcu41BnM2XPuGWFxm7CAe8G2PEoaTwz9XvmnnEOYShFOBo7A7U2z
	 vTNVPilCRy66Cml/Xvjgalo/+Xwbat5qUDWFN5HOtMmlBEKJT6H+y9Z5/wV/f5u43bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fiSkH1X4Ja8yqyMKLN3oGQgX9T1QzeaxB5fxeQR3sYc=;
	b=txfT0YGfY8fcyMLrATDrZHGtlC334wyBioELeuIOYOciLY4rX30yKXVtt7pXg/5VLydu
	 yakjZ3xY4g55V6AwTBcqtgdPOR5LQSs2EHCLGbCVW8LsjfIomH+obgpnEvQb2mg3Q5FZG
	 TepQgko+iWpUvCaY+COg9q56x/m/uwfLC+2cRX+JDe16obssB9dtWTX33PX/URHL9wHk6
	 h+sGRDga13qHmvuq9aOAVzgfLTKitGnaznhT/EaNWn8CB3Ce+5fWMvjdfGWTQsRsQnNjJ
	 lBdFORydmYA3MTehGeVpAfQkg80nNnAyEav38JcLk1AsMj95jFtdJlUKYavcTnUmIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2Z90zC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFD8606A322;
	Fri,  4 Dec 2026 12:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2Z90zC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1971F000C2;
	Fri,  4 Dec 2026 12:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386556;
	bh=fiSkH1X4Ja8yqyMKLN3oGQgX9T1QzeaxB5fxeQR3sYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2Z90zC9A3u0zjQNqF47jPn6Ma+AYCqgamG0VPsoJRiZ7wvWDBVTKleJvPVX87Lr1
	 Vv1sttAAkZKwIdVgEzbiV+bf9e5c+gUNQ8DRxW/TVHslI5lx+Zro1ZU2SNrK4Ny+TL
	 zq4pRFR5RfcLkU79ZN1408eR2A3Ys08EI3w8eJ7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 1012/1167] ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer
Date: Fri,  4 Dec 2026 19:07:19 +0900
Message-ID: <20261204100728.564628256@linuxfoundation.org>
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


