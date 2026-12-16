Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434631;
	b=ScP9yotgUqH8YusFMIygtt3EJOvlTf7fwjIBf7oEXJKG2voqQXWRQgcjuzGKBu012V/m
	 zMRiGH3rNE7zqHleqM1Gxx6fmwmcZyrV70w3Ty9Fh86jjIZ62WK+v6rsn8mtqmmtAviL4
	 mTlXHZFk5BUipKIcUvaoWqPYvaI6z5l6VB39nr2Ne68bZQ7UJBw/Rs4yA8mRaylHZUAEX
	 qFw7NsON8lIpIgoJCsOAlpUv7WUpRvU1KsImG+28wSNTSlIOC9xtG09JOR7jEOjrbrpmZ
	 Q50inJ6yFu+Me4LXnDyTbHk+hYZe0X0ZPVnLVW3ecEPEUwZuCYKs5QdzPIRd1RrP28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q3jr1pxHl7HMGhpsrHwA4RXyE59T9shFSVWLnVGRS4Y=;
	b=WHgnhWZFaN0fMjnhiR4GJ2fzXMSRhshjhy2LIh2OZXCmpVS/bvk32hQxWAR+om+7PR03
	 A8ISbnMDTyCMB9bCDmW3e0h2sK6Lzpk7VfZ0eN72txS7s92T/w54K0MTaF2gt5VJAPPjc
	 hIEa6XHLwZiUpfhEFmIV9faPl98cVkVxSna3MQsbIQFK+3y7EqkIBQ8dILKZmVi9dXFvQ
	 Li9dMruR39vLZpt64fb1pAG1xZbQphDqN3y/BqXrh9VbDmfah0tCVdTeJ+QVOV8/CNDqd
	 8Zd5ZlV13GTNbyvMoQ9QR75skcdY/v8X7lh7GFPYy55pFpWYjuMMbtxeC5uvjAOFo6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bhaLBZqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F0F606A31D;
	Wed, 16 Dec 2026 15:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bhaLBZqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABD61F00936;
	Wed, 16 Dec 2026 15:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434631;
	bh=q3jr1pxHl7HMGhpsrHwA4RXyE59T9shFSVWLnVGRS4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bhaLBZqmIOJzX2UK+xtYu8mQBX19W6vBSF7UYM5N3/JAumzLdXurIAqvr6WsYjoBu
	 sCDl4z0cSc+w3wfgjSsrT//lCzYfbu71Sgx/CTyTH7GVPJVScwSAobGC/5p1IWPZRo
	 XBnP2nX4F6UaOg90cfkN+3WZnipQtUxRVMpCWVJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SJ Park <sj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0375/1124] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Wed, 16 Dec 2026 15:41:56 +0100
Message-ID: <20261216145351.804169589@linuxfoundation.org>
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

From: SJ Park <sj@kernel.org>

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
unset, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by putting the definition out of the CONFIG_MMU ifdef scope.

Signed-off-by: SJ Park <sj@kernel.org>
[ sashal: 7.3 copy of 6.18.y commit 3fd0dc01a948; the 7.3 commit that needs it is 65d98e2c316a ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/mmap_lock.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 3b15897661eb7..cdb46e0f51840 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -526,6 +526,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 #endif /* CONFIG_PER_VMA_LOCK */
 
+#endif /* CONFIG_MMU */
 static void mmdrop_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm;
@@ -541,6 +542,7 @@ void mmdrop_async(struct mm_struct *mm)
 		schedule_work(&mm->async_put_work);
 	}
 }
+#ifdef CONFIG_MMU
 
 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>
-- 
2.53.0



