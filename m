Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869585;
	b=Ubb637X2CA5sI0Q52LVsaOckSOtCDrn0u+fOv6vVK8jJzQN43APJyn7hBMTQNK5dhjuh
	 wS2PRqYxdD7zVqH8u2BJTyBEVUczhsQbAZCcEoDCB9w+N9eyRRdPlrF33gshlYaU7PSSz
	 YIa4H0mJMEFXTjqKtaQ0d5k7taxt4cZOIKsIRZHj/WHqPdHJsnz9XDhieEcg5J2vtvsWL
	 RgbaeMB67LTx9VgDuZ3rDsD6h3QtyTscIobY2fMMTd99qsKtKW4gyV+QU3nErnZbUrkMp
	 zib0n2BboLXmX6/2zN4jT+8hktj7dUBhUczzRYoGydgdJMtMNZ1rpXUPDX/aj/rP3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsFkBjGT+5y7maK/uqgx4NBDCq8xUVZitZtDiKrFSns=;
	b=wTyg4CTpv6vLGW9Jk5Bt5GB76Cr2U8caH+MW5ahEAQMTU+o9XDsIrmU27TsUAxFL+TUV
	 fyGpY7DGv4qkc7x2TxXVCiYFKreK6w7owcxJ9AskDh9otJBpObvZ/cEL3Glqrnf5QIcLS
	 0YBAlyA+01Tdx6XcqBKTcLJ5AoQO+oOVpOB3xJPmyuzidXPHcVzFHZYzNfsuAgZjuTxnK
	 W3gCdn2aKkiuW6u9bSZ/GlHRSelhN7H8qtUBcJTNxlbm+X2jIugjDKPDdwdCZCHb1H2bt
	 m0OwkY0S+AEVQ0foivfUU1BAG5G0fmVEyTrgyoJJv5lmVyJJ+S5Pe31pQKHajYN6VNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tiqGLLZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F31606A31A;
	Mon, 21 Dec 2026 16:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tiqGLLZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409851F000D9;
	Mon, 21 Dec 2026 16:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869585;
	bh=IsFkBjGT+5y7maK/uqgx4NBDCq8xUVZitZtDiKrFSns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tiqGLLZ9txSsFaKdSh2dNkTenMpxNrpocbiHdmFkQ4ClQqNkZLP+aGrK9ZBzMVbhN
	 SKT2d+zQlsGhBO2rm6LHBtyIgTSAEHgmLhI0qMmP1kOovK+tCnPoVcmVB+BHm+1otg
	 HVdZqqqREV8HdQwfRM4AkUPh0Kuc01bhAOkbTYWk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	chenglong ma <longpareto@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 078/336] vduse: dont set VM_IO on the domain file mapping
Date: Mon, 21 Dec 2026 16:50:19 +0100
Message-ID: <20261221155105.143282663@linuxfoundation.org>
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
 


