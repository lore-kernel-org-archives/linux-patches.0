Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439952;
	b=bDYgy+dymD81+TZguiH+BBfW+a3otew6wzm9XMNrhq+O2tfi8ZT2tdF3HWamZWUEzlEj
	 mTKifCKSSrdEY7P3KUg377zI6lLrsA703NbNoo3Ud3p3OagxDuqIZgXkmSSWYiLj3OjuG
	 dUSdK73Ksp6iX08zx0sVx3P7HH6DX0sbiTF04sEWdC81DAbjis6F51QCzxTHnW5f+gBOX
	 LHm2MNkZO6ahoiVjNrqGSfBiIUERnyVcW+x6tpoaWZDlXGNNYdxrar4EZndWEenl0PmVw
	 8juOmUHIiJmk+NjOq1QIZ5gGIMJAXqQouhEfyXNLptrgTT2S+z1az8+ctyrZDo7tHBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439952;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMbCAnzE/lI0w+l3HBnYhA94e5fqEl4FeuZwIsQWGrQ=;
	b=t4oykUOMY9ZqVj1Avv4LrvuFcfMobauvaw8jqgs1bS+ijYkN3elMCLREi4BcH991+KAW
	 tIeLFPd46klxm7X4OwVMj8kAOAbzZU811et64xHMFN3bRVGOsz7/g6uKe9CXTDHqMZGZ7
	 jV/afCzNdC8VKcOKM7djK8on6NY5d9S4sc8gWo3bWUQqNGTkpQdvalGb/NdJg20K5pQzX
	 yluij+PePi0wSaigC+n3pc/epcyxCLMYGPON6nfCURycVA5fRlrLXhMoFvt9B6VfQOoOA
	 IqTvMEqsoWKOd1+OKwqLWPgJO5a58y30mosiwNSo2z3klM7FEtkAjCy+RWAyJYh6WrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqQ5yDSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7267F606A31D;
	Wed, 16 Dec 2026 16:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqQ5yDSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C708C1F00936;
	Wed, 16 Dec 2026 16:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439952;
	bh=rMbCAnzE/lI0w+l3HBnYhA94e5fqEl4FeuZwIsQWGrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqQ5yDSvBUTC65iUZlNTYb5tBw27HIOyNiCFTuaMwMV06xz/cgaTv1YdyHomM4xTk
	 y+AgCu4nfAgWr+ZdAoa6t+ed7e8Kk+5Hag6iVIl8gMfrZY3calMHAs9SoBG/zMVLZE
	 yGYOszRacl3dOBsCOdF7qoMoDMWaMSYzh4eEbmbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Boris Burkov <boris@bur.io>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 878/986] btrfs: fix double release of data space on failed direct IO COW write
Date: Wed, 16 Dec 2026 15:52:17 +0100
Message-ID: <20261216145349.989313104@linuxfoundation.org>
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

From: Boris Burkov <boris@bur.io>

[ Upstream commit 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3 ]

btrfs_dio_iomap_begin() reserves data space for the whole range
(data_alloc_len) before locking it. For a COW write,
btrfs_new_extent_direct() then converts len of that reservation into a
reserved extent: btrfs_reserve_extent() -> btrfs_add_reserved_bytes()
moves it from bytes_may_use to bytes_reserved. If
btrfs_create_dio_extent() fails after that (ENOMEM allocating the extent
map or the ordered extent), btrfs_new_extent_direct() frees the reserved
extent, which only drops bytes_reserved, and the error propagates to the
err label of btrfs_dio_iomap_begin(), which releases all of
data_alloc_len from bytes_may_use. The len the extent consumed is
released twice.

The success path knows the extent consumed len and releases only
data_alloc_len - len. Make the error path do the same: record in
dio_data how much btrfs_reserve_extent() consumed and release only the
rest from bytes_may_use. The qgroup reservation is still freed for the
whole range: alloc_ordered_extent() either had not released it yet, or
released it and freed it on its own error path, and
btrfs_qgroup_free_data() frees only what is still reserved.

On an otherwise idle filesystem the second release underflows
bytes_may_use at once and btrfs_space_info_update_bytes_may_use() warns
and clamps it to zero. With other reservations outstanding nothing
underflows; the extra release takes len out of another reservation and
the deficit surfaces only when that one is released.

Reproduced with fail_function injecting -ENOMEM into
btrfs_alloc_ordered_extent() for one O_DIRECT 1M write to a new file on
a fresh filesystem, where data bytes_may_use is 0 before the write:

  WARNING: fs/btrfs/space-info.h:282 at btrfs_free_reserved_data_space_noquota+0x218/0x290 [btrfs]
  Call Trace:
   btrfs_free_reserved_data_space+0x47/0x70 [btrfs]
   btrfs_dio_iomap_next+0x7f7/0xd80 [btrfs]
   iomap_iter+0x57/0x3f0
   __iomap_dio_rw+0x24b/0x930
   btrfs_direct_write+0x258/0x530 [btrfs]

The error path this patch changes was rewritten in v5.19 by
commit f5585f4f0ef5 ("btrfs: fix deadlock between concurrent dio writes when low on free data space")
so this patch can apply to stable kernels later than that.

I was inspired to notice this by:
Link: https://lore.kernel.org/linux-btrfs/20261113170926.1468850-1-vlad.wing@gmail.com/T/#u

Fixes: 18513091af94 ("btrfs: update btrfs_space_info's bytes_may_use timely")
CC: stable@vger.kernel.org # 6.1+
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/btrfs/direct-io.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -12,12 +12,14 @@
 #include "volumes.h"
 #include "bio.h"
 #include "ordered-data.h"
+#include "qgroup.h"
 
 struct btrfs_dio_data {
 	ssize_t submitted;
 	loff_t old_isize;
 	struct extent_changeset *data_reserved;
 	struct btrfs_ordered_extent *ordered;
+	u64 data_space_consumed;
 	bool data_space_reserved;
 	bool nocow_done;
 	bool updated_isize;
@@ -197,6 +199,7 @@ again:
 	}
 	if (ret)
 		return ERR_PTR(ret);
+	dio_data->data_space_consumed = ins.offset;
 
 	file_extent.disk_bytenr = ins.objectid;
 	file_extent.disk_num_bytes = ins.offset;
@@ -612,9 +615,13 @@ unlock_err:
 			       EXTENT_LOCKED | EXTENT_DIO_LOCKED, &cached_state);
 err:
 	if (dio_data->data_space_reserved) {
-		btrfs_free_reserved_data_space(BTRFS_I(inode),
-					       dio_data->data_reserved,
-					       start, data_alloc_len);
+		const u64 consumed = dio_data->data_space_consumed;
+
+		if (consumed < data_alloc_len)
+			btrfs_free_reserved_data_space_noquota(BTRFS_I(inode),
+						data_alloc_len - consumed);
+		btrfs_qgroup_free_data(BTRFS_I(inode), dio_data->data_reserved,
+				       start, data_alloc_len, NULL);
 		extent_changeset_free(dio_data->data_reserved);
 	}
 


