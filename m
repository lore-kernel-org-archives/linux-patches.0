Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441835;
	b=dIqVYee7dqEhn26GSSfZybgPwVXTHpeuMKDFTWURUyIoPfGWI9pMbkeQqHaSvYQnY1aQ
	 X+271cLGxf/UWO/mLWUiOuDGB+5JyZ9qZGs57tHgP/A//TYDQMsfXjKrenVbXN4QDc+fU
	 p4lngwp/HgxyV5AqK+HzjsDq2Lg2jyITXt3OktWPhoSR0LCMQn8HwhlYRlk6Z0qXXWxAh
	 i4pshyQCoVAUDXtusHKcknyejdLSiO69KIQyRK1g3DfdGqUEH3wmfWd8DJe51ZdGTgCzc
	 EPE6FadpJPD8G3p/rp90mdLBOq7y31kUVl09PFD8Cnsxn/dZ2DW8zZlrVkdWiREg1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eUOORvCUy64Uaza0m/mfzhbOWIk3fIgf5Cw8i4Xww0U=;
	b=4GXZHT6Kx5zY7W2PKvPpvBuB+YC6+QZajTedUkrKOkJm0JNtak4UIv8WMO2KGXr14A3N
	 FPCd0CiCblXlDvF18tkhMysEf01EyJWdv6GPkXY0/DWiAI1w2bDGvg9IxPbZ7sk8InnVX
	 fABKqnnhXfEj9TSBSgCltt+3CYyEXcypn2IcXryGVK7RXsT68++ot/1TeEidS2kKBMPVr
	 hxBh7bX8ScXx/TOhE0yDn8d3w1rN18a70TWc//ydN1uwcrPydWIWZcupqpiR/D/q4T02b
	 SZWEg0dz3nn5/WVZnRCEOfXJfXsoFFhvKmfQ95IQ3IexZdOC7Y3gxrO+VYO7u/5j2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iU+RJ7sY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82983606A31D;
	Wed, 16 Dec 2026 17:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iU+RJ7sY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BB81F01562;
	Wed, 16 Dec 2026 17:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441835;
	bh=eUOORvCUy64Uaza0m/mfzhbOWIk3fIgf5Cw8i4Xww0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iU+RJ7sYMwgVQfWCULhWARmT6I6wH4CGK+bZL10/IGv780PcIIHGda6N/Yucf6EDB
	 ChnlFSJ/cTSRYjDH6CLNovuInKvfcq+ecrAynrHSHM0A/VxkLuc4FaBOJYgeHrrDKl
	 NIj7xYoh+SvkK8a6X3Rex9YLbrnQdwVTG4+dfvBE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bingquan Chen <patzilla007@gmail.com>,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 549/747] usb: gadget: configfs: zero-terminate Unicode property data
Date: Wed, 16 Dec 2026 15:50:19 +0100
Message-ID: <20261216145320.590639755@linuxfoundation.org>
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


