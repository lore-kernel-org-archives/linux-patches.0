Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439495;
	b=N0ShDSIkObBe4oKkI9+nThjJIaGLm+r9VfH2AU1rNLAoaiAmkkTVcMEI5KnjSa0P7Eow
	 tuSaBs/7Xf9q3GNliyEkjXKCM5+/1vDeQUKxptX7vLbS018fXVNjkdmlLxzPpVy1GIV5e
	 tZWAb6zkcJwYXaFXLUquesw8V6KuCBn2Xm8sOnnrOCU8NeI4w5IdO2taHrhZA64++O+/b
	 ShS2kFLJ3A4S9U0s+8xbg3hjXb21+Uw6rRmDueYcvtFVWjylcnAdUDzFLX8slYlzvov+B
	 kcCL9jWde3iikob6d4OGNutJOg0NY4A9nqUnN35/D7/nHKCKtHvQD70/ewFs7T33tEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Azre94ZA9udkoXFN4SrZWwxHN2sCsb6fNr+WycNevA=;
	b=aZoyOEC36VHTwSADBGMyUqcjBbaHbg6curJX5/QdUnYjQOELe1Q6SM69ExUcOhpf1ozO
	 l+zYO4+I0IqtIwKWVR3SUdNZ8BlzRDAp03tbEACqwwuusu0zTbIvK+dvOE+Pr+6aYvNwz
	 nUI4CDAhFoGhCbFJI9AcgDS49oGP8cVK6juoHjNLLclyNZ5rHZGDRl3jDAhzOqjJJftsV
	 2/kV09LBxuCWxD12+IrW3FObt6cDbiURN5fJIglhbBAPQHRgA9MBXxzPoEv5HC0rcAMEB
	 v5SsDTBZb0pQUIE8mOC4yXcpw/cMvNrnyitNUDOh6CH1JqD9ks2gSmbAQBQZxq0URmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aaXuhrn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC93606A31D;
	Wed, 16 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aaXuhrn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E234D1F00936;
	Wed, 16 Dec 2026 16:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439495;
	bh=7Azre94ZA9udkoXFN4SrZWwxHN2sCsb6fNr+WycNevA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaXuhrn1waLMPI8/+ziLXwc8qQglfEcY/+cPdhIQ+/I1zW6jmVyaAMIhKxfpKMhAa
	 +ZflKld82JMga6LfmByioopR7WXvzyx9W8NwkcsLCg4yFSZujsz1ezfnvreQeE5HMw
	 fEfrn9FbLE4b2yowea1QagJtxx9kCE7Vraclt1qA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Rapoport <rppt@kernel.org>,
	Amir Hosseini <me@amir.fyi>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 680/986] tcp: avoid table_perturb overflow on single node hosts
Date: Wed, 16 Dec 2026 15:48:59 +0100
Message-ID: <20261216145345.205519624@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1282,12 +1282,10 @@ void __init inet_hashinfo2_init(struct i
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


