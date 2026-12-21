Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869765;
	b=MtRowxA+M7ApRgTEtIJCE8OD/Hn1TfWjVXs3hO4o1Sq6sL1MCKq3NegLSasU/yf2mu1v
	 jq9JEkutHgtiqH3bN/1KDhUncJafN1cT+hkiyP2sR9w43v8KlBzVktFTElNbpHN/T5aNh
	 a4QR9SUtPJveNSMGcxc5xDK/YYYdk0Sv1EnYA1BBGMJii9hKbi6BZ2O4aChx9q300VHSD
	 gUqwm8ONWbgYur1YxCrAbTSwERt4msxyyOeHXnNMMYe6H64oC9+pX/A6akOWO1Yri/k9T
	 VGSb5p6tCDNLIqTSyQiryPFXZHXbyA9l+BvyA1/ZhPLH8su8bVWJ5YEjiv2DdVTsRYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uQnbkR6Cj9f2zxNSQH1qqSALY+jB4InOHLyiE5vreYs=;
	b=Ekn4Z3UjyYm4vLjezceDNowxA/PKqPdmPtEHf7vSgeWk37tCdHnwKfiTha5d2iqxO93N
	 azNQjs/W81LZV3nblHfHGgxwhQvgw9RjdSuSngFTMkqD/EhhdqIwYchJR/DB+JdAz8HGb
	 B+MtDO24wZJ1ysakeGoKDEDnZp2OsMNMsgUF2viKJPisj2cPVXfta/qUzXAo4nD0PH2jK
	 0oKd8KHRU1w+jkQsUXvqnEG7Fmx4tIEXK0OLw0KaaU3nHI7bAjectsgjv7VwhhR3sQZgZ
	 CkkLrX6XdRbsUtBphme1Y/31C7kWKoZ01pj3HR2cDV8Wbvq7plVb0jlLHcGPtjTdWaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEU6Be3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A0B606A31A;
	Mon, 21 Dec 2026 16:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bEU6Be3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8BC21F000DB;
	Mon, 21 Dec 2026 16:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869765;
	bh=uQnbkR6Cj9f2zxNSQH1qqSALY+jB4InOHLyiE5vreYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bEU6Be3XKjWk4lgsnLPTT+dbfzaE9fKwGGivPJRnlquUkZa5x0xidptf6S0ewM5vA
	 s4zrGX1/u+oLo8Cnf8Y6GKxtQVsI+yZz0GQU+pmeNAe6nZMqETd4LhrtawC+8K8NNF
	 4S+c3HSNqW+9wav7WdLg/KzEv0GvoSnOApt8R5ls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Xuanlin Chen <hanbings@hanbings.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 165/336] LoongArch: Fix off-by-one in bt_address() exception vector check
Date: Mon, 21 Dec 2026 16:51:46 +0100
Message-ID: <20261221155107.175414568@linuxfoundation.org>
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

From: Xuanlin Chen <hanbings@hanbings.io>

commit 354d3d22ef20cff185df5bba7063a4408ea16ddb upstream.

EXCCODE_INT_END names the last valid interrupt exception code, not an
exclusive upper bound. Since INT_AVEC is 14:

    EXCCODE_INT_NUM = INT_AVEC + 1 = 15
    EXCCODE_INT_END = EXCCODE_INT_START + EXCCODE_INT_NUM - 1 = 78

trap_init() installs handle_vint for vectors 64 through 78 inclusive,
and the switch in bt_address() also maps types up to EXCCODE_INT_END
inclusive. But the range check uses:

    ra < eentry + EXCCODE_INT_END * VECSIZE

which stops at the start of vector 78, so an address in the last
interrupt vector is never translated.  For example, eentry + 78 *
VECSIZE + 0x154 is rejected instead of being mapped to handle_vint +
0x154.

The off-by-one has existed since the ORC unwinder was added; at that
time EXCCODE_INT_END was 77, so vector 77 was excluded.  After AVEC
support made vector 78 the last interrupt vector, vector 78 is the one
that is excluded. Before commit 4cd641a79e69270a06 ("LoongArch: Remove
unnecessary checks for ORC unwinder"), this silently ended the unwind.
Since that commit, bt_address() returns 0 and unwind_next_frame() logs:

    cannot find unwind pc at ...

Cc: stable@vger.kernel.org
Fixes: cb8a2ef0848c ("LoongArch: Add ORC stack unwinder support")
Reviewed-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Signed-off-by: Xuanlin Chen <hanbings@hanbings.io>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/unwind_orc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/loongarch/kernel/unwind_orc.c
+++ b/arch/loongarch/kernel/unwind_orc.c
@@ -374,7 +374,7 @@ static inline unsigned long bt_address(u
 	}
 #endif
 
-	if (ra >= eentry && ra < eentry +  EXCCODE_INT_END * VECSIZE) {
+	if (ra >= eentry && ra < eentry + (EXCCODE_INT_END + 1) * VECSIZE) {
 		unsigned long func;
 		unsigned long type = (ra - eentry) / VECSIZE;
 		unsigned long offset = (ra - eentry) % VECSIZE;


