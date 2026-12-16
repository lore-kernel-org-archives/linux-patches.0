Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443324;
	b=u4FFP18ejZJj5VWUp4C7v+S5Ztj0Dz8u8I3HfPBOYIoSFIHjX7rfzHzIsW7V+PDCJFYc
	 YlI2v08IBaww8Gh3kzZgrpCA+jirzd334rOf75Dr6gIBDZuLHEpLewt+6gGMl4nAFlFU/
	 +oK04jV5nObYkM2fWw8EFPylVJspH2V9tEqS8i2kVfRh127T/xE1Sg71LDMDKf5xPLkZp
	 cxwr0bP/bU8yYdVG8NwjL/NZN1JSQjbGyy/u1F3JjmvD4A7ZQxmtUh8ZMw6dPwB5Lp3w8
	 1EkA6vb9e7JocdnLlNMKkg/ppVpVqoO/e39o69rVpk08AeQHCnyfA5mkzXYgT3Di0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yc6GUwj3BVHIFV+MBhO+Bsg6dvZ6khirrupzY22FR78=;
	b=q+uUHVGsQ5EbuJqNzEfmDY9wbwPPTYlD0fWkXMrP/WdA+iu9ymYd0vtLqTk7yrL9wOo+
	 y78xxWM2s7GkE6fW5csiJpcbzdPgWgA7nF3+eaOkCdahcVpz03QCoxczk4OpViCWpEbdN
	 8iST0atXDiR1cl9kLZTsabZTuw+bkT5pIFiepjzxca64YL4GUDNO891/BPkjPDJjEAxj5
	 4q0hqivcFhdXRSYR39b5pzr0Yd82lXmTIqgm8mlqKGMo3RQGTjWrFBqA9FYirygfrgWgw
	 jUsEpom1k+tcudTelpioUjGEDcYkdneoSEy5DlAe33lBPPNDWJvtumUWQ8pcd5N6ggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqIvvt+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38022606A31D;
	Wed, 16 Dec 2026 17:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqIvvt+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7DA1F00936;
	Wed, 16 Dec 2026 17:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443324;
	bh=yc6GUwj3BVHIFV+MBhO+Bsg6dvZ6khirrupzY22FR78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqIvvt+QdOEJwp0iBA1Rnm7pXCzbUqZd8/bOI4Njyh9VGKgorr/beyTQriuHXV3Pk
	 Ux5pIQgYR7WjPP1seSZ6VcQ3caEM47vmDKxIzc/uMK+UZ2LbKZJA9xv8A3VYLAFLNr
	 a2835dOeTPlWDBqZ3Oy8BSNqFbOFuKKbrgPSAsq8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangchujun <zhangchujun@cmss.chinamobile.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.6 345/631] efivarfs: fix off-by-one in efivar_validate() variable name matching
Date: Wed, 16 Dec 2026 15:48:41 +0100
Message-ID: <20261216145303.274847869@linuxfoundation.org>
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


