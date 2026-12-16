Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436677;
	b=3+Y3R2QJT1ICc6xd2zYGqzTQGvuiVa+DJIag0q94GVc4aE460o+XQqA7b9IkeXhBkIRc
	 bbJ/oI6unZTRBnKev8Vwb/2IOalxcYq8BQWmaA0o69B1TTJFVkJvBwAfJ2ck68bQ62yJL
	 8R1U4bRA9S6N5QW+mP3xNwzahAywBtptMwanpI4fi0PXIwnYhLpuaNxfFGaWNsvig0JL8
	 KwP4hDkCB1vBuVHXMpthX1L2s5yb/dQebogaVMUqoszAGMKQ5mDYW9BWRYomPzhafGUWc
	 DdGQFQA85tkotUFCTvgX9cq2Vmv2qUOw2q3PO/KlazvZLXtLO8mbgEqoSJ2BV2BnRfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2+hCVkhHhAzinBxZfGkWzA2SRkeC2MVCxcSRiX5kfg=;
	b=W8PrQiTsNwRhaXTHHWO8Tdva3sSfsrZDKkOvfIVcoa+7UxDQgCwPs45wNWz3PHeHDSxt
	 i06XNFX6mAZbuoiuO/Dt1x4LIHFAMkFYsoa0Gqpm3u5YsoUhGCTKfCCwH2uO7Ihnwa83O
	 7brNRFT64Ufw321saBoXSCijOAHmhIgdTnrORzOsSOtLkMD2NEW1vxz4pCSnuK+UOowZE
	 jphN8QEA4yFOCh+ujf9Ax5OqvzAJIldRn+by4lb8Ox9AQC8SaAh8o34CGhanCKw18fOCy
	 epjXejimPO101PR1DbhEPymQhuVZw2E0+NbqxVdjG1de3Z0ConhuTORwdeyyRxtD8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pUM5QRQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C606606A321;
	Wed, 16 Dec 2026 15:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1pUM5QRQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F7EF1F01562;
	Wed, 16 Dec 2026 15:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436677;
	bh=c2+hCVkhHhAzinBxZfGkWzA2SRkeC2MVCxcSRiX5kfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1pUM5QRQwVQPd0+U464Eo9fHnGA69mL4GhrPPt/E6NZ4eGKGKUJrLE9VrwfGSDPoW
	 hUki8qprCQm+zzJJXpyXKS/BFq59rj1XJpnF6W1JyxGITVRiV4XiGyK6U6UmQKu1Zz
	 7SK2wcAp+lEWozqoI1sWhvxiWg+yjdsBa4g6OP1U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Yunxiang <xyx2021@mail.ustc.edu.cn>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sun Jian <sun.jian.kdev@gmail.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 008/986] bpf: Reject non-negative offsets in stack_slot_obj_get_spi()
Date: Wed, 16 Dec 2026 15:37:47 +0100
Message-ID: <20261216145329.571991819@linuxfoundation.org>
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

From: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>

commit 79a9172f3ab4ad8392c5e5c8944b9b7710ade620 upstream.

bpf_get_spi() computes (-off - 1) / BPF_REG_SIZE using C division,
which truncates toward zero. For off == 0, this produces spi 0, the
same index used by the valid stack slot at fp-8.

stack_slot_obj_get_spi() currently checks alignment and the resulting
spi bounds, but does not reject the non-negative offset itself. It can
therefore validate a PTR_TO_STACK register holding fp+0 against an
iterator stored at fp-8 even though the runtime receives the actual fp+0
pointer. An effectful iterator kfunc can then interpret memory outside
the BPF stack as iterator state.

Reject non-negative offsets before converting the offset to an spi. All
valid stack objects begin at a negative offset from the frame pointer.

Fixes: 06accc8779c1 ("bpf: add support for open-coded iterator loops")
Signed-off-by: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Reviewed-by: Sun Jian <sun.jian.kdev@gmail.com>
Link: https://lore.kernel.org/bpf/20260920210423.345636-2-xyx2021@mail.ustc.edu.cn
[ adapted to 6.18.y: context only, off already includes reg->off here ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 77ea753482b36..7fccaf8bbcdfc 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -683,7 +683,7 @@ static int stack_slot_obj_get_spi(struct bpf_verifier_env *env, struct bpf_reg_s
 	}
 
 	off = reg->off + reg->var_off.value;
-	if (off % BPF_REG_SIZE) {
+	if (off >= 0 || off % BPF_REG_SIZE) {
 		verbose(env, "cannot pass in %s at an offset=%d\n", obj_kind, off);
 		return -EINVAL;
 	}
-- 
2.53.0



