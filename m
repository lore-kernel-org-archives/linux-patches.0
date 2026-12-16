Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444950;
	b=H8/igoFZbfuJ3bhJGYiQzd4YGaoRFqBwhnByyoe5Hz196aJ5Aw8UVeV0r3PKTCaFdki0
	 6Vh6/v2C6kGKhTYAdrCqok5rgII4PtFU+T769OC3wZ0hN6VEk0z2u8E3rzEr5jVhA40Yj
	 Unc6+ZcYnj88qDbJZV2y/YezbLrNGogVnwn/TwplSZwoiL++gMFrw/JTnZ9q00cDZk+nU
	 2FW/3ZYBjzEp3h6r8naDZBBXcNCQ/NpPWkVVXbQlHcYDfL44vG5H9VHYedlWjysMFTx1g
	 vXJWdXN1cc80FdGb0gl+w3qwUpBnKwYRANmWm7sxTX5X0WqW/YFskfje15XINI2b8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oJfRTC48K44WL78JlNbN52lubw/cwjXre/Wce83qhas=;
	b=i/bE6d6t64rYtEo3KHslWxehS7sf9tdVaKdI317p+iBUeGcKS+wrDBv6Kqs0BmynnSYN
	 jYb6qvMJZEJH7lY1PmE8pMKZllSD79/21BpkdMHiOD3ubw23yGb1S64QfLMuoIFU0FvmE
	 0Sc98SgWZKO2FEUqTeAXdGbu9pF8MIr/CJd1P55bfpdYqP9dfxx/+ppKBhHAkQj8sKydp
	 Fcq6lppX6HBjfCduGHzb3U8j0lY22IyURU9ssb13mii/pz/xeY7LxvPG/6OJhh3uc2V+X
	 VH9ji4wL9x7akc7nijOPWLEJwEwEIOgr6WgZDWrjB7dnooDcJVklcooI/I0xnUh7Brg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwQ+KipD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBA5606A33C;
	Wed, 16 Dec 2026 18:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwQ+KipD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F621F00936;
	Wed, 16 Dec 2026 18:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444950;
	bh=oJfRTC48K44WL78JlNbN52lubw/cwjXre/Wce83qhas=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwQ+KipDwtOUZvJ9qjZHFFIi5Lv9Tda5wez8O4REV4KP4bwLhxHQwwsFf+m5Y+gxF
	 yKl1Q81YJsxnV0QE2DLzM2Hd69TRHV0gFUuVGDewGtTtO8Az5ebgKQg/k0WF73J5N/
	 gK0B0GfdZ9VubPBxyTjBbACN6/xomG84FjpMQoRw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.1 251/540] ext4: fix readdir position truncation on 32-bit kernels
Date: Wed, 16 Dec 2026 15:48:28 +0100
Message-ID: <20261216145253.166558645@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhan Xusheng <zhanxusheng1024@gmail.com>

commit c966757ff80fe8407e2e3acdd720964769ddf937 upstream.

In ext4_readdir(), the directory cookie position is rebuilt with

	ctx->pos = (ctx->pos & ~(sb->s_blocksize - 1)) | offset;

`ctx->pos` is loff_t (signed 64-bit), while `sb->s_blocksize` is
unsigned long.  On 32-bit kernels unsigned long is 32-bit, so the mask

	~(sb->s_blocksize - 1)

is computed as a 32-bit unsigned value (e.g. 0xfffff000 for a 4 KiB
block size).  In the AND expression with the 64-bit `ctx->pos`, that
unsigned operand is zero-extended to 64 bits per the usual arithmetic
conversions, yielding 0x00000000fffff000.  The high 32 bits of
`ctx->pos` are silently cleared, even though directory size is
allowed to exceed 4 GiB on 32-bit (s_maxbytes for ext4 is many TiB).

When readdir() crosses the 4 GiB boundary on a 32-bit kernel the
position is reset back into the first 4 GiB block, making the
re-validation path re-enumerate already-returned dirents indefinitely.

ext4_readdir() reaches this linear path for non-indexed directories, and
as the fallback after ext4_dx_readdir() returns ERR_BAD_DX_DIR, so a
directory large enough to cross 4 GiB can hit it.

This is the same class of bug that commit 3dce5bb82c97 ("exfat: Fix
bitwise operation having different size") fixed in exfat.  Cast the
operand to loff_t so the mask is 64-bit before the AND:

	ctx->pos = (ctx->pos & ~((loff_t)sb->s_blocksize - 1)) | offset;

64-bit kernels are unaffected (unsigned long is 64-bit there, no
truncation occurs).

The truncation was confirmed with a freestanding 32-bit test program
mirroring the kernel expression: input ctx->pos = 0x100000100 produces
output 0x100 with the unfixed expression and 0x100000100 with the
cast.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260806022044.167962-2-zhanxusheng@xiaomi.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/dir.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -250,7 +250,7 @@ static int ext4_readdir(struct file *fil
 							    sb->s_blocksize);
 			}
 			offset = i;
-			ctx->pos = (ctx->pos & ~(sb->s_blocksize - 1))
+			ctx->pos = (ctx->pos & ~((loff_t)sb->s_blocksize - 1))
 				| offset;
 			file->f_version = inode_query_iversion(inode);
 		}


