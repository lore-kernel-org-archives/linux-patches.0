Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869798;
	b=ywOsn7oyoFoxMbwC8wUmC1h72kmGrokCbKpqKebAa3nkSc5MBWOIMScq2PpG4Ye9hrEJ
	 p+eJ1RCDezovQKVlkF/yRnbhtM6fOaCKTOh72BS2U+o+DwovP2GuxEeVxvpaH7FkMjgD5
	 W4WOYEmHAtW23MAytQ+OjZF91FWySCoKIrhHq4wzdToSDLVYNL+MmdE5lSCkxIEQVnW0P
	 727Dx3TM+ZP2IktnUJM6qjUAZ0vxZnYJVEC7hnh8T6ulreSJsFYJAIJUGrrSqlf3xCmux
	 WfQM+g1wgw6TFra/Q5dBY0MYH5xSc996585P5ViXiAhA7OyCivEiRNPMcnlAbvJ7bsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XCasslhM3U0hglmA7tViu4Z9/T4qO9rtbXoBCe+UM6o=;
	b=F85AuBZgufRlhQ9/94EmI4bxyv0TW2LjJna9YpMkiCBCa1QsQT0Mx1ROutXFTGagIzN/
	 xABeIgYt5Wid4k2GZlbEUrI6LQERLEw7VNKgYNMcay54N+V5RWMkGHwC3NUAimZztEgxb
	 Q+47iJIyJBjTwAxjN4iS2c92McmeoUG8IxWvD1pXNMmfkTMEYeyAHg51YxlIYhKLFAPPl
	 SzpDk6W9GvdrCBRHLvR8+oVbtt4feFsjb0gYH7Nn7tZ5Sfg/3utUL7Y+ALSEF/yxUm+fm
	 PUZPg4N9rdZO6z8qRto6KNGGwR/ym9NnKnHUUP0vIliX23YVhuuNPipiqEB/Exxz+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrcesN4c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D74606A336;
	Mon, 21 Dec 2026 16:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrcesN4c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622F01F000D9;
	Mon, 21 Dec 2026 16:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869797;
	bh=XCasslhM3U0hglmA7tViu4Z9/T4qO9rtbXoBCe+UM6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wrcesN4c34xS4yG6kFvyupBJC3aOmUtPQJYBylC/AYGO0JtSSciXG8D/0VhZdG2Ap
	 iKzvj/Xrhs9NfU2H7R/Zqd9nZmqqnwnvV/Yx9YdWx5r8S0zzdfNpg4mQjo3/ldzg+c
	 r8u8FxspASC4O8ztRyjIvzEuv+IJMGxWppwsZtc4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 173/336] LoongArch: Use pmdp_get() in spurious_fault()
Date: Mon, 21 Dec 2026 16:51:54 +0100
Message-ID: <20261221155107.356190461@linuxfoundation.org>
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


