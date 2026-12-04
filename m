Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382384;
	b=nwOjUmlu9G3HuPLkkIRGXBc4YO/OWObn0AfhEloCaf6fx66zODjsTpDdjjAFByxFOCHW
	 1eroj30lC/Pwt+yUJog+Q5nRch+Z5H8ucFZXbTb7x7302OSSFg9fsjqTC53PrNgChNy5S
	 EHyF7mBmx7TJpaFVxtZDMMrrHe+1FU+nDHbi035LUNyexXo9G4s6WFwalPFDCL9yIiC8j
	 uxOW9QBZThWm4HTgnAEp9a3ENMdRQz72+xCDB4mJFc4GKSYckesK5ADrm7f0CKxb9x67f
	 W/8rFLFLbNpzVqMmwGgFVJ/62UM6OUc35m76e+JoCvN1d6pYCsjdqP7H7QDMHVGY5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0TyO+sH3+Q8z4D+Ei5rJhgXE6cHBRAhPU12bgvM9lo4=;
	b=yQ5XLpW2bvHdwgLuu99dbx6ODZx2Cn8w8w47T+Qd1+vGXW7qMGQnVMlkfGBlceuk4BUj
	 6A3Jzj5Lzloo9omrV84FyAc903uGvCps8T6fXTt0cRGGUo0owaAveLb/X8EASR6VNLnbi
	 c10b31xv7gJMK3pUsd+KAgd9vxJx5y5u6fcSITGWpyi4IMqMWzbMyvrZC4c69E8JXp+uZ
	 2M6jRvr9nu8iQ0zafFsWHD9HTYvkz58EvIZllTtY9zAObN8Lm8ietlstxjNan6MEwIbMh
	 ZSOkrZHmKnb9kBzf8tZYrVfIiftQubu24gfYZUQdU0DuQ2j2jxoopQ4aiJxVA3moHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LsnYMY1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045F0606A322;
	Fri,  4 Dec 2026 11:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LsnYMY1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750CA1F000C2;
	Fri,  4 Dec 2026 11:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382383;
	bh=0TyO+sH3+Q8z4D+Ei5rJhgXE6cHBRAhPU12bgvM9lo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LsnYMY1ugzzW0M8LFwSPEgrHk6tndNZTJ+glPDGX/JeHCdgICROx/TTaCgMumpgFA
	 ZlCG3UvH1KIf9LATohp7KnOr0ensWZJzMupRVSieiaBNygDLpOhREVMcFxmxC5FYMx
	 ph6DEARAk0Hs/L/zxgGnnqJyTEjos6iUjyYKie4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.18 430/703] fuse: limit name size in listxattr
Date: Fri,  4 Dec 2026 19:05:29 +0900
Message-ID: <20261204100639.259485752@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

commit 7f7b822d09c5590defcc61a37ffbd5a3533ed518 upstream.

Limit the size of names to XATTR_NAME_MAX.  Return -EIO to the listxattr()
caller if the server exceeds this limit.

Fixes: 92a8780e1136 ("[PATCH] FUSE - extended attribute operations")
Cc: stable@vger.kernel.org
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/xattr.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/fuse/xattr.c
+++ b/fs/fuse/xattr.c
@@ -96,7 +96,7 @@ static int fuse_verify_xattr_list(char *
 	while (size) {
 		size_t thislen = strnlen(list, size);
 
-		if (!thislen || thislen == size)
+		if (!thislen || thislen == size || thislen > XATTR_NAME_MAX)
 			return -EIO;
 
 		size -= thislen + 1;


