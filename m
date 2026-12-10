Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914116;
	b=LrR3xvu1prGQVlQB3h0JXypiKsBcgG6uADgoKEXEXw7ChrAdPLzW3OcLMD7+40UD//kT
	 lJZFbd0SHNQEt+TdrMLgi40Y9yaroi8w2Q1njDnzNQ1jPctjiz9n8gJSo02xhUO2wcz6/
	 3AZtoqh+Wv4XLQm8GVREIJ7C2S/tmTNLUxv8IwQ8299cRKH5fQQ2EHKts6ktpE3/2KW72
	 d5jlfGLYFJ00vw8ZXyT1GK73P6CzQbd00e2IGx8egebgw7ePCadyzEwci2iu96NgdpBbA
	 7VbQKJF7EH9/Ngkpogs9Tb/CF4jpievbGoL7IuEJWo2kPemt2TY/i2kQtCcKU9TrK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJN+aZOdyN9eXoCcE61ZVmsPimnf98M55Xqpt8zLQwg=;
	b=RaH6l+bYjhfckD0TGGZl8HoiwLl5QMg1bJtY3YTAkpOSXjl83h4R8GkWv7f1OW/2Wuii
	 H38IDo+hdAobZi4BFNcMkk4YeZFhoZIVeuUkszh0HG+kkG0+wHzxElCfDDOYNIch3c94q
	 VsnaSAlG1UAPUr4ijJByIHfAIIYsZ3h/RWexX5Nyonve2OdIY7Et0cQAkdaAvbKl6v3L5
	 4adYoWLNAw9IPHKjiirVLkzp6TbxEwrTcFZCuRWQ6cFpVdXWXZbqXH5kTyWmhtNFSmhgV
	 +/dGlYCcF7mXGnQdF6g7L3rN8E2idNUY/zXajwt0/iR9/2VgayDulFcDtVQlP+lsnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2dO8i25F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F08606A31D;
	Thu, 10 Dec 2026 14:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2dO8i25F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3571F00936;
	Thu, 10 Dec 2026 14:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914115;
	bh=EJN+aZOdyN9eXoCcE61ZVmsPimnf98M55Xqpt8zLQwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2dO8i25Fv7LYAdf+kWZrWxmd734ry4zz7KtbVOYrD45KBvMx9P/udS0LXQad4sXZ1
	 J2sd21nqWOyullfEaPSreoMwUFnKxk4CvdCBvjxLXXqtSVILiOPkXQdXuCmcZ+1WIc
	 XTVn4b4tLQcauWQbhEtbMdQqG+i0fMIC9mKaaVrk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Machon <daniel.machon@microchip.com>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 154/592] net: zero the tail of ha->addr when allocating address list entries
Date: Thu, 10 Dec 2026 14:33:45 +0100
Message-ID: <20261210134036.371258089@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

commit 0c79efef16805f443e7485881a2441fa899b0f00 upstream.

__hw_addr_create() allocates entries with kmalloc() and initializes only
addr_len bytes of ha->addr, but the dump paths emit each entry using the
current dev->addr_len, so an entry created with a smaller addr_len is
dumped with an uninitialized tail.

dev->addr_len can grow at runtime and nothing flushes the lists.  While
addr_len is 0 every addition collapses into one node, because
__hw_addr_add_ex() compares zero bytes, so the test adds one zero-length
multicast entry to each of 64 tun devices and switches them to
ARPHRD_IP6GRE (addr_len 16).  RTM_GETMULTICAST then returned 64 entries
of 16 bytes, 37 with non-zero bytes and 21 starting with a kernel heap
pointer (e.g. 0xffff8188_04857ee0).  tun has to flush dev->uc and
dev->mc in TUNSETLINK as well, which is a separate patch; qmi_wwan raw
IP mode and the HDLC attach/detach paths change addr_len in the same
way, so tun is not the only case.

Allocate with kzalloc() so the tail is zeroed at creation; the explicit
ha->sync_cnt = 0 then becomes redundant.

Found by an automated static analysis scan (Tencent CodeBuddy Security)
and triggered at runtime on v7.4-rc3 as an unprivileged user.

Cc: stable@vger.kernel.org
Fixes: cca8ea3b05c9 ("net: tun: set tun->dev->addr_len during TUNSETLINK processing")
Link: https://lore.kernel.org/netdev/20261116024056.1274402-1-bsdhenrymartin@gmail.com/
Link: https://lore.kernel.org/netdev/20261118125443.1137177-1-edumazet@kernel.org/
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261123121325.3137049-1-bsdhenrymartin@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/dev_addr_lists.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -57,7 +57,7 @@ __hw_addr_create(const unsigned char *ad
 	alloc_size = sizeof(*ha);
 	if (alloc_size < L1_CACHE_BYTES)
 		alloc_size = L1_CACHE_BYTES;
-	ha = kmalloc(alloc_size, GFP_ATOMIC);
+	ha = kzalloc(alloc_size, GFP_ATOMIC);
 	if (!ha)
 		return NULL;
 	memcpy(ha->addr, addr, addr_len);
@@ -65,7 +65,6 @@ __hw_addr_create(const unsigned char *ad
 	ha->refcount = 1;
 	ha->global_use = global;
 	ha->synced = sync ? 1 : 0;
-	ha->sync_cnt = 0;
 
 	return ha;
 }


