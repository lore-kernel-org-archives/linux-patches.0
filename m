Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868844;
	b=oWlwEgq79FZ5MRPr7aCB3gA6tUyoAyksy04SCzo5o5MjMtmT8jGgbN8Q2vaGcj9ejm7t
	 sSlk3Sm0EUqnjT9TLDFfgx2kORm1fE89+eBhJ+jverkyY05wZXhKEs2Yknc8CdY8bxf3Q
	 kjeAh/N4Z0n9Ql74xIOEoOPWWq3vAb55LXyuCaIk73pZg6vqEyjYTdsM6Uc8lGHplHqNA
	 tC/M/rFHe4lZFrxAkmU3yo+lmxp8FZ4mqdPKXrHErNuEaRMVWLDtncEklVVviJJJlrd9b
	 k05LR+4EwjZDeV30F56yToFAXGPrfj5iIikA1b6+Eqyj07eLr8GextOXyfjPtUpf8dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=whppVqHr27O+Y51RGQanKiT5e7stjwm+O2N4X6UyIbc=;
	b=vpAr6OSoivKNexegTD9DYuNX5nSAzYJRZbza3Ax7HTTuVHWJl0QpMK88ccH2JBf055QS
	 jTuO7CSaWOQ1BRQxq8mAnFCM4YOOsXhlv0BLCYYEW0JlqTlgN/AdKalDFdQxgv1ZLB4gp
	 OcqtU5pXM/MHxOvRlwzA2gONjwYd6mOMrXSS5PNv/txVL0hg0Xf2djqiYCZu+2gIG01pF
	 8enhnCvoY4v6OpkEkps7Q5QxmSmsbsZjF7L5+3GBBN+oPhXNie05KkzDrmLA63teuyQ0n
	 mAvMTngzZM/1FtBSM+t6fmzXlZ/FD57vYsljHvc2gWqRq1PcNyrTwnfJRsXM6BdYLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9yF631a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECA6606A31A;
	Mon, 21 Dec 2026 16:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9yF631a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A14A1F000D9;
	Mon, 21 Dec 2026 16:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868843;
	bh=whppVqHr27O+Y51RGQanKiT5e7stjwm+O2N4X6UyIbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9yF631at1iaKIOqUdYhr/dTEExDdjttAx1rpV9uqh9WQFdgeU63pfKvtzka3jCxp
	 ZsLKd1eluRhkY1TxEHWmSQN9Wi/4Ve7TvnFKtx1A6TVBKqwQCYwBdaE82e41phrqrC
	 QPfDWVGo0HEeja30BBCNJbSofK8/sQIjxqi2RqXs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Xuanlin Chen <hanbings@hanbings.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 158/359] LoongArch: Fix off-by-one in bt_address() exception vector check
Date: Mon, 21 Dec 2026 16:50:58 +0100
Message-ID: <20261221155109.747601280@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -366,7 +366,7 @@ static inline unsigned long bt_address(u
 	}
 #endif
 
-	if (ra >= eentry && ra < eentry +  EXCCODE_INT_END * VECSIZE) {
+	if (ra >= eentry && ra < eentry + (EXCCODE_INT_END + 1) * VECSIZE) {
 		unsigned long func;
 		unsigned long type = (ra - eentry) / VECSIZE;
 		unsigned long offset = (ra - eentry) % VECSIZE;


