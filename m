Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868759;
	b=0PJNWLwP0IfakIVsro7mZURqzIjy4YDJJ1nrGYlHaTB4MrTUCqq4AROSOuNwyXBMldko
	 s50ESzmO7l5xU6k+DlD+H5pqW+F4MzkXrOnhXw6sQ3eUboyyLiHQbRg5bFOjUloK0YmdU
	 bVblJEXY6hQ46Lo2et8p2iIE3a9F5a48Y2rm4erWZZ4OGARPYeHAoDSlH5cFBnIoOFo/g
	 jn/pnFqG9CQtmeQ+aNtGl90Uimb9gY7C/PAPQjbdDjNycAAsr3QwcRRuIvV5s/bsI49Pm
	 iGDUvZUpMrVhXGYCkVDs2Wq0rhTybWmK9VbgBQk+WoAp1jYalK1LVn2hZUjSN8ix58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKjABJC8adYgwa/caHtP3TB7QTO8bx0zwEmcHdcUb90=;
	b=cBSVddXTMZT9h0spt0qw6ZBjhVui9sbVzeFWFlwyU9n9LMo82GYkgjsrtl1E05bOHxu8
	 X0PDCGE59/E6XcMlpqfpA7g54YCm381SAe708cHIbeJjqo6bSyn89Xy/hrtSVmxd8U3oC
	 ijsuZYut8v6M69owWXPAK7h7YYZpDehBUF4RKavxRUnpd1VFJ/g/W6eAxjfm5cpT+fRe9
	 r5BimajDa//5qpUcirJ33zFbzAXzG/IoSK67Ubh9OMdfrQXv/ERRtD9svoA0JbYBPJk/U
	 6Uuu7ccV50kNGgM3BxyhG4G/FqaoXJS3aKl928LDTwN8JyFCPWJppIf09cE7JEsDkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwIajqMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24F5606A31A;
	Mon, 21 Dec 2026 15:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwIajqMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F881F000D9;
	Mon, 21 Dec 2026 15:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868758;
	bh=FKjABJC8adYgwa/caHtP3TB7QTO8bx0zwEmcHdcUb90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwIajqMV6dleiPKxF5sh/VK2eR/7fGBx5Zu58RulVIVjfA7rX8zANYRLvPqfbBPFm
	 PbATGUitfYSSWCPBwE1EeY0wYkyQvkdYjYEtW82iJCpB5jKb46SeX4JbufDk6LQbri
	 4cidkpuTSmFnc+TeGMHEMIuIQkv9vTl59f2/8rDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 080/359] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Mon, 21 Dec 2026 16:49:40 +0100
Message-ID: <20261221155107.903126763@linuxfoundation.org>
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

commit 0fbc0605e0fd10c7b867a21713d5335f66871235 upstream.

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Compare the page offset of ref_ctr_offset against the VMA page-offset
range instead of forming a byte address.  Shifting vma_start_pgoff() into
loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
mmap(), grown with mremap() and split with munmap() so that vm_pgoff
reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
ref_ctr_offset values and compare u64 page offsets, which avoids both the
32-bit truncation and the 64-bit overflow.

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Also tested on x86-64 with CONFIG_UPROBE_EVENTS=y: a private writable VMA
moved to pgoff 2^51 via mmap(), mremap() and munmap() is not matched and
enabling the event succeeds.

Link: https://lore.kernel.org/all/20261215234716.26-1-ndokutovich@gmail.com/

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/uprobes.c |   21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
+	u64 ref_pgoff, pgoff;
 
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *


