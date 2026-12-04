Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386908;
	b=SsvuKh7M8fSOL1a17tYJwdwoel1muy5pAlJmEGmNUQFf4jfgNcSDA3SObT3xD64tquPa
	 UC7ZjW+Ip3LMOhYZDvrb7spfQ8qS97553H0nq01mPBuZlmuI0mP1eNXDGVLOqQkmdefBo
	 Ecpypi0GVAqTZoydFI46pSJQb5vOaZWzn5u/8ngFdVigg55fDDR/T+pi0rP/2AWaF+jJa
	 2gF+IjtUH+3kWk2s0/i9SODDTyBGJD3/aPnYvgVQWiWg1Vo4vALq+ubKgCZYgFld4Amgv
	 psjtq6fe7F6TlyPZ0wCRlbuOaiJ2mQY0cSbZUAE8CKxZRPKC9/Of3oVXUYjBlALQqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z8AHo6Wi3oP8mOTlKoigVYaezlKwUPpo4PI5jb87Jo8=;
	b=qO2FHbtfWRvVthg+15sIxQ/7peDq778fU8mpJemn9aieDJO2jx2rFVehqm9zm2oa44li
	 MwMjGa/q6AQcQoAkA7dTyACGzahbSoojoolYtsaVUb8/j3cz1dNmxw9lWWiY1tclDrVBI
	 0u3Vkxmiv2MFRelUDZ4iuaGCsTVX0pXHNV5sEgc3A7PJTTgV99K0flH7VFZqIKZVWfOjx
	 8mcABH3EOi+V9XIBDNASKE68SObE2EflxJ01eU0ZCiD4BsO/qwxqUhkWKW6mhHhVEdpOX
	 NT++Jvg/o+mGP8WQ8lbbEbtF9ODcOeqjVdX5njnZFo6qY6XaSF/JELwDY1b/LAyoC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VZXtu3Qk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34C0606A322;
	Fri,  4 Dec 2026 12:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VZXtu3Qk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E56E1F000CE;
	Fri,  4 Dec 2026 12:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386907;
	bh=z8AHo6Wi3oP8mOTlKoigVYaezlKwUPpo4PI5jb87Jo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZXtu3Qk/nWsbA7lsr3mnzvGQCSRJ4xgwEiTUABPBTV+DrNsJ/KsLyOqnlaox9Ryh
	 FUa8mgKbaeYy9OF67C/aWGJgO7RAgmCfx7vIhrnX8hciFD5QHOCYMKR8zS9p+HJZjV
	 EtimFxfPuSMaznBttn2zdN/RbFKG4oDz2SK6dbWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 1156/1167] ext4: fix OOB memmove in ext4_xattr_set_entry
Date: Fri,  4 Dec 2026 19:09:43 +0900
Message-ID: <20261204100732.298685042@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


