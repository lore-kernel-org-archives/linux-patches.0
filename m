Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389399;
	b=ZkCoh+Km+1AxG9NFgTbZTWrrubqR5+DctCXJ4HhuJlZJl1z+CHQLdG+/4lWsiPkmH5ZQ
	 D7DYse1tXm87knDFRlB0TZeZ9u7w2uGubC9cJK7IpM+alssBuyrnOX/i9ZwRbNPsY82iu
	 WfPBsNTZkfHPdq9zFTVuspGrTM1oORQd3ViUHZ8UdRMs/A44wBJZWIhYHh5dvdFXqF7JG
	 YKvpJZCaDIC4ZBKEtfybZjnus7xikC4KMO1DjqORn85MW0fBxE76pr5XR+2W8g1s8AGNX
	 QX/nZljCqxmj84ODjcp/Wu9AqMSH0dCZ33cnEO2bSaO9lzRojTHiWvAMkNoADgb1M6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTX3EysbW88Pc33I+i8DaDNwp3r4iKU/KNN0fF128C4=;
	b=IiPH7XktZ3u0wdoX70KvwUSowyzI8U03NTC83oKBsGO22Uj1OdFbAuVFuQxxYrLXpOyJ
	 acXXcZn5qOgG6vfOiqm5MDMIkAJ6X2oqbOeKcO4YcxQV5aTgLxPxdQxqrGqVpdBvUepeE
	 vadWFOVrH+Z/6yROYNAjq3d0+H/XACYXoYVU8fYxOFJRb5qCRG+lcGn5NhJMlhGGzV9RA
	 vU8aIvsMKTLykzgU4VOI2Ifh8PYdfd8EXi8TGjeyl7OiFbx9/zLckkXksdSSqUA6/yrqI
	 W/+Rpih0vSwWdmGwlSJPjiGigrLOvwwYh8R5W5jnv/br0wneuOr6i9obHUcB23tZn5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oztOkwjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D61606A322;
	Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oztOkwjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5652E1F000CE;
	Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389398;
	bh=GTX3EysbW88Pc33I+i8DaDNwp3r4iKU/KNN0fF128C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oztOkwjZxYy2HrALu+UasXnXevuEmQdzulgCEkim6ZSS7auyGqnD1a7zxK2PyoJ1L
	 u9RVpWe1p/ypsGF8ItQxjQvcn04nD0a0Y/GzcAz4qzEfbzKRREOLWl2PDK1zkabBII
	 6Mx5/gaj3hoU68vBJHjbsqYva1Q+t/z7e4A2G3Qw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.1 0936/1059] fuse: limit name size in listxattr
Date: Fri,  4 Dec 2026 19:07:47 +0900
Message-ID: <20261204100708.270839810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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


