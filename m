Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441921;
	b=TRfG4Rx3HZpZQdKCbHgdFBTuZu8bGLrMqEd9c8rtznXPGhe+d+f96H2e/hGQj9K7xVD8
	 pjj3jffrwM9WHjfF8HF2fZpR8B+d6opyUXGKGOilZv6bzyX1pNJuVBz7SEmV806Aluy3Q
	 ga+ouoZm73IK2Vth7zn3yG2E6I+tH/QoARKqAt47mBbv9Yc9abXyQpoz9YAaYvvVkUy0Q
	 rBuqWalFig8OwxGg6gDAEDEwmpyFdmhqGXpBp9Ol9ZO6Skqhbmu3Unl62J5kZERlpbNqY
	 0TmSK+UQ2H+fZ8TT3eh8sdh46ADSpd4gXROCjLjz9BRag5UIFFLyTbT38/zvzsRvr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AaIOM9aa1UkQLseIMjViPXrSe82Nys9JlLTGqF0nGA=;
	b=CQUhBLowFsbaO1L6CQZfV2XgeiRGd4oDAYBTSesFiAIH3nqZ+gtraOllpiL35fOoCLe/
	 2rfXF/JxDkSPm9geGeO0A9nPe8rGYmx7vwz3EQZ9WCy7Ac11Daiig3Cc4Baxjts5wXdoL
	 8s381Kl4mAr24FA6adPX4frrpHVRc/gE7fp32q2AKdjHwWAcR/QGfnGajMnLZZUO47Odg
	 Ade/TipL+cAULkuAK06dsLa2ibp7fc6RPJp0qjAzrtX4us/AcUvuvp6jTPYCrVqO4vmIZ
	 HXGmJgicem3qncy+bCZhQy/CvcPY8ArGn+D2CRnCqjjoqEsH8SyOoZzDH2NGGbHPcAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vwGpIGUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439F3606A320;
	Wed, 16 Dec 2026 17:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vwGpIGUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55EA61F01566;
	Wed, 16 Dec 2026 17:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441920;
	bh=1AaIOM9aa1UkQLseIMjViPXrSe82Nys9JlLTGqF0nGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vwGpIGUtOxMDjnT4BkKzDqy09M+U4ZquEjFvrVFS/FuGEy3gOl3HBcrOJ+5pTwipK
	 NGVLBzNIFghGYsO/BirOunP0VIw2OcUG4F4CinhzrzWrh3/DiLWrlak8iYt9z73gJR
	 qg4ZbQje3dmaIF1PMWIKI7lOmq04Uas5OPa5P5/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Rapoport <rppt@kernel.org>,
	Amir Hosseini <me@amir.fyi>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 597/747] tcp: avoid table_perturb overflow on single node hosts
Date: Wed, 16 Dec 2026 15:51:07 +0100
Message-ID: <20261216145321.725903872@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1221,12 +1221,10 @@ void __init inet_hashinfo2_init(struct i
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


