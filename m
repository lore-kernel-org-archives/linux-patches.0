Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868764;
	b=IJVyoRtHOst5zrOhdHAxCSyK85sJPDkYBDHHJMmWL4yi0lJdZiDYPW+40/TWmnM8SUfs
	 P/FCdwF1waH3VN2U0WbrmmTMP0aIrr3S234frmw+gHqHq40Ow2EPYCuZW+OI2MZCFiKez
	 czL7U/xhPVf9CWSUFly8nKUS7mr+zJrWT013QQVCW6YgdR85A1cz0RLGLOZFI2aSZyS/l
	 r1vRKh839+QdXhav7hUhKQX7zQPPKWlbYhlGdmJQFklQh6K9Mlulft7ZGVu9aqUk/6trz
	 nqG+xJHMVMBqRyO28Vlk4DjSSfvIGfiPJSeMCWdJFNg8SanlJ/wg2e822VWBeL+Ozqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O1JxihFmoa+BjDOWgaesi2+ujSmmCgtyk/3q35xxqUs=;
	b=0sW4ALJuZ+eGH4/QHvG7wO+/C0mt3YIXThCqdP++IHFLqIqNmL+cCUoOGxa3Upyyo0y8
	 Ya6e6Cvw3kaGHGXYf5vuk03hGvnKEjvayuBkPtln7zKxWtGZJddIq5Sr+urbpVif4hprS
	 1FVyZI3ksSLwiENJb+zvhAPZe+gQEUHf4k9Khx5/RYdzSzXqtXU5RpUbGX/pc+/uPJZ5w
	 NIh535/fFldNAVk70H4LVzI0PmwkbZJ7tw5Zf9YqFTHOz6Qyj5kIVg9G+oEwW2ImaK2Ur
	 g4QiZtDADdCV5IkfHwmYF0sFJ0OOVzy4ktqN5rvLKbdBGmE+waDYTN5fw2zZOI0ulUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bTiGNsI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0739606A31A;
	Mon, 21 Dec 2026 15:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bTiGNsI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC261F000D9;
	Mon, 21 Dec 2026 15:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868763;
	bh=O1JxihFmoa+BjDOWgaesi2+ujSmmCgtyk/3q35xxqUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bTiGNsI1O8YpIvpyQ2QoBpsytNrA1lFK9TwASBO1DfKnFrGUHxmIRwZXF/zbsQLLu
	 xyFINoR3hqmInvyNPtv6KHHge55XHSZ/+dXG91n7yWnIbG9RqtkTN8Jc4Y1S0pvmbA
	 HXk/DrBmjT9DNg3i5LkGxO+orjT0Xp42rkf7CMI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	chenglong ma <longpareto@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 082/359] vduse: dont set VM_IO on the domain file mapping
Date: Mon, 21 Dec 2026 16:49:42 +0100
Message-ID: <20261221155107.949653809@linuxfoundation.org>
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

From: chenglong ma <longpareto@gmail.com>

commit f3e12529c8f662d5b29e82615b66fc86ed73997d upstream.

Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
fault path") set VM_IO on the domain file mapping so that
vhost_vdpa_va_map() would skip it.

Commit 99fd6bf43d5d ("mm/vma: enforce that mm-managed mappings may not
set VMA_IO_BIT") disallows VM_IO on mappings managed by the MM. On
v7.4-rc2, mmap() on the VDUSE domain file triggers WARN_ON_ONCE() and
returns -EINVAL, so VDUSE userspace cannot access the mapping.

Drop VM_IO to restore mmap(). This relies on "vduse: reject imports
backed by VDUSE domain files" to keep VDUSE domain files out of imported
mappings. The coherent page fault handler checks that each entry is
backed by the faulting domain's own file.

Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
Cc: stable@vger.kernel.org # requires "vduse: reject imports backed by VDUSE domain files"
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: chenglong ma <longpareto@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <388b521bc7ce839edcabc01c0998fee0711e6e17.1796141756.git.longpareto@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vdpa/vdpa_user/iova_domain.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 


