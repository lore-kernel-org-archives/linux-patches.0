Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438829;
	b=jqtONKZKM+ayQJCo4uUzRGdj/Q0XC97N/7CizV/QMm7pcSKPC82iL1UEIBUHdPy08JGz
	 U4sJNzJuqbQfzdHFIBe2BkQzSFSnMzhVzVuJINaJ3uxvkv7fuZ5t5/ut2FLfV/y/fmVEJ
	 RpJdA6nPzf1ilhauYLHvtdt6YjLeWmRk2DYBaTyj/NhctKoz9acQPkjgwsImxMd71uevH
	 X04vYbhzfzKXDuH3ZtWY9mr+j3iXkrCsaFz8P4PBQJIfpCQ/wCML5vdSHvDQHmHHK5cqB
	 8CizOX9vksKci8nsNJ/cyu6/hG34b18y5VXGOrsYXITHBktwgpY40SbQcK+TPj5temw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CoHaRNt/eVa+PXBqIDjGwNXG4cDfXpFpyDTYhL9Xtf4=;
	b=YL4ZMSooca1YBmIN/KDEuJKr/9ynMwolCJ0TWB1BUPf7n8UFEtds5b5pv3W32c8Xq0I3
	 RVfj4eYwAHhXhDyp8j47TVxB1V7F2LkVi2OGehV5L4kyH4Qpyl2n/KXRCVTZ/+NibEqfM
	 FfZ0zMc81PqZ8UdFlimufGDacZmaCvqmZN3bfk6aECrFzPmUjPx3ibWKOVACm2/PNABVt
	 gg3P9KOulzTrxNptL8BSvrIHoZzz5LZ6VhyNyQm21EctYeuHvrsYPzsyR2mTJg/Orwi+/
	 8P924K5q70yy0+PMC6QzdVQFMYy6ABw0fF3e3eSnrYjM2SR2Tq87jMGDlkLIKPwH6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esczG31R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358AC606A31D;
	Wed, 16 Dec 2026 16:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esczG31R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886BE1F00936;
	Wed, 16 Dec 2026 16:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438829;
	bh=CoHaRNt/eVa+PXBqIDjGwNXG4cDfXpFpyDTYhL9Xtf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=esczG31RojK6guu9oEzkFUpy9TSsZHRMEiaMzEmGEpQ8WJ5BTBdGa1fE2VEjewHCN
	 O06TSHwtFOAiQ5EdFAt8WBqFQdRq2I8ThOYkJy4pdlE03JTgy74s24x1Txo46ZLXja
	 SeF0IUPvhqBGImgig2vfhaIVcJ7p2LyP0wQo8q9o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangchujun <zhangchujun@cmss.chinamobile.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.18 483/986] efivarfs: fix off-by-one in efivar_validate() variable name matching
Date: Wed, 16 Dec 2026 15:45:42 +0100
Message-ID: <20261216145340.614768418@linuxfoundation.org>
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
@@ -273,7 +273,7 @@ efivar_validate(efi_guid_t vendor, efi_c
 		if (efi_guidcmp(vendor, variable_validate[i].vendor))
 			continue;
 
-		if (variable_matches(utf8_name, utf8_size+1, name, &match)) {
+		if (variable_matches(utf8_name, utf8_size, name, &match)) {
 			if (variable_validate[i].validate == NULL)
 				break;
 			kfree(utf8_name);


