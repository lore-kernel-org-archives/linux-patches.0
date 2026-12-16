Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435737;
	b=1SbQ/wqkX02bIso9spbieQWT5I6INRDsWKPGVK5qRvDIdQVredo2DzDaoWlSJG1QTrMH
	 PVU76URk1ngLoU/t2sZcg2XxvWp6G8oYbZi4pRxA4LXoaNRd1vi97YSsd0MkxFVv3gaIV
	 jcQd6ejDBreKbhWqm0dQXT7p5x5IkHTFycFFpITyc9LXh2K7df8PFu+ogpMCXKgg3AOMs
	 xEoVphBADGf7XOnBTEUimPp4fNBwaI+yF2oQboai1Wl7FZvWhifPyGHr/FIyyE33TxMdb
	 YehzZrpW/PQjAzSMP3K0qmmYcHg7CrW4Q+FPb759LdIrj/HRTsK6b7wJiQzg1JqoaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0+ZlvRyYHJ0zFZvPJtnB4iT7qoQ5k9DqMTsYRJ6qDE=;
	b=3N1rnK+4EV1cCYYiiwrTANs5SE4u1vVe6PZRiwiZ3XfmZ+BIxN+hPBB1UENp8GFuKH3a
	 4WFCoN4GK0x8/ybXpX/ti4L3idcbPg2KtP1Kf8fqMBB3BdUboZq3oAFcof3V/Fkekx6Jo
	 FRnhx8SYCAaV0zCWBb9Rm+NHp66F04lA5ALeSZ4disyrm/2T8EFfBHutCezB/A7NLG6Rm
	 2HLwR0KpEFcQbtE7Cdyzap0twtPirDD2b4wNmgv+lg/nx1xJVgSh4BWfR8V9GmGzT5497
	 E27Ow8mpUWx/oyijej9qEjWt7xOfAVumgkRoyLXVjihlA/S+1jfTrdmBQWjJqfSM+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iJQcOY2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F3606A31D;
	Wed, 16 Dec 2026 15:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iJQcOY2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6EA1F0156C;
	Wed, 16 Dec 2026 15:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435737;
	bh=i0+ZlvRyYHJ0zFZvPJtnB4iT7qoQ5k9DqMTsYRJ6qDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iJQcOY2/IQvVYX1BWcCf3rE76PRuOAltqt+xnyMOvZ59O2SoBTz+bGzQJKjBMjpbB
	 mgnmJtlHMN1ZJ3ZcnVW/M7yY1ebOiU6PkQxdfHFs+SEEe3ud5qUeRjonwBi/9fNhsv
	 NTyZa8uSkP3PO98kpmzjXEC78Y3Nfsi1iAsOUkBw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Rapoport <rppt@kernel.org>,
	Amir Hosseini <me@amir.fyi>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0806/1124] tcp: avoid table_perturb overflow on single node hosts
Date: Wed, 16 Dec 2026 15:49:07 +0100
Message-ID: <20261216145403.018467783@linuxfoundation.org>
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
@@ -1310,12 +1310,10 @@ void __init inet_hashinfo2_init(struct i
 	}
 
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
 
 int inet_ehash_locks_alloc(struct inet_hashinfo *hashinfo)


