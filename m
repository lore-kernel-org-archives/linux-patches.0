Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439947;
	b=owNxjcGnUTx0VKrzcbS9OfMldKzXBmyyb/LSX1WR2KMdKaGXMvvxWeN8kcbiPniiR6ZI
	 9hZjndkcNJJrhHgIYts7rjsVcepUYf8imlHf9sIgeAwZ6qpxYv/uFnrJPn4UbG+Q6mzCJ
	 oKT/zQ6JyZ6tH/gF0pwMu3BkRpm1qyajp2x+DlwUblPKn2jGV5yaKyyqZXq4XEVAxxxRN
	 /D9/LBk7ZikW6+jorm/3mL7qB5nC8ANVzd9Si5LOBkT777SK6yoN8drIl45lfY0IKuoIw
	 E+Xd0oOoaCBDIPHWGXbbeZBsIjatVp9ag1nmrxl9UCPx2W+OEawfMhGErbOJyBGEsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OTme/dnGldPE9oJsyO24PdrddOhe3Sf8TORMz24LGWY=;
	b=m0WrmvOB2q7uAnjyFcwP4HTtbJCTg1DE6TlaFw8bFicEY5QHdpKHh1LUs5938cjZFlqr
	 iCAXLZfqj05ZY9sPzbjQjoDO/5RN41GjOYqS/ase8JQG9pplu0Ja+d32LLZ01IoiKzsH6
	 MLx1crBwasxyOgndqNYXYPjpx9bF+xTbkLL0c4xpgMOPpqWT+939N9QFJC+ee3M6rhqPu
	 hbFt6dVTPZQzcviEPsI2DKxC4BhZVgbaxmBghmWT4T5NwePF1MaZH8htGlqbXAt6MJH4/
	 BCBPbcKyejk6diZPtLlyP3rKpAG+9g6OTZy06n0pXb6OWNXJI2T4rA/MHirN+4FFaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsnmwIQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E990D606A31D;
	Wed, 16 Dec 2026 16:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsnmwIQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486481F00936;
	Wed, 16 Dec 2026 16:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439946;
	bh=OTme/dnGldPE9oJsyO24PdrddOhe3Sf8TORMz24LGWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DsnmwIQHasMMDET1vdbRIuL4PG9qmSuaVAciKg0ER4+/IzhD1zXunajuUKMFpRiVg
	 IZTh1CP3jb491EVd3P6qLZhMjkrxZqOZuyOMP24xc0ZDIyix9ttCp0qajZAFtw+06o
	 7U8vr06uBevsAJ/gORBkFajf4+yFanGnrwaJ4qZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthias Goergens <matthias.goergens@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 877/986] ext4: drop extra ea_inode ref in cached-block reuse path
Date: Wed, 16 Dec 2026 15:52:16 +0100
Message-ID: <20261216145349.961000216@linuxfoundation.org>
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

From: Matthias Goergens <matthias.goergens@gmail.com>

[ Upstream commit 180354ab292fae2d0448df3ea61ba9ebf1e9f3bc ]

ext4_xattr_block_set() takes a reference on the ea_inode via
ext4_xattr_inode_lookup_create() before it builds the new xattr block.
The new-block path drops that reference once
ext4_xattr_inode_inc_ref_all() has counted every entry in the block.
When a separately built block is discarded in favour of an identical
cached block, the cached block already counts its entries and the
lookup reference is left unbalanced.

Each affected reuse leaks one on-disk reference, and the ea_inode and
its data blocks stay allocated after the last xattr referring to them
is gone.  Setting the same xattr on two files is enough when the value
needs an EA inode and the entry does not fit in the inode body: the
second set reuses the first file's block and leaves the ea_inode at
refcount 2, and removing the xattr from both files leaves it at 1.

Drop the reference when the entry was not written into the old block in
place.  new_bh != bs->bh is not the right test: the in-place path can
reach 'inserted' and match a different cached block, and there the
reference belongs to the old block and ext4_xattr_release_block() drops
it, so dropping it here too would under-count.  Conversely, new_bh ==
bs->bh with a cloned s->base (re-setting an unchanged external value on
a shared block) leaks the reference as well, so the check follows both
branches.

If the decrement fails the filesystem is already broken: report the
error and return it without rolling back, putting and clearing ea_inode
first so that cleanup does not retry the decrement.  The reused block
keeps its incremented refcount and its block quota charge; e2fsck
corrects the refcount.

Found by the Sashiko AI review bot while reviewing commit 54b6bd40898d
("ext4: stop retrying saturated xattr cache entries"):
https://sashiko.dev/#/patchset/20260802065941.1726052-1-matthias.goergens@gmail.com?part=1

Fixes: 0a46ef234756 ("ext4: do not create EA inode under buffer lock")
Cc: stable@vger.kernel.org
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260916071046.2182813-1-matthias.goergens@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: Replaced the unavailable ext4_put_ea_inode() with iput(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/xattr.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2121,6 +2121,24 @@ inserted:
 			mb_cache_entry_touch(ea_block_cache, ce);
 			mb_cache_entry_put(ea_block_cache, ce);
 			ce = NULL;
+			if (ea_inode && !(bs->bh && s->base == bs->bh->b_data)) {
+				/*
+				 * The cached block already owns its EA inode
+				 * references.  For an in-place update the lookup
+				 * reference belongs to the old block and is
+				 * dropped when that block is released.
+				 */
+				error = ext4_xattr_inode_dec_ref(handle,
+								 ea_inode);
+				if (error) {
+					EXT4_ERROR_INODE(inode,
+							 "dec ref error=%d",
+							 error);
+					iput(ea_inode);
+					ea_inode = NULL;
+					goto cleanup;
+				}
+			}
 		} else if (bs->bh && s->base == bs->bh->b_data) {
 			/* We were modifying this block in-place. */
 			ea_bdebug(bs->bh, "keeping this block");


