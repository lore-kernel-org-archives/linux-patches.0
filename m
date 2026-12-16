Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435834;
	b=1P6IlBrcS02jkcss9JSCmrzr3jjeXLAFqXlI2ccwzGdtcclagYQjVoAQI8pe2PptOw39
	 M1OT9Qzca3OldRPvAYcAc7xTSNHpPxv2Xo/xJ+a5cfOCZbI4iqXGtmta6hnEgET78HeBW
	 Ss0GsmcHQgdQU0m1ZBhFXFKnhM+wRElhxTpfxFmD4oZ/mA1hKty/rQzZMi9GO3LUS4II0
	 /quIjYTHDqqlKT/QmMblurm+/9vfqCnwoHtNoDfsfhzo89RuCuc3lcppnK7Lo6uoa3U8q
	 8FdU2VSZwUPQoLsdND043kIYGtZtPOPOl4WZf5XAVt+4flG5ueH87+qaa0cigP6glSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2K5P/CuixrNOwCytHAwshhtIy5CBEWmk2W8gC6yHRBw=;
	b=nAXTT3SDESUD4NW4XwYoquANHkUwtgazA16xwBLy7+ulg+TJkkot3KyEg8NJXD5lnWk9
	 24MHdT+ioAZxyCB3g63iMTsmBovoEEmUoQyv4TAjqjPPFaXdYLuAQi1CmhGgoSbCDB7rX
	 JoytD303jAcbPyXvu7DP59+R3bCR6UJ83oeUqPJpQOALljrvllxc8KTO2mdtoHAZdnVib
	 aSXF0AxdZljzGyjJXAiXA74h3SS1fPG1cc9SAgZkQMZu65J6CUgsoJnfqU05QgyYHkjcz
	 lVBn8+FFcNlSwXtY0TQPs7KKWVZtlxaffgUeeWfpWA+HCLezJi1lQ290BJ6KHxLOeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gk22Pjbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84319606A320;
	Wed, 16 Dec 2026 15:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gk22Pjbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E801F01562;
	Wed, 16 Dec 2026 15:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435834;
	bh=2K5P/CuixrNOwCytHAwshhtIy5CBEWmk2W8gC6yHRBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gk22PjbrNJzTWyaaQS1f2Oyzp0pWrhyTZJZifzovn+zusohYJpkWov5VYUBw9G+US
	 pHUoYF3Ad3VUODLIxtg/LQ6Y0ESJfupAshqG36YrttvI/rCCLR2lNu3YKWx43frrmD
	 CaUisS0vZVNs2eW9jzxkVVX2MBFTQUHYWbFnv0CA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aveline Noir <jm5905938@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Francois Dugast <francois.dugast@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Patchwork <patchwork@emeril.freedesktop.org>,
	SJ Park <sj@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Alistair Popple <apopple@nvidia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Zi Yan <ziy@nvidia.com>
Subject: [PATCH 7.3 0840/1124] mm/hmm: account for subpage offsets in device-private PMDs
Date: Wed, 16 Dec 2026 15:49:41 +0100
Message-ID: <20261216145403.876405957@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Aveline Noir <jm5905938@gmail.com>

commit 66553146ef02aecf683bdca922a92e5471f8ffdd upstream.

When a query starts inside a device-private PMD owned by
range->dev_private_owner, hmm_vma_handle_absent_pmd() still fills the PFN
array from the folio's first page.  The returned PFNs therefore refer to
earlier pages rather than the requested subrange.

Nouveau's GPU fault path can query one page of a device-private PMD at a
time.  Xe's SVM fault, prefetch and userptr mapping paths can also query
subranges of their own device-private PMDs.  An unprivileged process with
access to the GPU render node can reach these paths on hardware supporting
device-private THP migration.  Xe can read the wrong application data or
silently overwrite earlier pages of the same process's device-private
folio.

Nouveau aligns a one-page GPU fault to the PMD head by subtracting the
fault offset from the returned page.  The faulty HMM PFN already refers to
the head, so this subtraction can select a page before the folio.  If the
preceding page belongs to another allocation, GPU access can expose or
overwrite unrelated userspace data; an invalid page can also fault the
kernel during its address conversion.  This worst case follows from the
source, but has not been demonstrated on a real GPU.

Add the query's PMD-relative page offset to the initial PFN, as the
present PMD path already does.

The device-private PMD migration machinery first shipped in 6.19.
Backport this fix to the maintained 7.3.y stable series; the HMM path
exists in 6.18.y but cannot be reached through an in-tree PMD-producing
device-private migration path there.

Link: https://patch.msgid.link/179342234355.4.16705453209886955762@gmail.com
Fixes: 10b9feee2d0d ("mm/hmm: populate PFNs from PMD swap entry")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261121160037.1a479f3c8b4e860bc23c106d@linux-foundation.org
Reviewed-by: Mika Penttilä <mpenttil@redhat.com>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Francois Dugast <francois.dugast@intel.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Patchwork <patchwork@emeril.freedesktop.org>
Cc: SJ Park <sj@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: David Airlie <airlied@gmail.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/hmm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
---
 mm/hmm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -355,7 +355,8 @@ static int hmm_vma_handle_absent_pmd(str
 	    range->dev_private_owner) {
 		unsigned long cpu_flags = HMM_PFN_VALID |
 			hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
-		unsigned long pfn = softleaf_to_pfn(entry);
+		unsigned long pfn = softleaf_to_pfn(entry) +
+			((start & ~PMD_MASK) >> PAGE_SHIFT);
 		unsigned long i;
 
 		if (softleaf_is_device_private_write(entry))


