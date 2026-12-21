Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868869;
	b=oAaa3eYbYM8oPtc/uGUURrrZmIG99w5G33FabuYH6EyfIqJwvtCB+WVNv6PlTyALQPQd
	 5sr+MRv4jPBgl+sjgASMWopLmNeu2SLSnv/27/1tJHCkvHVL+NF6nX82Duo8v1DhJ/JBG
	 QnPCRymGxG/KpzmNVxvtF39hwsoJk+7dm73LcHVZgPDjvo3m9WTdPjkp3lHYDv3cpsmYE
	 D4cXZR0G6PCLK3W5n6kbKTHLzzZO1tBuU/Qh8BS4OsIQQXMA98cqn6H1au/dLbfhK2fCF
	 Cqky6V/tzJekZKY+jdBvesXCoZ5vAFvWjEyk9kF6a10/tAMrkTSAzZ1YbgjqF5833sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y7oJNuywtTAhAZBLzLASUjFWpw0bqEzGd6jECATlg0A=;
	b=2vda8QAj/d1EVGpTB8cXWsqtbGqVpSnpgaN2QY0lD5gBboWPBJVOIJ67A4SpDWM+iW0e
	 HWLvys2QFKAkHiL327QYyG8AoJQbT6WR39etS1Icg9tIbMgqUoT+YofAN9mRYisK/cWJ0
	 hUiJnh9Wb2FrUjGluMMoryuR7olVtaE3jGYmI4LWpolSfD3oQT30jjOwrxlet55FlUeIZ
	 CBluiQB3Tf4u+mSPnGrvgGFN0xBhhqWmx2lyf0D5d1LdgqDaQR0nYUS5hAnnUfJ7SVNCV
	 c740a0xwSv6BuFPmTvdOAoWwn0jgYaig+bn95tEU5rTke3VMxkchDlTG5zsZL688omA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0KrbQpgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D3606A31A;
	Mon, 21 Dec 2026 16:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0KrbQpgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565EA1F000D9;
	Mon, 21 Dec 2026 16:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868868;
	bh=y7oJNuywtTAhAZBLzLASUjFWpw0bqEzGd6jECATlg0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0KrbQpgTVRUdKtL64YkJGIVZ7B0AjkaAEzj49Xm9aKwKIuKPGCcqFK9v/WLiKOOH9
	 7r4n3d456A8QanAE5gD8zr4qnQvJKoOYhyImiLcBnhry8fq6gHUDH0x5OMvVQkirZq
	 mTXDeMQyax2cvbRg+WlNUMgtQtv0699CsAam5QYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 167/359] LoongArch: Use pmdp_get() in spurious_fault()
Date: Mon, 21 Dec 2026 16:51:07 +0100
Message-ID: <20261221155109.954480462@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

commit 0911ef2243c9fa9f45e9022a5136ad6cc12f6309 upstream.

The spurious_fault() page table walker reads every level through the
pudp_get()/pmdp_get()/ptep_get() accessors except for the pmd_leaf()
check, which dereferences the pmd directly. Commit f93f67d06b102331
("LoongArch: Improve hardware page table walker") introduced this line
as the only bare dereference of the walker, so KCSAN flags a data
race on it against concurrent page table updates. Use pmdp_get() like
everywhere else in the function.

Tested on x86_64 host with qemu-system-loongarch64 -M virt (QEMU 11.1.1
with TCG) and edk2-stable202408 firmware: the patched kernel boots with
no functional change; the data race is identified by KCSAN inspection
rather than a runtime splat.

Cc: stable@vger.kernel.org
Fixes: f93f67d06b10 ("LoongArch: Improve hardware page table walker")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/mm/fault.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -58,7 +58,7 @@ static int __kprobes spurious_fault(unsi
 	if (!pmd_present(pmdp_get(pmd)))
 		return 0;
 
-	if (pmd_leaf(*pmd)) {
+	if (pmd_leaf(pmdp_get(pmd))) {
 		return write ? pmd_write(pmdp_get(pmd)) : 1;
 	} else {
 		pte = pte_offset_kernel(pmd, address);


