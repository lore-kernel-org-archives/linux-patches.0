Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445459;
	b=iqN3KDJTA+KhoRUcbuS0WoCADRbkt/ZBdmwUQ6vzMocqjrdZiOQNJlQzNQ/5VYHCj4tF
	 4zxH0LzI6Gv+idweJNDKcfZ32OiwYT552m9IggwPWTztcAvEfT3Kq3tYuCYCZyaKsAiFS
	 gpG/sCsYtlZhTD8CKNYJ7LLo4Wfd55nhaWrVVDx5/qJVa3KY6Ur0YZbARPJPJMc7XcrvB
	 HQpuVdciKr61CSQ0CWm27UQFGylB3rIRl4jKFsHNtU0bD51pP0BgXh6zfBtj5cJqejmf4
	 ZM/Ry7J6LU1VFYYx49B7Nb7IaWq6xgl073GveSdbpbPJ3yTB74SUHj5ugW547xP7ErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MpfmUUHyohDA/LGK339L5rd2ttkQxdzkMR4KH8dPUKk=;
	b=fKTzhI/jwdE3BtGmL/r6tnS1O2r/8r30q5u86Cr+kIamePjZEpGpxIH1Q7U8UhOL6n1K
	 8zoyynyg96f4fT+hluY1ZMo0vwirH/97OHdAzsLqfPMb1wvT2KcrBCYgo8tSE5pdmEdE+
	 38074vPv2beyDgXC0NihRobUDN5TwYI4AVMDnYC9n1Hs52k1khNo2Kx6OWE9uNRjDyknr
	 VZBV2zwp7ps9WRLVwRuZjzxi8xqEvSvNVKCBufImNHx6LxN8qtRpp/+tlpwxCfJr8lGQ1
	 dUcwnoqHgF9JbV8Lsom7xk07AcBrC+d5GJXAkjkkSTqBTgzH1QUmaZgoWRg225qbSBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4GENRvz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DFF606A320;
	Wed, 16 Dec 2026 18:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4GENRvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E811F00936;
	Wed, 16 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445458;
	bh=MpfmUUHyohDA/LGK339L5rd2ttkQxdzkMR4KH8dPUKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j4GENRvz1GQ91zdZdA90S8oo1odWw9ofWjGZZz3qkJ2OOo8c8NeGg8X50C9h2ofmE
	 SoOxVltjayOahjEyWt0HaBNpPdzGexRCSBPxELM74UHMf6AZGqVyiE1Cs/A4oQz0JZ
	 4OgBCyPTbVaLHl6zvwHya9kKL1FAt2B3JGRm1FhY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Rapoport <rppt@kernel.org>,
	Amir Hosseini <me@amir.fyi>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 451/540] tcp: avoid table_perturb overflow on single node hosts
Date: Wed, 16 Dec 2026 15:51:48 +0100
Message-ID: <20261216145258.754817016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Amir Hosseini <me@amir.fyi>

commit e9d9699e23504269824e7dbb9272576ced3d3b64 upstream.

Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
allocate table_perturb"), table_perturb comes from
alloc_large_system_hash(). On 64-bit hosts with more than one node with
memory, hashdist is set and the table comes from vmalloc_huge().
Everywhere else it needs one contiguous 256KB block.

When that block isn't there, for example after many HugeTLB pages were
reserved at boot, alloc_large_system_hash() retries with smaller sizes
and ignores low_limit. The caller is never told. __inet_hash_connect()
still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
writes past the end of the table.

I hit this on a single node QEMU guest with KASAN, using fail_page_alloc
to fail just this allocation. The table was halved to 32768 entries and
the kernel crashed on the first connect().

Switch to kvmalloc_array(). If a contiguous block is free, the table
comes from the linear map. If not, kvmalloc_array() falls back to
vmalloc(). Either way the table keeps its full size.

kvmalloc_array() was also proposed in 2022, but
alloc_large_system_hash() was picked because it spread the table across
NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: request
large order pages from buddy allocator"). Now vmalloc() takes the whole
table as one block from one node when it can, and only spreads the
pages when there is no such block. That is the same case where
kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.

Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
Cc: stable@vger.kernel.org
Suggested-by: Mike Rapoport <rppt@kernel.org>
Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Amir Hosseini <me@amir.fyi>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/inet_hashtables.c |   10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -1208,12 +1208,10 @@ void __init inet_hashinfo2_init(struct i
 	init_hashinfo_lhash2(h);
 
 	/* this one is used for source ports of outgoing connections */
-	table_perturb = alloc_large_system_hash("Table-perturb",
-						sizeof(*table_perturb),
-						INET_TABLE_PERTURB_SIZE,
-						0, 0, NULL, NULL,
-						INET_TABLE_PERTURB_SIZE,
-						INET_TABLE_PERTURB_SIZE);
+	table_perturb = kvmalloc_array(INET_TABLE_PERTURB_SIZE,
+				       sizeof(*table_perturb), GFP_KERNEL);
+	if (!table_perturb)
+		panic("TCP: failed to alloc table_perturb");
 }
 
 int inet_hashinfo2_init_mod(struct inet_hashinfo *h)


