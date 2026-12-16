Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442343;
	b=AjR/YDkGbEznpM6LxgZ3GzmEMHrSahR73j6lw0wNoVvoP4bekxzzc/fAGzUeZ242mRHC
	 X3q5wEE2b5WftOzYudW6izjie+MJefsQ8JOAdzNT2vCTmc8ZnwWnAlcB/5aNfmJ/CM6Kr
	 BJ0GcIZiZcJc9WI7FHvsfP839AngE4IjKl+8/+ndchglF0Hu+NLbABvXhhl0vY+eMeYRO
	 ZveTrjg6canp49Q0hYNuu+R7xacHFkFtNFt6r8XlUgR2X4jmEotDGltACSdXVl1Z5HTE1
	 UCOonGYMxblULSJ0DVrIRNP+Gay8zufwSlVEOlwaAPo80bJAekpAx+RXdmc+J14phbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7ZAoLM70xInh46JTzEG7de2Bs441Ry0QUxClspECfY=;
	b=UulGpra3KY3lx70r9IRtdQh4XgPKaUWdZfD/32S+pFjSMfcHULv2qCRk/4O366+2n8as
	 dZ1lvbx6V80RHdbQHHLw+tVRxEwU20mQkt8kq8WPTIrSk0eEhFiKQG0vvn1/XHqMTfPkk
	 tVySAv98M7TqMD9FqHtML6SHv2DFE9w6WfK/+ZtwRE1XMIx1iN+uxrbrY0GO2UKa1mX6H
	 z197GYPV4K+SWIjEs0+NhcttEGRC1zx5en7hAEDQfTp/Dnhq89MCNldbyPXRliXwEklfQ
	 ZH47/HlJnsufjA+zhb/pT4J3BRbHHZSsLG45I+WT2AVgrmunpa50kWb1WCiQ39WaT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U+rWs3uo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254E7606A31D;
	Wed, 16 Dec 2026 17:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U+rWs3uo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A52F1F00936;
	Wed, 16 Dec 2026 17:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442343;
	bh=A7ZAoLM70xInh46JTzEG7de2Bs441Ry0QUxClspECfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+rWs3uoSTZbMVNAW7jrekyspGwBawwZmgU6+H15MtaQxi2SRY//pidja9QvxrFyw
	 HfZXbXWhRUq0x24EMSmsSqJ+KGTfJ2+PMhnqTu41d13SevSslju73DH6fHQTUNh1Hl
	 0KSuiV9RmY3U+fWAVB3sEB4LSDoQXUSf8jB22l0s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12 746/747] smb: compress: fix LZ77 match length on big-endian
Date: Wed, 16 Dec 2026 15:53:36 +0100
Message-ID: <20261216145325.243120279@linuxfoundation.org>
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


