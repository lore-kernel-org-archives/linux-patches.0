Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436439;
	b=kmIeahBbkLTz7IDPF2EbC+m0Xq8V/o0bmJzHYzUjNlRYfHlsLbARD1cA+RyH8hPF2eim
	 Z7x5RP9EV1M86f+MFXi3XEwpj5ykuJUH8xTTJDZtj/7OD+IViQukHmNob3tLkvYcqNGV0
	 Hab7tkMzui2J5sWs9ur7y7Iv+TzruSvtqSVXJMWd7U2xHdwhuFHS3Tmqm4yrbt0hdzQ3U
	 Y1Lq3rPJ3zEoKciJcQ+D+Z3gzu5JYgB3s2UoGTYp5YhBZSXMwjDzOPdy44LlPvTpa/k8T
	 jcnvlvyqkgcPR4vWzJZNfpVr3zbFa+o43SRcSqbV10OF6cj9n0mxk6Krm6Jn4x1Fbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZwUn3vZPM/PuP2hyY9m7MVDzGkwoV2Xik8/o+/Sixo=;
	b=qpM2s4IKoRXW4iJhG9ks2Ygy/ylxo6Iwm1QgKXH9WTDVHctASoJfZVM/9cgwIe5hznW0
	 ha6kQmZ1Mfry0Z5ohEW14N7b9cWdsZ68ylj57RtM8/SFajBjzZVEfqLsra2qsQBlxDK05
	 cwW/vyhvQpwsofl2mZf2e612rk13hYtlliJrWuP5AmDhMVxkm1DxZGn2z+q7zwnOU1Bn7
	 EsWxyKe4/J4io+HecP8/CaltUIvPQK2pDMAwOL9/K6kVczMNMr0tS/gQZQWJCv443hgLP
	 SejyPZWVnowm6Y9sTT2VwJvlo6Fhgmmr93PEGJwa30rZ9hCImqzQI/u1K9TkLswSQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygiygjPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5559F606A32F;
	Wed, 16 Dec 2026 15:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ygiygjPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8BF1F01562;
	Wed, 16 Dec 2026 15:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436439;
	bh=xZwUn3vZPM/PuP2hyY9m7MVDzGkwoV2Xik8/o+/Sixo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ygiygjPnwWfmxRdf3D73kaAel4jrg1OsvID7fnW1pmejPjCBchdcmcW8xqettM4UC
	 RrpomjkmMwYzlKbZY2C8loyvu1mGpDtvIRtUabQJcCC+km84NseNR3/Z08Vm41Zsef
	 yfG+GNpqHqYHPkR+it7ClPqoEgj/SEtugHFpW0os=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-rdma@vger.kernel.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1055/1124] smb: smbdirect: dont expose DMA addresses as iova of our MRs
Date: Wed, 16 Dec 2026 15:53:16 +0100
Message-ID: <20261216145409.207873577@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stefan Metzmacher <metze@samba.org>

commit bb1a167d17eba1a77efe02e128424500bd956081 upstream.

ib_map_mr_sg() uses the DMA address of the first page as iova of the
MR and smbdirect sends that iova to the peer as offset of the buffer
descriptor, so the peer learns our DMA addresses, without an IOMMU
these are the physical addresses of the buffers.

The peer just uses the offset as base address of its RDMA READs and
WRITEs, so the value is up to us, the hardware only needs the offset
within the first page in the low bits of the iova. So keep these bits,
leave the rest of the low 24 bits zero (more for a page size above
16 MiB), so that the addresses the peer uses show the position within
the MR in traces, and put random bits above them up to bit 55, which
also makes it harder to reuse an old offset with a token whose key
wrapped around.

The top byte is always 0, so iova + length stays far below 2^64 even
for a length of U32_MAX. This also avoids a problem with irdma: with
an IOMMU that allocates IOVAs top-down, the first 64-bit IOVA range of
a device ends exactly at 2^64. If that is the buffer of an MR,
iova + length is 0 and irdma rejects the RDMA READ of the peer with
IRDMA_AE_AMP_TO_WRAP (ae_id 0x10a), even if the last byte of the MR is
at 2^64 - 1, so the connection is torn down.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-rdma@vger.kernel.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/mr.c |   29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -5,6 +5,7 @@
  */
 
 #include "internal.h"
+#include <linux/random.h>
 
 /*
  * Allocate MRs used for RDMA read/write
@@ -326,6 +327,8 @@ smbdirect_connection_register_mr_io(stru
 	struct smbdirect_mr_io *mr;
 	int ret, num_pages, num_mapped;
 	struct ib_reg_wr *reg_wr;
+	u64 random_bits, page_offset;
+	unsigned int shift;
 	unsigned long flags;
 
 	num_pages = iov_iter_npages(iter, sp->max_frmr_depth + 1);
@@ -380,6 +383,32 @@ smbdirect_connection_register_mr_io(stru
 		goto map_mr_error;
 	}
 
+	/*
+	 * ib_map_mr_sg() uses the DMA address of the first page as
+	 * iova, which goes to the peer as offset of the buffer
+	 * descriptor. Don't expose DMA addresses (without an IOMMU
+	 * physical addresses) to the peer, the hardware only needs
+	 * the offset within the first page in the low bits, all
+	 * other bits are up to us.
+	 *
+	 * The low 24 bits (or more for a page size above 16 MiB) are
+	 * only that page offset, so in traces they show the position
+	 * within the MR plus that offset (an SMB3 READ/WRITE is at
+	 * most 16 MiB). The bits above up to bit 55 are random, which
+	 * makes it harder to reuse an old offset with a token whose
+	 * key wrapped around.
+	 *
+	 * The top byte is always 0, so iova + length stays far below
+	 * 2^64 even for a length of U32_MAX. irdma rejects the access
+	 * to an MR ending exactly at 2^64 with IRDMA_AE_AMP_TO_WRAP,
+	 * which happened with an IOMMU that allocates the first
+	 * 64-bit IOVA range at the very top.
+	 */
+	shift = max_t(unsigned int, 24, ilog2(mr->mr->page_size));
+	random_bits = ((u64)get_random_u32() << shift) & GENMASK_ULL(55, 24);
+	page_offset = mr->mr->iova & (mr->mr->page_size - 1);
+	mr->mr->iova = random_bits | page_offset;
+
 	ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	if (mr->mr->rkey == mr->base_tag)
 		ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));


