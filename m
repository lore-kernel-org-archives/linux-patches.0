Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870100;
	b=RE2MrZu63RhgJvc6GhZs1nu5J20oxckIFaMpIxU7oseuAAXDpdHltT625DXgml6s595r
	 sqPm+9Wp9wsceu0wNG+hH2w9HHXByxtkovrj/jmMiQgG1Ds4h8ke3HgccoqlGOgdAQc4L
	 AFUY+eIzF5n9wvrbLpMLSYSiWJN3wVNPvEPF2P4FfaPP8c4TUMO4WgPKDyLYIygdQpLxV
	 yr2+djjq+AyRlwmPXqz3YrtTn0ztpdCL6zzK5/CKZpnQ7+QPL+dqFOojkAxCSvh8smvcV
	 xFaomLqPijeUx9ggTWeOs4SjSFQUw4gntxXXIBmHn2fYyO+fJ22boqa0DIVEALJdeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckufWBGMTOLkXGAZORL0+Hils3tSxBI1fjUBF7+sKjk=;
	b=oRSKXmgjq6V9J5KVKbAdmyfuuwGwqTS0xK0sDoDDHBweIlIf7/nbyou89LeBtrOf9QTx
	 D2j6tTeuvFYenjoUp7S1+BTHmiw8rXv9VKZhD9PZpNC8ELN67opU+Hl88t3Wfp/Jg2P8m
	 utdPvgSigLntnBtfdqtX01KD8KIgzxrN4ir/S4EGRNHjzU/7rGzOkHIgHtYZmf0jLjHZZ
	 lv4Fg7MfWh57mgcjIh33pGi/SfhXXZ3pTS/R3kebBDBV20WlPE71G/7WMaoPibHrSVT9X
	 OUTgSTOQ6pmRh4GQfhFxLEUyJC6sq+dJYqRncunV1VZl6KpNy67AemCJMX57g9HqeNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yaAxr+bP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A174606A31A;
	Mon, 21 Dec 2026 16:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yaAxr+bP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A561F000D9;
	Mon, 21 Dec 2026 16:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870100;
	bh=ckufWBGMTOLkXGAZORL0+Hils3tSxBI1fjUBF7+sKjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yaAxr+bPIQzUTjNLS27OZCx3QqiLx0bT6s+1oqG2LI6Yl86W5v9epFQn/UToToexm
	 KFQSWMrTqXNWoir6HOdmykfKD1HJV7K0I0GGwQksq9Lg9ib2srM/ummYM71Id73Ofe
	 QgE3FpbSgZMpdSq4hTDp46XLx5Y7YxlL2QHpa0mM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 300/336] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Mon, 21 Dec 2026 16:54:01 +0100
Message-ID: <20261221155110.344493784@linuxfoundation.org>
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

From: Nikolai Dokutovich <ndokutovich@gmail.com>

commit 82bfb65d8a7ce5b6c12a85a2fee694b73a9a55dc upstream.

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Link: https://lore.kernel.org/all/20261215221644.79-1-ndokutovich@gmail.com/

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ 6.18.y computes the offset from vma->vm_pgoff directly instead of
  vma_start_pgoff(vma); adapted the original patch accordingly. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/uprobes.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2494,7 +2494,7 @@ static struct uprobe *find_active_uprobe
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma->vm_pgoff << PAGE_SHIFT) + (bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;


