Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916521;
	b=qGBFVwHYy30qU7l+0tQajjo+RJKhXzH1B2jSwmWD7xHl5gtejS/0l2werl1VG/sjSfjJ
	 pOKu1r8/B6EiKLCWrFXmBSW7//bVxArZ3mRaXikBpBJ2q9qFtzMOXppZM3kP1f8ZZLcyS
	 cw4hEXN0TJcF8cTcsfpO/CPrksnUUk1YZyVNfB7NT0MmhMU8vRZZIU3lJH5y9jjbBZam4
	 rP59TlE2UCGJDr/GSMV19nj6uv1z3apqbN0RjVfSWmfGippfOrois0CCsTfFMn5LAQloT
	 1JSEZ1mIQKqvFilY+nDxMhK9lhI1UnCrlPnIxIAV27aBMvf8Vd76r2MFV5qnDDCUqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uge7Qlnx7n3L+f614aMGvR/A76BFUpxN0oXzCa205bw=;
	b=WMW7Ri7Txj19Ow0twr9m1Zh35v3Lq/pONAHklrEcPmdhkhUXesSRTndwb0fEVzGeDb+B
	 tPaVm2ty7k3N1gB8mKlvcUq2dvoYDKd2xWiCvhngJurVqFuwbs7cs4EanU8nPifZnYu46
	 sSJwgfCo7fvjToIoaTfgVRSOZ2R5Yq00eu9UyqxP/qNzYFvBjJcdZYK4gWKp9Zd0BMw53
	 ZbNm2shAFhzuTtjxJRv43mPVm0maYvb3o/Z0TLJbomyLnxFvxNe+rQZ8+OBROX5eheGmE
	 D5o1bHyp4ofeZFDVZSnEOv3hNs9woEn/VHNaDYnMV5HxDTrKiAZYSIeJbTyY28lo3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b4AoJlY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71699606A31A;
	Thu, 10 Dec 2026 15:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b4AoJlY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9041F00A11;
	Thu, 10 Dec 2026 15:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916521;
	bh=uge7Qlnx7n3L+f614aMGvR/A76BFUpxN0oXzCa205bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4AoJlY7uXr0ByTAsMpCgkCc6gCJ2jjlUzfdo0geAItkxtG40P0Vm5Umzf5e5UE8b
	 CYbJ5xr1jDtetr6vHl93NsIzjV1+PxEOurUUlqw76lUvOTnH3P4pCqtg4QRVxS8uCL
	 /u0lQLMR8gaCaT9+Pp/GKAB9QeONuRGDk8HuwpG4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Peter Xu <peterx@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 406/502] userfaultfd: clear uffd state in child PTEs if uffd is released during fork
Date: Thu, 10 Dec 2026 14:39:14 +0100
Message-ID: <20261210134033.918315708@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

[ Upstream commit 111894c595a078d8481db34f3355e8531990668e ]

With UFFD_FEATURE_EVENT_FORK the userfaultfd context is duplicated for the
child process, the child VMAs are registered with the new context, and
uffd protection state from the parent PTEs is copied into the child.

If the parent's userfaultfd is released before the fork event is read,
userfaultfd_release_new() resets the VMA flags but keeps uffd state in the
child PTEs.

This leaves the child's VMAs in an inconsistent state: they are not
registered with userfaultfd but their mappings carry uffd protection
state.

If the child registers the range with userfaultfd again, the stale state
turns into protection the child never asked for.

When a write fault makes such a PTE writable without copying the page, the
uffd bit remains set and page_table_check_pte_flags() warns about it.

Split resolving of the uffd PTE state out of userfaultfd_clear_vma() and
call it from userfaultfd_release_new() before resetting the VMA.

Link: https://lore.kernel.org/20261031-uffd-prot-bits-fork-event-v2-1-c448e57df417@kernel.org
Fixes: f369b07c8614 ("mm/uffd: reset write protection when unregister with wp-mode")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Tested-by: Tal Zussman <tz2294@columbia.edu>
Cc: Peter Xu <peterx@redhat.com>
Cc: <stable@vger.kernel.org>
[ sashal: Adapted the userfaultfd_release_new() cleanup to use uffd_wp_range() in userfaultfd_event_wait_completion(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/userfaultfd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/userfaultfd.c b/fs/userfaultfd.c
index 9a6ffd6df7a21..85b102a706bf3 100644
--- a/fs/userfaultfd.c
+++ b/fs/userfaultfd.c
@@ -674,6 +674,10 @@ static void userfaultfd_event_wait_completion(struct userfaultfd_ctx *ctx,
 		for_each_vma(vmi, vma) {
 			if (vma->vm_userfaultfd_ctx.ctx == release_new_ctx) {
 				vma_start_write(vma);
+				if (userfaultfd_wp(vma))
+					uffd_wp_range(vma, vma->vm_start,
+						      vma->vm_end - vma->vm_start,
+						      false);
 				vma->vm_userfaultfd_ctx = NULL_VM_UFFD_CTX;
 				userfaultfd_set_vm_flags(vma,
 							 vma->vm_flags & ~__VM_UFFD_FLAGS);
-- 
2.53.0



