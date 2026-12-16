Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445146;
	b=WGyfykc3OVhtivi+6ZkOu84myNBmiV/qi/bki55c77lJskHCSUwuxBz7/brZccntA77o
	 tXxTHuagKpkEF7ymSxeExO9VbJR26HsbkWzZeZ9yhGT0sHs+mWe4hwnAz7DSFGjWyF/wW
	 aG2sDQpIrD9KE14C9O9E2tTz+iCRsIU3RDiYzK8pZWdmSoS9vFGymHrzZHuiByTQBPnRu
	 0eXQjVR9f2cD+6ODDLT4NKovfNmo1VhZLvaFHgTwuAqQVPdlthJVlPzBQWsQi+dtSCFlS
	 QTIhrV2zNuYmLhpYCfa11EuNDT4Sri1tONWxtd7zUYfcUeYrivG8GIqTSfYn821txLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hYdYem9Kaq+jYsfL/aWQR646s/pKgYU97/6dbAQiJE8=;
	b=gUerwhm4FxvnsFnxAaF45qScM3PyMqn8/aVhGF4F8b68rNsSQL6fgfH0so07fJSBArQB
	 0lgZI1NcHaBNMDcxWzfy/atjWSibaovCSJui0nQLMwAEWxsVeuHlCbd29iHmINNBO1Hre
	 4fgWvhFVxXh9taBzuhcZHJEW3SnllqmhI4xbebsLpJgm7oC4+NRtmBQKqkINXilDERCth
	 L21kt5vvi74PffAcUdCBKgPKZAagvzV8dSMk7TFCSXL3RxTx3i0pEADwpb4jaY4jDy6am
	 hRRzPEAJuVrO+exd4AzWDkYbIAn5dRoTE+7k8PvpwzS/pLoX2OOG/BUHPR584U2U9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uW5TZZ6e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89373606A31D;
	Wed, 16 Dec 2026 18:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uW5TZZ6e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7CB1F00936;
	Wed, 16 Dec 2026 18:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445146;
	bh=hYdYem9Kaq+jYsfL/aWQR646s/pKgYU97/6dbAQiJE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uW5TZZ6eDaglFBxG0+SUzhkMOOOHfro6IMBSTDoU/NWMxWg1sPml5P0cE1u8dMR0j
	 7/+t515FJD0DCvuNCbKB43QVUW1OxF0uCcHC4hzMbblLBbYnEi7n1iSJT0XSIC853D
	 9zlXMRnDSSO6Nx1Aak3xj2bbViVsTjzca01gd+xU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangchujun <zhangchujun@cmss.chinamobile.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.1 307/540] efivarfs: fix off-by-one in efivar_validate() variable name matching
Date: Wed, 16 Dec 2026 15:49:24 +0100
Message-ID: <20261216145254.744158230@linuxfoundation.org>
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


