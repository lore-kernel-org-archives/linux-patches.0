Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388001;
	b=Z9J2m7umz/0n+v9zKM4PYox2ONJ7C0PfuF1cj+UrXlvK98sCG3g4Y0fEyvyPdh1tavBJ
	 sR5HVoqGEiScj1CQOaTOUOFe89rO4PpQXDuqfbTnntVzYj3qp7+0bolEH0n0nbtka4y6F
	 nPmVU0NKATgH7oOii6YJgittSKgYieTKJtv/wuW4pWfweXloD0s54vgutTpoWWtVppS3y
	 R/24+BPSN/vcAd4wH++jG8YuwIVXcDmJKCyt/KEPpZYwUaxSiu+2gZySd/GcOEn24M0O4
	 lIIaCn9fQagbeQ0ZwTGsVmMdVNIglb0cv/DpeMMjkiRCtE3vjE/1NCksadsLSKC02gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UXK2uK/qjnIC5iYCVfWeo/DCmf3MCKSViuhTlfVEoiI=;
	b=yvbMEfxwEEsi+JDl11AymJ9U+UkwC+y+CYrPBws7bpDO6oHDRjo5gFnDJXaU5g2/Y+kT
	 3P/LCT4vg2tpcVvLoA6DYElLZ7mJRDi3b9GL5+jv9GN3k2H7QPAXEBo3m2ePQQpEWbsoj
	 vsezUuy//SMASsg2jx9NWhO68nPXIbVRwQUY7UuAiTihZQO8u5PQeusyVnYe9v8Tz8p6w
	 zrZZ/ld6qGmlo1dJbnkbCszU2xTlfnKAI7SzAiIPCHfEJn/zM1Z4LqGzIput7AvJILvOc
	 17WFNZrpCrAg8qJ0IKBEgVe6SixLPx4iY9sEDG0p4QJR8sTZQG6rVG2aIIZsta62ZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tozEgSg+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945CF606A330;
	Fri,  4 Dec 2026 12:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tozEgSg+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36561F000CE;
	Fri,  4 Dec 2026 12:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388001;
	bh=UXK2uK/qjnIC5iYCVfWeo/DCmf3MCKSViuhTlfVEoiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tozEgSg++QiTZVGncJV6cUFKQ6o4Sxn9rO1WsAf2BZXwdt1pqXhgoyoj0l8a4278E
	 /zcwX8EvHuzHavTcVUk+Ipnd0CTVpFzyCEv4t3nRyIHEXnY6cdOHHkkgrctdfcT2u0
	 50/X5on23jKP04BydK32Hh3uNn+g66y9UhY3M4io=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0409/1059] bpf: Use the frame mem type in devmap egress XDP
Date: Fri,  4 Dec 2026 18:59:00 +0900
Message-ID: <20261204100654.932179669@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit b3ca872947ef322c475ceaa7a76a9ebb3356152e ]

A devmap egress program that removes a whole fragment of a redirected
xdp_frame with bpf_xdp_adjust_tail() or bpf_xdp_pull_data() frees it
with page_frag_free() whatever the frame's memory type is. For a
MEM_TYPE_PAGE_POOL frame from a page_pool based driver this drops the
page reference owned by the pool while the pool still accounts the
fragment ("page_pool leak" bad page, leaked pp reference).

kernel/bpf/devmap.c:dev_map_bpf_prog_run() points xdp.rxq at an
on-stack

    struct xdp_rxq_info rxq = { .dev = rx_dev };

whose mem.type is 0, i.e. MEM_TYPE_PAGE_SHARED, and
net/core/filter.c:bpf_xdp_shrink_data() releases frags according to
rxq->mem.type. cpumap, which runs programs on xdp_frames the same way,
already copies xdpf->mem_type into its private rxq for each frame.

With 9000 byte frames from virtio_net and an egress program that cuts the
fragments off:

  BUG: Bad page state in process swapper/3  pfn:10660b
  page dumped because: page_pool leak
   bad_page+0xbd/0x190
   __free_frozen_pages+0x5c7/0x900
   bpf_xdp_adjust_tail+0x3be/0x480
   bpf_prog_dad43f894a3faff7_egress+0x15c/0x1cd
   dev_map_bpf_prog_run+0x288/0x610

The pool waits for these pages for ever when its device is gone. That is
the harmless case. A page of the pool can hold more than one fragment
while its refcount is 1: the first page_frag_free() frees it under the
fragment which is still in use, and the second one runs into

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1846!

veth is not affected. It takes references of its own on the pages and
redirects the frame as MEM_TYPE_PAGE_SHARED.

Fix by setting rxq.mem.type from each frame before running the devmap
program, as cpu_map_bpf_prog_run_xdp() does.

Fixes: ca9984c5f0ab ("bpf: devmap: provide rxq after redirect")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261017163745.3341787-2-alexei.starovoitov@gmail.com
[ sashal: Changed xdpf->mem_type to xdpf->mem.type in dev_map_bpf_prog_run(), since struct xdp_frame here has an embedded struct xdp_mem_info mem instead of a flat mem_type field. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/devmap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/devmap.c b/kernel/bpf/devmap.c
index f4e28ad6c920d..22ebd6771d00b 100644
--- a/kernel/bpf/devmap.c
+++ b/kernel/bpf/devmap.c
@@ -341,6 +341,7 @@ static int dev_map_bpf_prog_run(struct bpf_prog *xdp_prog,
 
 		xdp_convert_frame_to_buff(xdpf, &xdp);
 		xdp.txq = &txq;
+		rxq.mem.type = xdpf->mem.type;
 		xdp.rxq = &rxq;
 
 		act = bpf_prog_run_xdp(xdp_prog, &xdp);
-- 
2.53.0



