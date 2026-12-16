Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440251;
	b=nwBgtVfmi3ha3YVEbQokXvo9aXtDAubS1OF3fxivnSto1ZhV8avrhVm6I9NNk1kqrK7e
	 zpiNRqiy5/xIK4Lo/1hqmxaZ1YzGaoz3XWBRkBLVHzOfqRA0JC/ub+49yAKQZImbkGpoc
	 X5Si34/BTDZB0oIX4w4ntQP8fGZ6iRy7dslHcdwiPsWC9FB/C9tW8Lxo4exHykoZTtusz
	 OXvZ7I/8QdKI1MibM3X24QVf4MYSS1/WfwVwoaO4qul1Rh3T2e1zU/9VbEuFYLBr9wCRX
	 zFL4v2cugm+5P4t3sY3lYd+rF6UokprmGJ8rn7h0jl1SES5dlyozI7W7TZMKGbofBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=559VXojif09PBCx6Dda93/djvLJY5wiPnf9YsgkGQRA=;
	b=YcaF3SnpDtrjrveMe31KdEAcAOB8eAngJyqKmDXJhle1z7NR49RgXIlVnEoe30JVArb0
	 kA5I1O4IxxkO9nHN+UIBiAWe6DuJ1gkMdtFddLBGCU+byM0dy57zWYb7muU2p2nnD7l/G
	 nnBHa7W9kadMqNJSGbhb031TznCqLHCj1vhVhdpayO8d+DnIg71/hnox4HmhYCjHnC751
	 8jgQPzDifw5Cidbr55efhN7xbmZn3KUVl9ImeaNItEbJ+YpU0Nr+Hl4XjRh2FAexmO7VG
	 yeOQ4EzwoKDduiVrxKxs2U3AV53mkFO9LP2OE4ngu6/4/0LfSiFQYj0UBnjiKrM5Z0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W5Te72Bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535A606A326;
	Wed, 16 Dec 2026 16:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W5Te72Bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B191F00936;
	Wed, 16 Dec 2026 16:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440251;
	bh=559VXojif09PBCx6Dda93/djvLJY5wiPnf9YsgkGQRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W5Te72BkZxwZEulQlGuXJStCOFA+HibwDKyGUny1Wr/aiXzkDr2mypbUZVVrZUnqu
	 hJphCKB6lFH1FQfSVPxTEzwn5U0Vv7BMtWHx1p2U0IfUppW+F2IzlKsJ1/E4i1WGjK
	 jPWAa95gX4PxOiCh/m55D3t+gCH6/gWfRFR6/lig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18 986/986] smb: compress: fix LZ77 match length on big-endian
Date: Wed, 16 Dec 2026 15:54:05 +0100
Message-ID: <20261216145352.634199453@linuxfoundation.org>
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

From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

commit 9b62aa64ed00237526f4ac67358d742e192c7a00 upstream.

lz77_match_len() XORs two 64-bit words read with get_unaligned() and
takes count_trailing_zeros(diff) >> 3 as the number of equal leading
bytes. That is only right when the words are read little-endian. On a
big-endian machine the lowest bits hold the last byte of the word, so
the result counts equal bytes from the wrong end and can be longer or
shorter than the real match.

A longer result makes the compressor emit a match that is not in the
data. A shorter one is worse. smb_lz77_compress() only checks that the
first four bytes match, so when one of bytes 4-7 differs,
lz77_match_len() can return 0, 1 or 2, and lz77_encode_match() computes
len - 3, which wraps. A length of 0 leaves @srcp where it is, the next
lookup finds that same position, and the rest of the input is encoded
as one match at distance 0. A length of 1 or 2 is encoded in 9 or 10
bytes while the input advances by 1 or 2 bytes. The main loop does not
check @dstp against the end of the buffer, because
smb_lz77_compressed_alloc_size() is meant to cover the worst case, so
input that hits this often writes far past the buffer.

ksmbd compresses READ responses, SMB2 header included, for any client
that negotiates LZ77 and sets SMB2_READFLAG_REQUEST_COMPRESSED. On a
big-endian server the header alone usually produces such a match, and
the response does not decompress to the file data. Most of the header
fields involved are copied from the request, so a user who can write a
file can choose them so that the compressor reaches the file data and
overflows a kernel heap buffer. The SMB client compresses WRITE data
with the same code.

Read the words little-endian. Little-endian builds are unchanged.

Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Michail: lz77.c is still in fs/smb/client/compress/ in this tree.
  ksmbd does not compress responses here, so only the client's WRITE
  compression uses this code. ]
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/compress/lz77.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/smb/client/compress/lz77.c
+++ b/fs/smb/client/compress/lz77.c
@@ -28,9 +28,13 @@ static __always_inline u8 lz77_read8(con
 	return get_unaligned(ptr);
 }
 
+/*
+ * Little-endian, so that the first differing byte is the lowest one set in
+ * the XOR of two words, which lz77_match_len() relies on.
+ */
 static __always_inline u64 lz77_read64(const u64 *ptr)
 {
-	return get_unaligned(ptr);
+	return get_unaligned_le64(ptr);
 }
 
 static __always_inline void lz77_write8(u8 *ptr, u8 v)


