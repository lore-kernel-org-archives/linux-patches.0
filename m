Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441246;
	b=cgl4WvPKsKJxd7Pg4IbDXp0ksF8RDDHo2rU8WER6+7yQ/UipjuSPlghaIFCgTn5gB72J
	 FjvukiiFcRp0L4N3yIg7nDhfl7eklkLAsSTSFh+9acV7Pi9KgBJYoEj5ZokJh/oSanQu1
	 bkn9vloCw7tB0njTicxO2xXarZYPIgy4oqJh5x8htliYzfeEKA1b2D2B0vAme7gjj18Gm
	 aeAAMB9s4bFZirJTa0nZW7FqLBGaTgvHWnk2Is/I0o5zod/tVum+1LD+gx//4GMXk8EvA
	 V7Vk4Ic1KLKbVqUf+0a8w08lSpAzNXlXMXo29PpENnreGEpmU1oSz/zFD88w/yM/s9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iUdopUngh5HHHQpYfWgQDdDoNppdkc9eZBEoijEhHiE=;
	b=Eh9U8B4U/Nszyz+nn2DlmJdz/PJM2iEW4AbsIbKBUMv7dqGgoprAw6WCsZVHY2GqYeJM
	 W2+NsI0UJpdInHrKenosg2ZNpnvkPqTniMwIBzU8/iDwy9tHi6D2wrAXw/N0DQxXFdZ3z
	 B/VuhzLVQnmAZBymUgBLIDYU5ZW6i/+tBHYoy58knF6v2FRQtuP9UOSnVKwJC+suANZr1
	 xFHtE2n553b8+qeWXarx6feZHrD7TTArlK7zX5ITnTJHu0VqrXw5dto3XuCH9GT5G7pJ2
	 Kf67d1ufnnoOVH0E26lDxghEDu40MuSpme6D6JmByh460utmqWxcdd/NLyxAUmWM2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3Aovztc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A008B606A320;
	Wed, 16 Dec 2026 17:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3Aovztc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023A51F00936;
	Wed, 16 Dec 2026 17:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441246;
	bh=iUdopUngh5HHHQpYfWgQDdDoNppdkc9eZBEoijEhHiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L3AovztcVxpByEBBR5n9MdtruFVrqkQ1noP19nSIJ6EmLl2D2yX/70g0RLPgLBoCD
	 CkPtzsdc6fRrKgpdcoRkvBxx/EynRfWZTX3Md8ORn9anFYqvkIIDTaIrqvcUZ2PW2c
	 +tNGZowb8fPCq0K/gy+seOMcFCRD8Xcb6XULQ538=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	stable@kernel.org,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 357/747] ext4: fix the logical block counter overflow in indirect migration
Date: Wed, 16 Dec 2026 15:47:07 +0100
Message-ID: <20261216145315.649069359@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit 4e04e396207027060055119ed45925bc89843a12 upstream.

update_tind_extent_range() advances lb->curr_block, an ext4_lblk_t, by
max_entries * max_entries for every empty triple-indirect slot.  One
triple-indirect block spans max_entries^3 logical blocks, which exceeds
2^32 as soon as the block size is 8K or larger (16384^3 = 2^42 with 64K
blocks), so the counter wraps while that block is walked.

A wrapped counter makes the migration store a block number that is 2^32
blocks away from the one the pointer block describes.  Two ranges can then
end up with the same ee_block, which trips
BUG_ON(newext->ee_block == nearex->ee_block) in ext4_ext_insert_extent(),
and without that collision the data is still moved to the wrong logical
block while the migration reports success.

Keep the counter in 64 bit so that it cannot wrap, and refuse the
migration with -EOPNOTSUPP once a data block would land on EXT_MAX_BLOCKS
or beyond: an extent may not cover that block, because
ext4_valid_extent() rejects a wrapping ee_block + ee_len, and only a
corrupt block map has data there.

Fixes: c14c6fd5c56a ("ext4: Add EXT4_IOC_MIGRATE ioctl")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260914082516.3442815-1-chenyichong@uniontech.com
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -14,7 +14,7 @@
  * represented by a single extent
  */
 struct migrate_struct {
-	ext4_lblk_t first_block, last_block, curr_block;
+	u64 first_block, last_block, curr_block;
 	ext4_fsblk_t first_pblock, last_pblock;
 };
 
@@ -65,6 +65,10 @@ static int update_extent_range(handle_t
 			       ext4_fsblk_t pblock, struct migrate_struct *lb)
 {
 	int retval;
+
+	if (lb->curr_block >= EXT_MAX_BLOCKS)
+		return -EOPNOTSUPP;
+
 	/*
 	 * See if we can add on to the existing range (if it exists)
 	 */


