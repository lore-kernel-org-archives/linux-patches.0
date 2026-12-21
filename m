Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868651;
	b=1XgUx9MkqmZhttDvIAwyil8FmEpDKLpYXT/atT5iW/fpKS+J3nOGtrKhqFNFr1r3uJmJ
	 KwHhU2sxgvm4c0X+vsOSfYi94B2qSXWIZVEdGt3n+/ZqkzSyVGBsbQbagy1e/k5xNJwUj
	 gL01KLpc+U7RwZZO+T1RJpOEXgVH2oUOU9biJRk2AHfqcQk76g6gb5nQXd5SS1M9NOC5c
	 rg4rQj4XPVkFTvEwp+veoTTYdmOikyp46yO89kAbPYGQxbQelui72N3M8fToQPKfB7wX7
	 ckjYYcBBk+Dkht+WnMWkR08dsG4M/MtPypiS0bZnnDCZL+BzRxNtYWQZ5ehgNg+MKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mwszC4yRCqvXXTG6f83GhO4E86H0Gf7UtZGol2JCeKo=;
	b=4ciXjHoAq9/FyaOv5qrB87ZF9LIMKHqRZxztv5urs7mt7cNbp4ruC3w71Jqx4a13zYUS
	 GsOPWudtLcM0z1ENgfjYYFkKczc6XGvEYmc2j0+/1e7/WRW9RHMmRfkyamPm0DAJg3abp
	 xpJ7MqmytJohK1fTruPEQRUZo5UoqjMST52KefO4Tk3jkAyVZuvs/DXwq+4YHvcn9Hfi+
	 83yKTHvRVptWdw5J5eIdwxc0vjXir2m62YAZB486LrjlO+BSvsYYKzhXlAcb7iuZsroo8
	 ME7m/Z/DB/hLGRAJpRAJd0IRXN8aneUhCdfcYe08wHKWLjQNPcCtTy1JhxisxI+3A/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tao997os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4792F606A31A;
	Mon, 21 Dec 2026 15:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tao997os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAF5C1F000D9;
	Mon, 21 Dec 2026 15:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868651;
	bh=mwszC4yRCqvXXTG6f83GhO4E86H0Gf7UtZGol2JCeKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tao997os3uJWDstW3+5KgPy0vamNfW1QywSiX6Mqiv51CoUt8Q8/TI1amw2YjMZvV
	 Ve661vDDLGpFE7AmecjtThEhXOB2cG2WOkatxME7qb/52OUjf4sqaT8EfQ5aDCIP/C
	 Ogl/6gT1VT4mf0yAPAM48dExdwhJ6XQKbKWqo9tc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 075/359] splice: clamp an over-reported sendmsg result in splice_to_socket()
Date: Mon, 21 Dec 2026 16:49:35 +0100
Message-ID: <20261221155107.750983605@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyuwon Cho <kyuwon.cho@skku.edu>

commit 3b6bee7159cf66ac984c6e357780f2e3d2ff008b upstream.

splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
bytes from the pipe and then releases pipe buffers for as many bytes as
sock_sendmsg() reports. A packet socket with a TX ring sends the frames
of its ring instead of the iterator and returns their size, which can
be more than it was given. The loop then walks past the buffers it
handed over and releases an empty pipe buffer:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

Commit 2d956723e82c ("fs/splice: clamp an over-reported write_iter
result") does the same for iter_file_splice_write(). Clamp the result
to the bytes that were passed to sock_sendmsg().

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Cc: stable@vger.kernel.org
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://patch.msgid.link/179607207060.562302.2730435649142138817@skku.edu
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/splice.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/splice.c
+++ b/fs/splice.c
@@ -887,6 +887,7 @@ ssize_t splice_to_socket(struct pipe_ino
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
+		ret = min_t(ssize_t, ret, len - remain);
 
 		spliced += ret;
 		len -= ret;


