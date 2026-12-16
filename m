Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443086;
	b=KfvklBQQkGjXejHwAiTLfNLxgjLFpsakNDhO71NBaHWXr+FBRp22FsXZe0zDXpmyhCF7
	 N//VASdG9+568cshreqAFPUQxcfCAZGFpnNxmIu6AkRF65e0MkJtdFgOFQuDPx2OKEZnC
	 ww3WanbVnqPj3IpKN75ctrLOSPIF1YQKlKlp+LCHHyhYVkpvXc2I9My6AmtMuQiBYljuh
	 IE4lB5sfN5UzMreoq2UOXpO3OdMGUyp/l0Of1cBqIggnYw/vAMeLRmGFy1TzcmgX5Ovex
	 mVw2mPRGdRuwqWulojuJEdxh3jRsA9TV4Do/nk+k/pAZ8jsddYlMZLKdvRW4FX4h0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5/dHUNvnXXYK+WBwKBDxDKXpOKwNpiLxnzT34GdLwZE=;
	b=cU9cftBB+9U/LP/5uwET02mWPbylcU/BO6sxV/eXZU0fX5kX0F4A4db5JwEFF0btHwsz
	 FpbtK55FQpoPDwq4P62QkQrX6Bg7dCm5/HkQILv9/H43/o1WaelC1sX9djyr5YyQ/I+Af
	 5RVM2zMqEl2fqD7RAn1gsyB9lHOGPheIlXFOietG4oMQbhC68oBzPWk57Hu4+eTs3sEa3
	 x7I6lmaGAFAx/Je7On9ggBOq4w7oxP/CuDBcZrSRfPXCxbZlzr/+eJry1kKM9UDyCX7ft
	 7iRbl4J2jSkYn1LL1vGB92ZpzCiZe9FLiycZo+TJW4hIzeb7Q7drEHtC0M/nLkoxFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZatMaaMC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0A8606A31D;
	Wed, 16 Dec 2026 17:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZatMaaMC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED62C1F00936;
	Wed, 16 Dec 2026 17:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443085;
	bh=5/dHUNvnXXYK+WBwKBDxDKXpOKwNpiLxnzT34GdLwZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZatMaaMCtt3RbSKXenotDIWvQcyJW9k+FxJRY4PKglMx/AcyNSUCtwpIVNX4hj2I+
	 QhbwTVE3WvUZARaHn5R0+Ha2+4MoYxi1cV9xha9QXuXUcPMma/WvX9JpgLYNNyl48R
	 +o2R3h5tpLq298B8DZntKUVapVIn4XE51kVBOeCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Daejun Park <daejun7.park@samsung.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 267/631] ext4: dont cache unzeroed blocks as written after a failed zeroout
Date: Wed, 16 Dec 2026 15:47:23 +0100
Message-ID: <20261216145301.207242311@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -3671,8 +3671,10 @@ ext4_ext_convert_to_initialized(handle_t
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
@@ -3685,8 +3687,10 @@ ext4_ext_convert_to_initialized(handle_t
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


