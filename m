Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386604;
	b=rkZHUjIh+DWIlprjUbDD2oG7301nYR2Zkk/gjcFuOlGKlwvtO02+uqN0e8+T8gThi6w3
	 hzSTjGI+GM3HlQ5rCGTOmjEutkA28O82UyvTbb19xKQToGi6+sDO9Sren/e/I3gLglMTI
	 zNIb1d4I5ABbuUKUgOBA+aR2KYOct2oCPIjH2geduvccXxligwZEMNyT5Uu3HXqiTH1Ma
	 1bkxY90UpRQSpWdo3miXccwCw7OfLST6EXdlUbEeZFweOAotAv1hOiPgQ8zQHFsHTQeCC
	 XfAKnNj9bD/x9VW93/gD7hy9Qpo8knkByrw3wlrruQb/qrXyTZmZj/mCeqUoOOrkdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u59TRLRPakPg4z8fnS/F5iQ/d9/AIhndZZhSqnlaI58=;
	b=YshmSZeRiBT3DkZEcWNoBkfDCsqMmOGoPmAJSbfWUZdpQ1b9JSEQdLwd78kOvCnrUTQz
	 0gTI+kH7/J66UHfqq0CQeOzD1dt9hksRBzT4I8hxr7qyTdtpRpOSsPG6UqblnHZJGemft
	 +/k2FS41Pfg3zLd9VJwAJB1+e3v34FEV45kV1PRu/fCnVBsO71YMNrQDkp2o/9Ijg5Vlc
	 77oIvM8vPurrR1M4/A0gbO41IBn9e0b9J+x0VF8/abhHDITL9RYMPi/18ky5bnJ5qeXgq
	 WXQubsTNhvQvSUAb0iur+54HrrdbL8M5+qJU3a4ZdsDjfBI4NL+mxM4ie5SChbV4Qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+38SRlu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5746606A32C;
	Fri,  4 Dec 2026 12:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+38SRlu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36A21F000C2;
	Fri,  4 Dec 2026 12:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386604;
	bh=u59TRLRPakPg4z8fnS/F5iQ/d9/AIhndZZhSqnlaI58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C+38SRluwKrkVP2mJ5TWPcQ5Qe5je9wO5IHX38AiKX1ipmXdpM6YpWlS39YDEiXlp
	 mIrgtMBRdWKVtzaMPDCobcsnXBJ8TTx2lqdHxq4ihGTJ7nESe3f5C9W01lIjZE62j8
	 nIlLascjZMPUofxKEMnX6AuARBpDj52kF5b9sCJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.6 1035/1167] fuse: limit name size in listxattr
Date: Fri,  4 Dec 2026 19:07:42 +0900
Message-ID: <20261204100729.160479915@linuxfoundation.org>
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


