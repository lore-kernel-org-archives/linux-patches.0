Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438577;
	b=E60gx1VqRzBPvgWnVLEMrEYNAoRY3b+S64jvAmxT1msT2QfAvNF4jwYhCl3e9lgx4mL2
	 nUjqOkQ22FiGf0oR5AIucO8Y74vdxRhGfvNw5rpfDfVLvqT3Zzq/hfBNRjcDQLTaWOjJP
	 8ni87g/RaEX6lNFXKc7Wb9r+eQoB5GcnwlC6bYNzf3OTZJc669MG0yUaCuWQ3n/tlI2ad
	 2GeXZxoLh8JBPk+RmW8ej+viYH98HH2xJQ4UNkgoOEQNQOVDTNuRgyHbmUu4EBD1WGU5A
	 w1y2mmBe5ZvlWUekCiRNqKp71Hj7ewW/xEXYnXGlWwcIn6UuERCTPQRKUsVxpSQoaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WtY0yoWGN6lbY7zCKWGG2Tp68Aq/kleRPpDxMo4e2Vc=;
	b=Ja4bNMTaOxc4W9gaY34OTO4PNUk3xECC6KltzDvJ58boZXWGSSJnAqQgSCBuugOCu5OM
	 BLFNdAtdNKZUPwfKBF6rl5QStSi8M3IqGE8B7VKmBGTsT4y+zT3R6Gu3FFr5DyuTKxrFn
	 vAO9gy2RbZgfryFA3VwqnZPSLC+yf8YktC9YyrbKFX+FyDum9lQ8+gS8nND4B3DjOe+8Y
	 c89BePwp8bXzLCuy4gtEhDv9mKLQpUTsqYUjnB9wnOeR7wP9zEDJA1xn9bZFKGatlauSO
	 aRQNCkANbrNXSL7dNcYLdE+Ks/SxhzWE/T8xX5FJK7LWCkvcZ9blORo7RIUV97OmAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5KohiNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4C0606A334;
	Wed, 16 Dec 2026 16:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5KohiNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D59C1F01566;
	Wed, 16 Dec 2026 16:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438577;
	bh=WtY0yoWGN6lbY7zCKWGG2Tp68Aq/kleRPpDxMo4e2Vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5KohiNaZeuuc1vg/Dptvveq+6QtZHeskpw9Q8WL5vRCon8WrXh+D/dcrSIQsOk5r
	 F6rRQ7nKtzJrU1ar/jiRv99ZoMTkSf7L52VKIuowyOOIuBgT8oZNfkNeWDjSS1poq5
	 P/fKddArdjFAOfHmDt0wkhghxFW2jUI73qgYdENY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Daejun Park <daejun7.park@samsung.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 354/986] ext4: dont cache unzeroed blocks as written after a failed zeroout
Date: Wed, 16 Dec 2026 15:43:33 +0100
Message-ID: <20261216145337.751284350@linuxfoundation.org>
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
@@ -3686,8 +3686,10 @@ ext4_ext_convert_to_initialized(handle_t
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
@@ -3700,8 +3702,10 @@ ext4_ext_convert_to_initialized(handle_t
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


