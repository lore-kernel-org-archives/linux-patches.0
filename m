Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440513;
	b=bg1z7is8w4kiXmGYNZjJv3a3k9M28oYz75uIEe90GYeFg+V9UldPf/BR3u9CSlSuN6rs
	 7PEX0xjVHRykiqHZ/SPdubgiWz2DWZVVXZVlLf3LXGbBXeC2IqQhoZGVlK2ItZoYJcWBR
	 wiUhvMxl6JHavFw/nO5g+sIWRRgs+6s/drzuhh4bg9Nlj8ifFRHMh9zBvhJ8mIS9/seUW
	 yIi5SxORgbzoZ2Lcm0M4QPONh/hxxF0ejssTN6TJ9daaU3TeieeuzDHd7xSTdNIa7NNcm
	 sGZxwjzJKroe9+EirGeZ9iaVumwTaB4DbMvaikbv7uqyRXFTFsGVrXixsFxBbEVCdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ozzp6E+6slMBIteTMxGgnmgQb7sG4qekdxpzjsZJJ7c=;
	b=y5PpeiRUSEom8sGm8PteeF9PAuOoXJc+e0MWvWt1Es4O76jyMfgsxth36H6UlTIRiXwe
	 BLOv59d7hTeCXvvaklnrun2AON1vSf0t+BsEWM6Ukk2qj0yKph/tHKMc6f3fMcv/fMVGf
	 9rnnb/eRdklE6gcjGfneDbqX+HAe4BxtxEmbM+UAaVEKZg/8958+lG+ea7e1ZFBfK8HPt
	 AvRq3t6p52rOdrNkfyUCVLw9euP/iXwHznteBELF9GEvLEeHWWOJz+8Ruzi6o651yQPda
	 gWZe5QsNEyB9y0x6dCV7TrCRaItE+a5jHLmVIknoWDKxJV9jinMEOfR6yQDCalZTMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T4+MSZVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387B5606A31D;
	Wed, 16 Dec 2026 17:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T4+MSZVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950691F00936;
	Wed, 16 Dec 2026 17:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440513;
	bh=ozzp6E+6slMBIteTMxGgnmgQb7sG4qekdxpzjsZJJ7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T4+MSZVUf7N2i5zZ9YaU8XhEarTIImcezjGpTfGS4p7smpa0uwCq/ssVlJcKpPHlO
	 f8sSL8mI9XoPc86dJQoM5LlFyvRl5Lzzoejn33uFq3rJQlfYZaK2ZR8HsDLWPE1XHJ
	 cKjZY2xxbm99j6XE4HfOitf+BWme3UfcQML2I2tA=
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
Subject: [PATCH 6.12 058/747] mm: report all-zero cachestat for DAX mappings
Date: Wed, 16 Dec 2026 15:42:08 +0100
Message-ID: <20261216145307.144255695@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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

[ sashal: Retained the explicit fdput(f) after the DAX guard in cachestat() in place of upstream’s automatic file reference release. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/filemap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index c8bdbbfe52e96..9790e5f7cb011 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4451,7 +4451,8 @@ static inline bool can_do_cachestat(struct file *f)
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4504,7 +4505,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int, fd,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = fd_file(f)->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 	fdput(f);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
-- 
2.53.0



