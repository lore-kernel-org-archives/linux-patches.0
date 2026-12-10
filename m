Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913483;
	b=2Hh0vjT0HusHyk+k/CQxDmeH6SNKLa5ziIXb3KRtMJPnOY2FrNt40QFOT/h4rGqq5aS5
	 bTRjqkPyBceg1f9eJyoT9RYK3YHOrHljXNDGRkHA5PxVoRQFS7sUq+EpqfVSGwtNNYB74
	 ns4mEHvTnDln2d0/ILPCdDfHsBUNcY15Sz/PuamLQy5rT5C5T9CQcA6Wqufi+6mZlobcI
	 fOYjlq7poEpaoyvH89581vCj2/tEjrlQSWN3gbyeZQEzEvZACtpIDC3SBbQ6oheFnOMbb
	 SeDm3/vVkYLAEPQFyJ9iSTiq8n+qSTSl7+OBy601A0o9IAMedQ+gQMQf1bQ+LlPoPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISLcQU20uMcRUtHjdrrDM7rmtEJHPjvOjyDLSe2uXUI=;
	b=KMeLc0JHgId0opL63ojKIpdRZOXIaDKIlXNihbKejc6dBz4Zqyw8mtAVWRp3S451gSer
	 c5hr69frvCiXw4UowbF0/KHJYmcjem11yIntaNIFb+fsba/xZgjBV3wBJmSjB8Hxi+HLy
	 dJqi9PyU68FSKT6ITPtcMmdFlHjp1BFVX7F8dqg/0GrLDasL8o7i14dPZNs44v1dtgKsE
	 njWiYE+IVslF5k6MaaFp9/FSHdUvX2GR3Qnvj0ku/8EzBJvxE0oKtSzvWfo456iqg4l47
	 oa/V5KDn+hihfZuteCTGQGFBsAoIt4yxSFQAA5mEddzLYzE6WofkTkdNzaNyU8ePkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kLbSzoHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06149606A31A;
	Thu, 10 Dec 2026 14:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kLbSzoHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0C21F00A06;
	Thu, 10 Dec 2026 14:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913482;
	bh=ISLcQU20uMcRUtHjdrrDM7rmtEJHPjvOjyDLSe2uXUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kLbSzoHVCU2MpODQ7P5wB3Vx3EeOnhjbozTJqW9SqytKis92UvZ8UhjmY30hcAW5b
	 4LDUY99mSqxd9Feyd6dmi0ZAkAE9+fmzx/1HUIGiVS1EuurGl/qoYlBY7JvNZP9rGP
	 2GDLFnHg9bGpYJ0kRcJq/0h6hQnITIf18jNy6NGo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 512/588] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Thu, 10 Dec 2026 14:39:44 +0100
Message-ID: <20261210134044.950676161@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit fe7e4ee305cf62f86e2545b7f657949399af8aeb ]

phys_mem_access_prot() stores "pfn << PAGE_SHIFT" in a phys_addr_t.  The
shift is evaluated as unsigned long, so on a 32-bit kernel with
CONFIG_PHYS_ADDR_T_64BIT an address above 4 GiB is truncated before
uncached_access() compares it with __pa(high_memory).

mmap_mem_prepare() already shifts in phys_addr_t, so the mapping is
accepted and then left cacheable.  PFN_PHYS() casts before the shift.

On a MIPS32 XPA Malta guest, mmap of /dev/mem at 0xf00000000 without
O_DSYNC used the boot CCA.  The same mapping with O_DSYNC was uncached.
With PFN_PHYS() both are uncached.

Link: https://patch.msgid.link/20261113193812.1239880-1-ivanrwcm25@gmail.com
Fixes: 7e6735c3578e ("/dev/mem: use phys_addr_t for physical addresses")
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>

 drivers/char/mem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/char/mem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -270,7 +270,7 @@ static pgprot_t phys_mem_access_prot(str
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);


