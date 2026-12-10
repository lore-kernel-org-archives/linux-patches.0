Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911253;
	b=Gl/+jnJfFFK7zKhI77mrVW6r6eY6pspJLWbl3O335tbSqXF2GdYzvtU99NXpxHiPcJBv
	 oLkUNJvkbkvS7W2x1F65i0nsssOi954lGGMPSB8jog6EH4dAo+vpQVmq6/hrTpVRkSC3q
	 JUBJmRtbjjPIQ7hMHFW47XTi8DOtGyGzM4GUfgyZPZkggHiFtXAt2JdTks4xfybQeSP51
	 Yg/SoPeMWjXxhYxLQZKI9I2VXf8+6SFdxn9f0YAPtgPwlTorjrRv01CggqmN6gR+kcTxM
	 abSpRK1HchdZPj62KDeeIcx7G7LO1EEdth5CQckij4pqgkfXDaRnnfzAhoba3hSleUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hebFrtscpP9l7ccXGsDHcPUkdAkr1WqO4VNv6Fy+qrc=;
	b=PMnDh+1rrSmlw4r0dDVSbLCVOHDN6BZ/xSbPRyEYRlRhevwCPvfjPsUAE4KXmA31q/J9
	 DCMu1DE7darJ3dFNajAIiwv5gwJt9wohxSjHxniJXtgvXWlc3DsUV+twnpxMFhAfAFj6c
	 VXCzq3uqvrLXiAXXvaOYIFy+BIlNaTOoKSzL0f7bX7Cg2Ys+vnYi+dIoOit8OiYPHcucG
	 nYFvi65O+y38gu7Rgk5Ek4GHvDbUez94FTsxgEC5S4IsKk7QHUYxsu/RMWOg6Er/O8sJG
	 8ANe6eQCEo30Q1RA6daUN8k7rP32DAaLX8ngm+XGG3PBcs1Ag9dGE0S2dvCUzdK6h7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zhx1sVJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0958606A327;
	Thu, 10 Dec 2026 14:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zhx1sVJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492031F00A06;
	Thu, 10 Dec 2026 14:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911252;
	bh=hebFrtscpP9l7ccXGsDHcPUkdAkr1WqO4VNv6Fy+qrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zhx1sVJjaiI2ZDAU3cztvzBZWLpHdxonso8Nui4xPwLg5JfcKaRnU/QIou96IVa45
	 FHm8Q4u8dmlfTRN+tJzsH044dUBWWaKAI5tFuFiU3zjuUQQ45THWRujDCZXGdEPJ7s
	 WeoiedFoR4VIR7gDQ2ncJIP/N4TBEYlE2WkYPYi0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH 7.3 399/509] mm: report all-zero cachestat for DAX mappings
Date: Thu, 10 Dec 2026 14:39:06 +0100
Message-ID: <20261210134033.948585875@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

commit a0b98d51112dc0f369c26d0b5db0e5a787d431cc upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/filemap.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
---
 mm/filemap.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4771,7 +4771,8 @@ static inline bool can_do_cachestat(stru
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4816,7 +4817,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = fd_file(f)->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
 		return -EFAULT;


