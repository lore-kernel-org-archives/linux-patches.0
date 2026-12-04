Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384202;
	b=F3gBu9ivW0IgmTNclcyWOkhd5MIXPNN8HDI/NcHw2eeJz4AeHdMsjycg8QzoJNJgzDRo
	 smfxyyq7TqSkmtnKfIo/+bI2f5e2D3O0Y+knZgn5Hia3YbgTY0j50K+y0QMG3Ux/7G3Xe
	 fn0eKIWc28MqwmCP7DNoCj4W9ljFxrjpvo2iS52yaT11zKYm/wAQ6EyoV96Wng7M6qcAh
	 x4FzPPovAMyFyumGRowd8hEy3zHgsIie9rQVLUfCXFFhFntOLsNT8omlmxyuIihsL5ELy
	 1ujhrEpD9DI9NFLcbwFsj6eONhOy73oXp+cko1slKbkkxbajX7a3dzjObaTQVY4Sy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E8beupq4SxcvSkH7aW0d8IXtpKmb4Re3R9nUE1BgkNY=;
	b=kduOMB4TvSNnxAyIYjEvjf6T4l3RenUXLH+56oIzSv4ut3Uiqpg+Y/Feqttn2EtWhTqi
	 43ojvo0nzGt66dDJ8azMPbF1XPuqsJO3Q3eBQaVfVd5b4852AyVopZx2nnq/S2XwTecty
	 nUIU7K9MsSOr671mNGZ3gnDoBVj9WicIbGSBgKI1ZivQ58ibQ98ITtEcKHSJfqjWFZdBa
	 kjLxwHtJiqysofVwaLD/9cNisezsRyDDOtyQsYt6HI4ssl71sC1S+KO4s71v7HKb6AoEj
	 yNmoG4eKxNx8/idFkmf5xoYgVYQgCerf/27GV3EOue6X85WCTBPP1MT1TpaPoXKlMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TaXSuiYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20D0606A322;
	Fri,  4 Dec 2026 11:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TaXSuiYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3ABB1F00897;
	Fri,  4 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384202;
	bh=E8beupq4SxcvSkH7aW0d8IXtpKmb4Re3R9nUE1BgkNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TaXSuiYgakq55oDVZdXI+U+2DK78f3YFO4VFwbK+Oh/7qWVBgzfF32pelTFvmrJRI
	 xuBdIQraR9ZHDCmue9Q4XSQY4BYW5dEyxx97vfRVkEU2z2Itgzs8yR4Se+ieEDgWm9
	 TAZ0s8ep6t7NW10s4zOuWxIHo3//1+C/la7MRdAc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 539/555] ext4: fix OOB memmove in ext4_xattr_set_entry
Date: Fri,  4 Dec 2026 19:09:42 +0900
Message-ID: <20261204100629.165758853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Zhao Gongyi <zhaogongyi@bytedance.com>

commit e290c77088e6f829f7d1d88c915f2a2fb22241e6 upstream.

A corrupted filesystem can leave an inode marked as having inline data
while the system.data xattr is missing. ext4_destroy_inline_data_nolock()
then asks ext4_xattr_set_entry() to remove an entry even though
ext4_xattr_ibody_find() left the search state at the insertion position.

In the syzkaller reproducer, the old xattr value offset is smaller than
min_offs. ext4_xattr_set_entry() then computes val - first_val for
memmove(), the length wraps to a huge size_t, and memmove() can run out of
the xattr buffer. This results in an out-of-bounds memmove and a kernel
page fault.

A crafted corrupted ext4 image can trigger this while inline data is being
converted out of the inode. Treat the inconsistent inline/xattr state as
filesystem corruption before updating the xattr entry.

The issue was found by syzkaller and reproduced with the generated C
reproducer. The crash signature is:

  BUG: unable to handle page fault for address: ffff8880074cf000
  RIP: 0010:memmove+0x28/0x1b0
  Call Trace:
   ext4_xattr_set_entry+0xe2f/0x1e90 fs/ext4/xattr.c:1761
   ext4_xattr_ibody_set+0x3d6/0x5d0 fs/ext4/xattr.c:2268
   ext4_destroy_inline_data_nolock+0x288/0x5b0 fs/ext4/inline.c:467
   ext4_convert_inline_data_nolock+0x178/0xe80 fs/ext4/inline.c:1222
   ext4_convert_inline_data+0x52a/0x610 fs/ext4/inline.c:2083
   ext4_fallocate+0x1a0/0x3ba0 fs/ext4/extents.c:4752

Reject the missing system.data xattr before destroying inline data, and
validate the old value offset before ext4_xattr_set_entry() reaches the
memmove().

The crash was reproduced on unpatched 7.3.0-rc3 and 6.6.122 kernels. With
this fix applied to both versions, the same syzkaller C reproducer ran for
120 seconds without triggering KASAN, Oops, a memmove fault, or panic.

Fixes: 67cf5b09a46f ("ext4: add the basic function for inline data support")
Cc: stable@vger.kernel.org # v3.8+
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Link: https://patch.msgid.link/20260918101249.43643-1-zhaogongyi@bytedance.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inline.c |    6 ++++++
 fs/ext4/xattr.c  |   12 ++++++++++++
 2 files changed, 18 insertions(+)

--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -457,6 +457,12 @@ static int ext4_destroy_inline_data_nolo
 	error = ext4_xattr_ibody_find(inode, &i, &is);
 	if (error)
 		goto out;
+	if (is.s.not_found) {
+		EXT4_ERROR_INODE(inode,
+				 "corrupted inline data without system.data xattr");
+		error = -EFSCORRUPTED;
+		goto out;
+	}
 
 	BUFFER_TRACE(is.iloc.bh, "get_write_access");
 	error = ext4_journal_get_write_access(handle, inode->i_sb, is.iloc.bh,
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -1708,6 +1708,18 @@ static int ext4_xattr_set_entry(struct e
 		}
 	}
 
+	if (!s->not_found && here->e_value_size && !here->e_value_inum) {
+		size_t offs = le16_to_cpu(here->e_value_offs);
+
+		if (offs < min_offs) {
+			EXT4_ERROR_INODE(inode,
+					 "corrupted xattr: value offset %zu < min_offs %zu",
+					 offs, min_offs);
+			ret = -EFSCORRUPTED;
+			goto out;
+		}
+	}
+
 	/*
 	 * Getting access to old and new ea inodes is subject to failures.
 	 * Finish that work before doing any modifications to the xattr data.


