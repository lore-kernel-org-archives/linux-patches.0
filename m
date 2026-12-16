Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445310;
	b=l9s2AUyMjZHIyPxXNGxoQcw1Afh3onUv7hK3rOrGYihDA4lrkXrovu3pCXrJ141jbisw
	 y0Ww52rA7tsyrn1a2vZxwVIVgvpi0pvZFgBfAH7MFuI1ZxHewaGbko+HH0fFsOUHNWB9V
	 43b+jEKK3fz2y/sGzKutbKFw39N66G0DMwXtwPqNeHp6CutYVb3vRa2apqNEsnnsqYN2D
	 AQ685KgF4RwDNknxWF/XMsm0mmZqEWpYz02muBB2EKacJ1iCwAmo1flSGyrogwWo2cxEK
	 1ayqCt9hda7rLpHRxs0rAbqFmICkIJoW9U/fY1kUFlX1GwuCj+1DLZLPK4ZAoML5qNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j1M7XZBekC31xlE+GINKJJQ3B1bSMJg9Q9gCVxh39Qs=;
	b=K4CJTzyARJ8nzuW0ljTvD6dXVwj7NtxWYVmfVL9aPL3yScqfkHfTsNU4Bo8j7i73Nh8u
	 oC1w7j1vBod5+Mtvsdpxr8UKVk8EORRkAZuv2qb9AnJ5K+qtHRJSY6Q1sOU5vgu2DsWMo
	 dqz3/3B6q2UKv2u37df+ui67QrQ5XFqWiv3hDQ/42OXTFDQHFXPJBdJU0K5ntzjG/BDB0
	 QXQ8LXq94xEJ7mLpsJCjde0y2iGHBodnLuJoNKFqOSwsR385KUCvi1pkjaTClqYpxE1/1
	 qv5fnYIBy+jnn9aN3iUlh4RTvjFG8bSQN2ga5t5cTSwvJrFbhYKXSI1wmCkANjd5MGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnQD1kTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D07606A31D;
	Wed, 16 Dec 2026 18:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnQD1kTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AA31F00936;
	Wed, 16 Dec 2026 18:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445310;
	bh=j1M7XZBekC31xlE+GINKJJQ3B1bSMJg9Q9gCVxh39Qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dnQD1kTgZMwH42D4xvYfBuXfTN3XfhiXeiEXXBbMmHwUmeWwFcy98pTSmZK4YBrL7
	 jHCImMXJdf5V7BYYpVhupGrZdVXeB0+bmWkb2ZkSN2+OpcA9fK1xL1ExY8I212bfY9
	 qv+Tlq7c/tz9QwpLrabTj+nkgVHAGjG9KMQ7v0To=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bingquan Chen <patzilla007@gmail.com>,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.1 416/540] usb: gadget: configfs: zero-terminate Unicode property data
Date: Wed, 16 Dec 2026 15:51:13 +0100
Message-ID: <20261216145257.819348593@linuxfoundation.org>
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
@@ -1025,9 +1025,10 @@ static ssize_t ext_prop_data_store(struc
 
 	if (page[len - 1] == '\n' || page[len - 1] == '\0')
 		--len;
-	new_data = kmemdup(page, len, GFP_KERNEL);
+	new_data = kzalloc(len + 1, GFP_KERNEL);
 	if (!new_data)
 		return -ENOMEM;
+	memcpy(new_data, page, len);
 
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);


