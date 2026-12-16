Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435537;
	b=bzQyYjvivdjFjOSR1Hj0LHP5o2SOMF9abt4g8fWhL6WfvFVRJkTmCqVCIsgxcRHI3ydr
	 KPvZNr7MHDnexNmzKoVW/+EvaIHYvTpvJuf9UM4xGFTWF6SMTC39exHiqKGcwISA9lY+T
	 5qkDwlmuo4cLYmxpW2WACcu8VuYKecBQgr5j7UyDjNTDzPB1yOqDQvI+AbyLsOmctouKL
	 CoJfm3oLHQVgbKfR5ahw9kxMme9n0er84EOEsCIordEL7B9j2LIgrkC1GTR4gnRV7QEgV
	 lzAhOTef7npqOaQatvbG1Rwd5igbpuPf45ikLfraa08CbJtXIoEBp+w32UnkPz2fIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1MpjA1qcFF1L0kgSTYPGCO6TqsGSoD10aRUUKyocEgA=;
	b=VwnVjXgl34Rg2wYVLeMEStDTWt3dc7l2TdDE8oI5xp0Uwkd6K7c21iiHbimsJ4pt9671
	 116kC3OTmAd9Tp9v8Sqw3JglsgD30gWHSjwPlRZHN/Vs41hBNgdSLEp1IbNYPmzhXR7gu
	 tt0rD9gtJL/l19KlS51Y9vhjYG1qVWQVR1Q5q4/jOuca8p8SnLl55WkJxwBjT7DDFXNAq
	 mdA0OXMrKo8XZLQwE7HJ7GrqnpcgxntP5kZV64gwYvvSmKGDPTyuYXzfsa1NR5VXO6UZS
	 XFNvrK7wkSlTpi2QuS8j/nY0Fas0TKHvMor73zBYLzdPsVoLmjJKTVB4aifwLX3teEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tC6nq37A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5765606A32C;
	Wed, 16 Dec 2026 15:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tC6nq37A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2471F00936;
	Wed, 16 Dec 2026 15:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435537;
	bh=1MpjA1qcFF1L0kgSTYPGCO6TqsGSoD10aRUUKyocEgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tC6nq37AYksDBKKVOMhB84P8pgp8fnkTQXV21G7oO4dl9vR+n1S/pMvoMT4SHUrWj
	 e0uwvnBlTgPd5jb8X+ZSqAv6t9re4EqWlVZXSP3BqkLsYL0Y1ANxyr47QXaxi+zBkv
	 /7+AKxyG33GiNA+Z4Lj66S9pEij/Y6oKDlPDLth0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bingquan Chen <patzilla007@gmail.com>,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 7.3 0734/1124] usb: gadget: configfs: zero-terminate Unicode property data
Date: Wed, 16 Dec 2026 15:47:55 +0100
Message-ID: <20261216145401.165056219@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>

commit 7a7d9a926501ff2c7a11d5cbd86d20b305b71bea upstream.

Unicode extended properties account for a trailing UTF-16 NUL in
data_len.  The show and descriptor paths consequently consume one more
source byte than ext_prop_data_store() allocates, exposing the byte
immediately after the allocation.

Allocate an additional zeroed byte for the source string.  This preserves
the descriptor length, supplies the terminator expected by both consumers,
and prevents the one-byte out-of-bounds read.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Reported-by: Bingquan Chen <patzilla007@gmail.com>
Link: https://lore.kernel.org/all/20260421141010.5607-1-patzilla007@gmail.com/
Cc: stable <stable@kernel.org>
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260915040725.2421387-1-qwe.aldo@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/configfs.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1351,9 +1351,10 @@ static ssize_t ext_prop_data_store(struc
 
 	if (page[len - 1] == '\n' || page[len - 1] == '\0')
 		--len;
-	new_data = kmemdup(page, len, GFP_KERNEL);
+	new_data = kzalloc(len + 1, GFP_KERNEL);
 	if (!new_data)
 		return -ENOMEM;
+	memcpy(new_data, page, len);
 
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);


