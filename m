Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913502;
	b=b6+onoVOBU3gZH1N1QifRWwjK8xORX73+lplJwWKhGAPF7U7enmu+kxVsyZVDlwX6U+I
	 KdKh/SU0i/FfRj56490TJQu77idL6DLDc/+H9vgXX1aChvQNwYKiyoq0tiQTvzs3s7UD1
	 rIAVw8fCSZtR8emyASqkAX/VOF6BgU+KNuCdZhpPvIvJ8+8kt2rEsg5kkpyG9jdMqEXFQ
	 SuBqKlw22ZVH+rJA1WCr+9sLjHZw9PT+rARRXvwNHesBj0TjARelGjQmSbNj3OB/tJilJ
	 5KYWj3hk8Fl+b1z9uJVOsGYXYbFKT6KIhNsi3l9KZ+dEG70U0rFbD8cl6OAe947k8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f0I0B4JeQsfXpfSVFbg6YKDkfFZdCkQsoldgG7p2Hng=;
	b=DoEGF5r30/CodD4QCecixuArQi3hmncGA9ht0NcMwOUFfDq+Q45auPJ8pEUuyl3fWcyB
	 K5vnaqmNGd1+ZDINFri9z4crWHyLdbUwJS510/lYiA2vTnIcLtFtSOs1YdCHSE4Wup6Tr
	 KyZMLHYgnfMufB6wFaw6TPVAUdx8V2+tfd66U+KiGqPvgTVxLkEuOsPC0E9dQi6cNLbL8
	 gMp+2M6JbiSfZ5J8RR9oad9jEf5n/qaOne+gyJUoFROjOZUhNCNq7uzUw2Kyj2Z1yQpOp
	 d+NnXFeKF9pjhPRr4dSmKSxmJLj8J0Av0vWUnEsZeNGWSMrtGm9xECwZQc1DTX0OKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5BnBUgM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C75B606A31A;
	Thu, 10 Dec 2026 14:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5BnBUgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02181F0092B;
	Thu, 10 Dec 2026 14:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913502;
	bh=f0I0B4JeQsfXpfSVFbg6YKDkfFZdCkQsoldgG7p2Hng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H5BnBUgM+MNgpCtbQC9PI1Ei7ToIjYbZFIwyF5SOlmww3O9VMrcJDVOYG/hjGEWm4
	 WLRKn7XS3j2/uZuZ6gf2PcFcMCpqwCFMVZoJgrbaPaVy0R+QV8RX86ngdp4wW2UfBt
	 mJ1fE/EckT8pmbf1S6ynFZ6FZet1uZkVIjt6Xlmo=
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
Subject: [PATCH 6.18 481/588] mm: report all-zero cachestat for DAX mappings
Date: Thu, 10 Dec 2026 14:39:13 +0100
Message-ID: <20261210134044.155407680@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4677,7 +4677,8 @@ static inline bool can_do_cachestat(stru
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4722,7 +4723,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int,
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


