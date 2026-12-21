Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869513;
	b=miKL/Ug25dRU4zKXu2UDAXAluDE08gjl7IX/Yz0ckwIZPeotOAzCADEnMyKPzac4NLx0
	 uFLLfg5aXwIX6hzbAR11C7erolkR1xZ111VhJuAxF7erDX49qo+SSm7hLr5qwijsQsBZf
	 jPTmSA/s5nS2dTnH27Lf0W4ME8pv39rElcumdsvQcJ1uifAVYSuMO3zKcSRXvqUP0Wvvq
	 82Bmw91fLc7qsEj8yQDuqwZOdY1DD46rGMCK1mqfFi/4CJvDJfljOGeyWHf55TGscxp1E
	 wjeIT/u8wTFd3q+t8CJR4/50LF/AiOAvpAjXu37mODxZ39x6ndv7u5AMGQMYnYVrgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d4Aud5AjGHp2es94F3+RZCchfxJVSNa3PNvZTgtjBK0=;
	b=zuOwMQNzDh8i4UT3E9f4vCWHbZq+jewop8MSDbp8J0YOPrg4+wYewa5BpBn6Rvz3q6Qz
	 53Sk06g/q43849CjzkRLwoZQ0hndwbqzUdxcD9nrfnsXvCFKgrYE1Q8n1gbqAd7H/VuQB
	 Uk8ejkSC8QDT2ZcXSiiBc6JvI9MKwwV/ZxzRdo0X4PWOEOKQ7RWkOhv7x0oi6/Gz7FL8o
	 L8soXIdq6lv9RdUeGLf4qOVh80kRdJ/f2cbrA8Bm6bpptN43z401jBa0Jtlt8o54y0qh4
	 NdgpxNrucs3kqtXzt8/b42j9z1gwE3jO70kJPHva10WgJE7epbNnw5FQHT70wnA5rGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DIZ/cy5E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7060B606A31A;
	Mon, 21 Dec 2026 16:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DIZ/cy5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D1C1F000E4;
	Mon, 21 Dec 2026 16:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869513;
	bh=d4Aud5AjGHp2es94F3+RZCchfxJVSNa3PNvZTgtjBK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIZ/cy5ElxdPQ7KJyuFBUuH4V4W382jgcvPGqECk5TtZK0/m54BSoaIxmvWa0995+
	 u1/bbvWScljagCfNw0s0pDgytAosbJSKWMPZ+YyHGSzTZQBTWSKD48nHULAnGB1bYm
	 rACXnmIAsq8WCvvzNIi6oLYhvc2G/jthDSyMW8Ng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.18 065/336] s390/dis: Mark insn_length() __always_inline
Date: Mon, 21 Dec 2026 16:50:06 +0100
Message-ID: <20261221155104.838068866@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

commit 5db7715ccefe8639a631f19c795f0cdc833261e6 upstream.

insn_length() is used during kprobes single stepping. To avoid
recursion, mark it __always_inline.

Fixes: a882b3b0676f ("s390/kprobes: use insn_length helper function")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/include/asm/dis.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }


