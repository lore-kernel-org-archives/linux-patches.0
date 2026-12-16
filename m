Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439225;
	b=fpdSUQSC21RvvKYOxfMlSCB2CQLDFJuMq9US6BwN6BpO9q16+v6vV2N1fyTK9e7AZSMR
	 jt6QnEW5XmhRJYO/cXnBIMZJ6CaE5MB+u9ZGTd0ExpnlO0515L768XlGPaV9i/BvxPC6X
	 GNZME/aWN51HqvxfgCBRjU9eV0a48wu3L5ab4GCOiwusiw7XtncPeRPjXcJAJkxlFzlUb
	 nYUa6YpVBR21FdZtipLe+OZfQ8q62dwvmMhLHjNTCipKhozLLD1KbHscUahbo5J9cyLcW
	 h6XWIKITa8u41HO7gx+jUGsJyR0K6MBzHOFuWsLeL/zF8wE9fqotYmU9QOcGuAnKthA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VTrauk/e4yOE5TPCBnANWlJ+SwydYqkXPcufsq8XTxM=;
	b=4nTQ1Xco465S/Bty3m6DH0iZkq6XOTHVwNZL0uGcvh69EA0Klw78Thsxd+o8kkzx49J8
	 +DE7ySMU4H62p26j1xMkxmk4/TekxPk0nCHYYcZPgDFqkW2mLT0uui711eiJhNIEoCmzR
	 wNlVZJ9oUBvXqt27ImQPlTUJVB2uuaZMbCZZwRVIWvd+MSgMasSiNv5LyWpv3wjRbqx1J
	 X/TCpIz/r2FAmNrjLmy5OMs8NUGqRwlcI3zbdpxbNB3BYPSwnlGwycLnxUWq6AOGZII4q
	 BwSK6cdh60O94xnBIzrvWuTS8RxjWLeEeS7VRaWzsQA+pZFrbzKJLxAVqyQ2+PetRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N77fWfud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E22606A322;
	Wed, 16 Dec 2026 16:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N77fWfud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642331F00936;
	Wed, 16 Dec 2026 16:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439224;
	bh=VTrauk/e4yOE5TPCBnANWlJ+SwydYqkXPcufsq8XTxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N77fWfudMC6Z3JcgF8+MANt3zuhV5Gn07VM5PMulFNZX9WeR/AJzZDGmcxroKs8Ba
	 UyOEgAcLkucuoNtwZ2RJv4yRTb7xtWR5XZb9YmFnTb7+8hwsG6cg6hGS9ki/9t0Ya7
	 JNKZG4tsq/IlREtn/N+OgG+TRspKCSQcDXhYe1wg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bingquan Chen <patzilla007@gmail.com>,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.18 621/986] usb: gadget: configfs: zero-terminate Unicode property data
Date: Wed, 16 Dec 2026 15:48:00 +0100
Message-ID: <20261216145343.787453279@linuxfoundation.org>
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


