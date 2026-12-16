Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441185;
	b=yOsQTS4h97qJ4IXR/YVBCrn1PnliyQGlU9s7gaMULMElv//jIAhj9DhrKbZify85cbuB
	 1uHzt1blHKkPj1AS5u5s5G7gMWwQGKxzei/Lz6O+HMA/V50xkQKhihhijcFZ17d4iIoQ/
	 pJ+Nk1jur1CEQfCgoFqaCZBBVQU0gYgYtsgGBZIeROW+nYYZhukuc1MsmxdvbHNJh9BMK
	 Jqs3OGv/a7prZLy9/SfhJGYd1BhUKL0SMse0MV3LiuwekA49gK0vHiU8PLntEYgAIMN57
	 6cjdVXBkhMVbygNi3ghHpc3H2fggkuIKlLvjOAxGgMC9P/BnWRElywQOAW5PxMVCvbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6onlutUxx5ZXX8rDsr37zDx5pDSgrDRW7NQqQH+aHM4=;
	b=cOCnibVEo/4jNItgF0bDYOOSCPMVhIFJAJPkGJi84u5hjr07qUJjbTjkluCC5KH1YuUy
	 S9ewEXnYQtK6JQQQVlUqksrekPfVWsuf/L1uhOQjZa1YAQnsoSFDwI7H+SsULInAIJXcR
	 S37WnmF/c/HQlJOqIIsXOCfwUYZJMT+eCDSs2kofVyxHfgKrUzsbdpX7jy4QKnATsg2AD
	 oQfE0orOo7fK241elVJ3M65dD6GO8nFjs3N73MyduyJZ+7vA2N7Dc/e4HgFRV+aqqy9gX
	 S2Qj/ZUClzOd00cIlg7PT/MTDIAM4Ne2xhuc49WICj2RY7NT8GDTOss8hQvB6nghNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZI+YlBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D18606A320;
	Wed, 16 Dec 2026 17:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZI+YlBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D451F01562;
	Wed, 16 Dec 2026 17:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441185;
	bh=6onlutUxx5ZXX8rDsr37zDx5pDSgrDRW7NQqQH+aHM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZI+YlBw4KoxtuA0mbpq8w+LoergvezpnI3Y7rExFdhL8abO0ZJnihsQVWbtBEMvq
	 30DdjZmz+4QbMISkKSchpz9n3mZaueaaL3xDPE3hUA3DPLxOwkqewRt1OW94LY4Qv5
	 gJUasvatsybSK4M77ej4/AoepoZMCGH7Y7C/BKAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Daejun Park <daejun7.park@samsung.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 333/747] ext4: dont cache unzeroed blocks as written after a failed zeroout
Date: Wed, 16 Dec 2026 15:46:43 +0100
Message-ID: <20261216145314.968355234@linuxfoundation.org>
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

From: Daejun Park <daejun7.park@samsung.com>

commit 79906e00636e7e7831489e9c6a53dad1ec7a3399 upstream.

ext4_ext_convert_to_initialized() may zero out the blocks before and
after the range being written and convert them to written together with
it, instead of splitting them off the unwritten extent. If
ext4_ext_zeroout() fails for one side, it falls back to splitting the
extent, so the blocks on that side stay unwritten in the extent tree.
But zero_ex1 or zero_ex2 keeps its length, and ext4_zeroout_es() still
inserts those blocks into the extent status tree as written.

Until that entry goes away, a read of those blocks returns whatever was
on the disk before the extent was allocated. A write to them is mapped
from the cache and goes in place without converting the extent, so its
data would read back as zeroes once the entry is dropped. To reproduce
on 4 KiB blocks with -o nodelalloc: fallocate 32 KiB, map the last seven
blocks of that extent to dm-error, write the first block, restore the
mapping and read the second block. It returns the old disk contents
instead of zeroes.

Clear the length of an extent that could not be zeroed out, so that
ext4_zeroout_es() skips it, as the comment at the out label intends.

Fixes: 308c57ccf431 ("ext4: if zeroout fails fall back to splitting the extent node")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20261008-ext4-fc-zeroout-v2-1-55cab1e24fa3@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3684,8 +3684,10 @@ ext4_ext_convert_to_initialized(handle_t
 				ext4_ext_pblock(ex) + split_map.m_lblk +
 				split_map.m_len - ee_block);
 			err = ext4_ext_zeroout(inode, &zero_ex1);
-			if (err)
+			if (err) {
+				zero_ex1.ee_len = 0;
 				goto fallback;
+			}
 			split_map.m_len = *allocated;
 		}
 		if (split_map.m_lblk - ee_block + split_map.m_len <
@@ -3698,8 +3700,10 @@ ext4_ext_convert_to_initialized(handle_t
 				ext4_ext_store_pblock(&zero_ex2,
 						      ext4_ext_pblock(ex));
 				err = ext4_ext_zeroout(inode, &zero_ex2);
-				if (err)
+				if (err) {
+					zero_ex2.ee_len = 0;
 					goto fallback;
+				}
 			}
 
 			split_map.m_len += split_map.m_lblk - ee_block;


