Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912455;
	b=S8AEIJuoqThdHETCcK7TxhkpAXnZUyKNaJAzHRG47PmMHrGZERmqORKNSQiHr0HfhGN3
	 /wUu6z+fruB0YIl3u/DcsttrasBHolo7JEnrEq77C/HW0Xt87OMFGu6bYafhCfAQpT09A
	 ptAGQbO0E7NIxgNhiel+2e6Q905rqgOJyr8U+o/uXqlVgpZEUYD0DC13qIXQMoQVvno6j
	 zWRM0aiK1MfOJYMSKP0cYSYo3xUU3ALzb9NgUz0Pmaaowd8aP+fe+O/GtyTBj+5hMtlKn
	 9Ykx6c+t0+o8DvOW/UKGIuBTQDO7xSnRAZR8dBwAIqIPnYhpRzqAdY4CqDTUkZpsYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=889ralzBuz3Kjc2XnUjmTwFIko3sKVXuMra2DYpctNI=;
	b=oehLY0imCD+gsLDhKwT8rhdtbp3bPx9EvjqD692AiIgLv2P4aTa4s1aiOrhcCSD4eGpH
	 bzITXeYb14uvpB0t7Tqf8y/KFSVfXIAaAzX2ItjTH2iNb1Zm95VXRzeqPU/4pbhBwuDWP
	 vxchwuzg9PvSXRhPpWmLIxD9Mjk7EDfFeA1e8HI+ysjJUZX6waOMb/Yk/wk4IR0KgvzQS
	 sU+se98L5he7U8rjKyBE2+NkpA+nHPNZ5013fjm4jcCElyPBkdI4LnwR52rYww06JcOA6
	 hfeIZ+AjhCwZkZ9Oh7GAUJwSWejjEO+1+y2p3KV7YDUOUczpltzfcLothRKjRMzxrDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CLv5S7ac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3368A606A31D;
	Thu, 10 Dec 2026 14:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CLv5S7ac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572BA1F0092B;
	Thu, 10 Dec 2026 14:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912454;
	bh=889ralzBuz3Kjc2XnUjmTwFIko3sKVXuMra2DYpctNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CLv5S7ac6tjmUsNnmVtleju0XABAoXDu1xj6Lq2loDZ+6krvI6gh/whWE+d8+LXLW
	 LhBCaci1g8zTlh6vmJ2gnyoBcd7Z0tto7Oz0MIk8Dp2sBekBzXj6WdzI1a3k3C6869
	 zZc7WyAqhrDXGfYu89SDjepdoU+RNjLq1i8ncSkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Ayushman Rout <ayushmanrout27@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 321/588] bpf: Fix bpf_dynptr_copy() for overlapping ranges in one packet
Date: Thu, 10 Dec 2026 14:36:33 +0100
Message-ID: <20261210134040.260067110@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ayushman Rout <ayushmanrout27@gmail.com>

[ Upstream commit 696f0954e3b6280aa87ea4a6196153e506b0ab9c ]

When both dynptrs point into the same packet and the ranges overlap,
bpf_dynptr_copy() can copy wrong data in two ways.

If one range fits into a segment and the other one does not, the slice
of the first range is used as the buffer for __bpf_dynptr_read() or
__bpf_dynptr_write(). The range that crosses into a frag is copied piece
by piece, and an earlier piece can overwrite bytes that a later piece
has yet to read.

If neither range fits into a segment, the chunks are copied from the
start to the end through a 256 byte stack buffer. When the destination
is above the source, a chunk written to the destination overwrites
source bytes that later chunks have yet to read. For a copy of 1200
bytes with the destination 100 bytes above the source, the first chunk
writes source bytes 100..355 and the second chunk then reads bytes
256..355 after they were overwritten.

Do not use a slice as the buffer when both dynptrs share the same data,
and copy the chunks from the end to the start when the destination is
above the source, like memmove() does.

The selftests added later in this series pass with this change.

Fixes: daec295a7094 ("bpf/helpers: Introduce bpf_dynptr_copy kfunc")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ayushman Rout <ayushmanrout27@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261026162810.12862-2-ayushmanrout27@gmail.com
[ sashal: Adapted to this tree's older u32 and non-const bpf_dynptr_copy() signature, using u32 locals and min_t(u32, ...) instead of u64. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index e8c147d82e52d..1e658d874491b 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2926,8 +2926,10 @@ __bpf_kfunc int bpf_dynptr_copy(struct bpf_dynptr *dst_ptr, u32 dst_off,
 {
 	struct bpf_dynptr_kern *dst = (struct bpf_dynptr_kern *)dst_ptr;
 	struct bpf_dynptr_kern *src = (struct bpf_dynptr_kern *)src_ptr;
+	bool same = src->data == dst->data;
 	void *src_slice, *dst_slice;
 	char buf[256];
+	bool rev;
 	u32 off;
 
 	src_slice = bpf_dynptr_slice(src_ptr, src_off, NULL, size);
@@ -2938,25 +2940,31 @@ __bpf_kfunc int bpf_dynptr_copy(struct bpf_dynptr *dst_ptr, u32 dst_off,
 		return 0;
 	}
 
-	if (src_slice)
+	/* The other range is copied piece by piece. A slice of the same packet
+	 * may overlap with it, so it cannot be the buffer for that.
+	 */
+	if (src_slice && !same)
 		return __bpf_dynptr_write(dst, dst_off, src_slice, size, 0);
 
-	if (dst_slice)
+	if (dst_slice && !same)
 		return __bpf_dynptr_read(dst_slice, size, src, src_off, 0);
 
 	if (bpf_dynptr_check_off_len(dst, dst_off, size) ||
 	    bpf_dynptr_check_off_len(src, src_off, size))
 		return -E2BIG;
 
+	/* like memmove(): from the end if the destination is above the source */
+	rev = same && dst->offset + dst_off > src->offset + src_off;
 	off = 0;
 	while (off < size) {
 		u32 chunk_sz = min_t(u32, sizeof(buf), size - off);
+		u32 pos = rev ? size - off - chunk_sz : off;
 		int err;
 
-		err = __bpf_dynptr_read(buf, chunk_sz, src, src_off + off, 0);
+		err = __bpf_dynptr_read(buf, chunk_sz, src, src_off + pos, 0);
 		if (err)
 			return err;
-		err = __bpf_dynptr_write(dst, dst_off + off, buf, chunk_sz, 0);
+		err = __bpf_dynptr_write(dst, dst_off + pos, buf, chunk_sz, 0);
 		if (err)
 			return err;
 
-- 
2.53.0



