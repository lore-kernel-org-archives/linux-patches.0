Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870097;
	b=tX9X/poywuTUDCRYgYmr3N37wOvBnvPbSYH+Pk2zWQ7sGWhxAXsezDv+ocSR0wATZm5k
	 9UtGwC3YlMmtJwEdaDHwhObcOC6cDu5dGc1EzYROkyj+q069YmeYN7sWgHegG57u9GLq4
	 pdrcj6MjsFZpOI7fmwheAMslEvj5UMQDLC9V7Wl7ik1glQngt0VR5A8ZEjZQ3wXy6ORw4
	 mN1ICXpuD32w3lg+/enOvzefoiOwDfBSvGUdZAfd0AZ/e9e1yEkYkIotioLny2Ut68DFG
	 o7yD6qCyeR/8nZLfpsdSqYkKhXS1v3EFWBVRcNVng7Es+C5cm5a5rxzjKzUNoCqn3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zmuFpsbyecdg3XfVJyESonptrDNl5H+M20KPHbqXrKQ=;
	b=EvZmCXtyHkavNzIHbcY05nu4H5rrbCSr0gr9YhR6Vc0g8q3e2jepC25ibUauB09kOAUK
	 3L5wUOm+a2+NRw4mJYFHy71jFR/Zx6pA3UN+Qqd24hYZ1YntsiCgZYTHoLbfTOgZ+Q3rj
	 dLStHxR6/AHfRyABTgGczR7kCaqDUlXl/IgDwYGrzoW7cV3z/Raec4iDLfjHPzp0IUU8J
	 Ns7OMbvB2DG+TGHEJnQF0MDkhDAOAud1EF+096PyqW1pd6cd0hLEz1Zi85UyByzrA+4nT
	 aswsT+uR8M6jzHwUyY2oHskrc9lI5MZkfvLD+mCsU9qXUAsgIGFIwBN/VmgIqzmJ54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldeeL9G5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9C5606A31A;
	Mon, 21 Dec 2026 16:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldeeL9G5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F7F1F000D9;
	Mon, 21 Dec 2026 16:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870097;
	bh=zmuFpsbyecdg3XfVJyESonptrDNl5H+M20KPHbqXrKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ldeeL9G5sY+fDFh+iWfEbXpjKTmIpsSRMyfbL/EhT62S5WYY+INMO3i3HJl0Gib5k
	 GDzsWRM6FL84idkq9Ki22lCLVWny0w7qwufGKq40fYhHFTNogf6aMyzVG2TtulRH3I
	 6CZr+K228ehVLe9Cct+VOG1Ydr17PSXbaldDU1OI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 299/336] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Mon, 21 Dec 2026 16:54:00 +0100
Message-ID: <20261221155110.321543757@linuxfoundation.org>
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
[ 6.18.y keeps vma_start_pgoff() local to mm/interval_tree.c; use
  vma->vm_pgoff directly; the page-offset check is otherwise identical. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/uprobes.c |   21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -279,14 +279,21 @@ static void delayed_uprobe_remove(struct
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
+	pgoff = vma->vm_pgoff;
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *


