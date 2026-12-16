Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442485;
	b=J1+EKSHs7rq/8rVjsIi9pzllukipxQYTiuBcz9IEHbYfBnFf17cnkSOgWgIPgRSGMNB+
	 IOKcTYxy9McqL5FEFu6j2hGuowBYJ16CPP9x6gh6Kb/ZmvjP87V5RuYrUGtton6MEDKS8
	 KuhYwmqXI/hAsfUr3AVNvp3M7uMXQ1BH61AXHArK5lFuQ6b0SiWAqOSX1HIrBZ8trG9MC
	 qXR02jEJxXR48q3ooQyq8hOndQSk5i0qHNvXyn9g+R9OHg5rp4KGF8yvUExcDutVnWKmN
	 /CP6JDRc2O6Pi4SZpwMbk8HclHiE+TrWU7lj/Bsy5eewzdOT1GQJjR6DlX70PxGAj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f8eaTocszwuOu5QM2fDnT5LLFHD0c4bkqOBipr3iZs4=;
	b=Okv8vOGsKN6xnvQZNQ5FvdrRO71iygTRV+Eg5cYFj0pEZeAtwuaVmZApQuJH2RU5/ric
	 HT8ujP3rX0Ts4fF+n6Qwof+NUcacnkLiywn0bFHZ1qn9+3eYlY1VxuMVjpuFOjzzUjaZD
	 I5XzmTnqoBqzKJK90ZEKNviQGRCSvA/xd2dLWPcJlTCJdqAb8dFr8wT9JTLu8Kksx/bmx
	 Jjsc9ZdSZ+ZQhmEK7ed1+yffo90xQSr1Ow2rVTVA252Mon6O9KufpoS8Fh/eZzK0jU684
	 9OaBnK8vV1sMDgPKEVsqf7mC07ngICAEcDDOzijmusm7/1slmuFNCd4Tx7bWHRuSoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HTsRxbtV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C63606A31D;
	Wed, 16 Dec 2026 17:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HTsRxbtV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C8E1F01562;
	Wed, 16 Dec 2026 17:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442485;
	bh=f8eaTocszwuOu5QM2fDnT5LLFHD0c4bkqOBipr3iZs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HTsRxbtVCqxIObQSR0lOa1rxUhLFZCTGHnvPcnbX/3Bnh7ZZRjEYLr95CbNwR0PZN
	 Pf/v7py3qTUkgS8U27SNOa0EtpYm1+icZrOkEqha5MkcWOBpv29WW30rUhbO+pcVas
	 5SFYpK15uWY8QOb/8N1izIQgDRehIzn2xKjqNELo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 053/631] mm: report all-zero cachestat for DAX mappings
Date: Wed, 16 Dec 2026 15:43:49 +0100
Message-ID: <20261216145255.426668958@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit a0b98d51112dc0f369c26d0b5db0e5a787d431cc ]

filemap_cachestat() treats every xarray value entry as a workingset
shadow.  On DAX mappings, value entries are DAX exceptional entries: same
value bit, different bit layout (flags in the low bits, pfn above).
Decoded as a shadow, a DAX entry yields a bogus node id; NODE_DATA() for
it can be NULL, and lru_gen_test_recent() then dereferences it:

  Oops: general protection fault
  RIP: 0010:lru_gen_test_recent+0xde/0x300
  Call Trace:
   workingset_test_recent
   filemap_cachestat
   __x64_sys_cachestat

Any writable file on a DAX mount triggers this once an mmap write fault
has populated entries.

DAX mappings have no page cache, so none of the cachestat fields make
sense for them.  Skip the xarray walk for them and report all zeros, and
document the behaviour in the syscall's kernel-doc.

This issue was discovered by Tencent CodeBuddy Security.

Link: https://patch.msgid.link/20261125030432.274396-1-bsdhenrymartin@gmail.com
Fixes: cf264e1329fb ("cachestat: implement cachestat syscall")
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <stable@vger.kernel.org>

 mm/filemap.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

[ sashal: Used f.file instead of fd_file(f) while keeping fdput(f) outside the dax_mapping() guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/filemap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index ebac2fb355b65..4ce29cda728f7 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4343,7 +4343,8 @@ static inline bool can_do_cachestat(struct file *f)
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4396,7 +4397,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int, fd,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = f.file->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 	fdput(f);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
-- 
2.53.0



