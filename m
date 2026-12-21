Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868506;
	b=3XqRb1A9Eo88b9pbypYLg6jT0tbHL3Le0kuePhpqRIZEbQDDDEBwhwKiJXi7XamoMrtO
	 HPoIZOsF5iKGV85CEbXVscAFsj7DuQxBEx8n0BwGn0Rz3ke5BwgzZnXGxuY19D32Jq+L9
	 zyU8yK7YOLtKhA9A/e8urU4wDjmlqFjyilTjlkZt1l98ZS/7KMqnsBmciNzXf5EUnpGtp
	 5wvAzU/Xz1duqAYuUsIbefSpSo2BELKCBgjpudla4pv18+jI3R59kiXpkib6RFJA6mowH
	 cWawgLYJ4Aj73ChpjCSPelwCBksOTd3EvtLzJJMcqYu5m5EoqeYnUt8rR3OIGFh1ePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xiGAwm8LBYhkZUy/URkqInh5p7e8I75QfP0LIPs3tNw=;
	b=kytlijIbg98v5GI8Ycbs+t0wT5CH1qkhMAsFMuS5QLqkRhTq53OmWFUg0N2AzUYxS9Yc
	 ApOeNha06A7DdZFzlRPmAloFXOnQMuZttOcpPzo+mwcjZQGVfbL2rpfnriukzDNc59rzc
	 Q8WVzy4+i8v+EEeMWi/DF4z1d7FShKfE/hlA7vo7zEemD66aIQO7O7ZARigdeJw3TMU2H
	 pRayY+CD11Y3CEYrinlvJ9fBwb+QeD5L6+QQM2IfOOSBN2Qgilsx7vbq8eR61ZrFBjMEv
	 VeRwFCK6mPpFwx236Qg2CGaCV3kJl2D0zLg53BHteab/C2BO+rDczGisALRD9Osh6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JxLDGo4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C85606A31A;
	Mon, 21 Dec 2026 15:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JxLDGo4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930EB1F000D9;
	Mon, 21 Dec 2026 15:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868506;
	bh=xiGAwm8LBYhkZUy/URkqInh5p7e8I75QfP0LIPs3tNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JxLDGo4+2jZe+Uvf8XKa8VCXndAaPBPzxC3NwrdAokAKzfUXEXLiec+ILB1dLJHKL
	 OBnwe8o7ybWdMqV9oeCvpbzsm8ytAuqW+9Ev6xx6UcFZlEyRfUNHD0upqMGbh1c/T2
	 ZCWRPpPCPBG/2aFy788h/QgdZCV/Feu9QuIk1e6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 024/359] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Mon, 21 Dec 2026 16:48:44 +0100
Message-ID: <20261221155106.569071824@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/uprobes.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;


