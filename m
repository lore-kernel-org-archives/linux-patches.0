Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441555;
	b=Xd6EvLOxdo6qflMzYAO3PRGnL7PnOzXusr3g+daQv5GdVhAm/VFvyDUV2FBFnL/iaaRZ
	 R3X+96thVe+vgJgBJrI/3jzRUHlxL9R7IKAlPeDi91KhPjBC+fsa/2iWVh5pHASugfVhP
	 kenMALrkUva63VUpRXDygslqLuqIF03A3V+m7OJuVuTDvKvgwiePaBto3b6nNRlE8YU9h
	 CNu35S80s3qmVw+SFReaWIcIl5QcQsR9yZnYBwNavHBJYrwbo1XIYfKUQRFBDowjdD5hF
	 llOWTIDo5HTEeqQFukFFv7E3hs4tcL8zUztt1qSPPatuZetr84EfEgTPJ4+hv/LtnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U3JeSyLFYY4M8EE5UQDCfnspynUImblNNmJwXQcvHY0=;
	b=M88gDZJyaCrJSA/FPrJAJwz0ADi6b88QltCPEc3Zbvjw4H8T5MN0YCYpxGt0iI6l1NO5
	 qFi3oiP5+GCiKLaVcJCbwd68cdX/sOIDBc8BJEGMlHWWDLTvacVXvS4xuF4NXhnoUT8vk
	 /2vWb7gaz+67iK/3c64ZHoAMxbL6i5v0/bkuoipNhZqH1gO+2WRILM/3QIbpImNxfYW77
	 nU3fXMgSlNiEfzdPVH7VnkvNvCOZdId4pxdBQY+6dPfXHKwuGZtXNsjdF+ZUtkTP3Gd+8
	 xmKUWBLwQgpQHr8wNNy5jQisLxYRfcSObc7bDzrpLjgW7xYV3JxHqfYPMftX5chFMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rpcRIr/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8FB606A320;
	Wed, 16 Dec 2026 17:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rpcRIr/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B85A1F00936;
	Wed, 16 Dec 2026 17:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441555;
	bh=U3JeSyLFYY4M8EE5UQDCfnspynUImblNNmJwXQcvHY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rpcRIr/mBmUZmAMcqw7lMwPb+mFyLQ1ODnCtlXPYGwR1YxjC/cTGZfpyL/7sd3J+N
	 Gi2/CGcNCstNty0Ar/DHbHcNdtY2pxldoqsdAlytTD9yPP1mc7MTswR1y0mfNMQkKL
	 z68cnypAhDlV1OgUOcPqIvnLUbx/GYmQECZbFjwA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangchujun <zhangchujun@cmss.chinamobile.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.12 429/747] efivarfs: fix off-by-one in efivar_validate() variable name matching
Date: Wed, 16 Dec 2026 15:48:19 +0100
Message-ID: <20261216145317.630721504@linuxfoundation.org>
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

From: zhangchujun <zhangchujun@cmss.chinamobile.com>

commit 044f27a852ba0658da793f9a45feb9474974674a upstream.

efivar_validate() passes utf8_size + 1 to variable_matches(),
including the terminating NUL in the name length. However,
variable_matches() expects the number of non-NUL characters.

As a result, exact-name entries in variable_validate[] fail to
match, causing some variables to use the wrong validator or
bypass their intended validation.

Fixes: 630ba0cc7a6d ("efi: Fix out-of-bounds read in variable_matches()")
Cc: stable@vger.kernel.org
Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/efivarfs/vars.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/efivarfs/vars.c
+++ b/fs/efivarfs/vars.c
@@ -248,7 +248,7 @@ efivar_validate(efi_guid_t vendor, efi_c
 		if (efi_guidcmp(vendor, variable_validate[i].vendor))
 			continue;
 
-		if (variable_matches(utf8_name, utf8_size+1, name, &match)) {
+		if (variable_matches(utf8_name, utf8_size, name, &match)) {
 			if (variable_validate[i].validate == NULL)
 				break;
 			kfree(utf8_name);


