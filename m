Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436343;
	b=Hf2JxQM4mEcQDkmznYmj3IbTe3IXzo6MElRG12YD4mKpECF1CFxdssVxi+6Kah3Rl53J
	 KzIOlA/5SFis3gqPpltsaEyfzjyfNEQssxALSSz5BQl3oX243S6dhjhNwpCDM5YF/bxV0
	 4hmbchf1DOLgK2jHW6dkdILFbfByvnLppoyiY5CsHdn9+Nr6sYCT5Drmt3qIZnmbtFsJf
	 AqNNhldnkpIhI4tXdgE+dciOYOZVLuVC+Tn6bGRWFieKhT/YWxY7u4JdDzBC5RUudT0nk
	 +hQfVJH8GRiX3iBKPB5DswOmojJzPEn1Bq5iLCWGKP+ZxQxPW2uke1A7QKb9Nj4w/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeDwXhDytuQCMEiLZkKOlXSDKq0y1Idos4gyhPKX/1o=;
	b=qLSQ7uPzsv9cc78kJe8pOwMTMblUzLHhLS5Ou2pZEVcambb9kAFrHfM3P0otdgH7Dc1+
	 8PQ+GQNp2yT5r3wTEVavPIE7KciuNyElyQ/fR/a0YuhTe+gM92b1Xpcw0m8ILNUHYPQG3
	 zRV2B8yDM4DEMeK/Le3PhNl8JPTs3/Wn6Fa8uMjTUarKMjENsFFiunLpimJbCAefzPtQG
	 DI7956q4qcw0sKeoFSlzXGPpC+d3lFEcCR705ubrOyoR6f5GSMDox7va9FTBdQo9kNh2R
	 sT8VXMLRy7MfD6eQ1677JCDWCiFJorJPRgQoF0x37IsXCXBx6XeAwoHf5EBsy8GYzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVdPnPqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0557B606A31D;
	Wed, 16 Dec 2026 15:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVdPnPqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3491F00936;
	Wed, 16 Dec 2026 15:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436342;
	bh=oeDwXhDytuQCMEiLZkKOlXSDKq0y1Idos4gyhPKX/1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVdPnPqhDC0VoN5tDZ0JWpGyE1znEn8OglgphgfBy20tRwSbg2DY/gQPVsJ7xVh7V
	 xaxby2HGX//WfFkCsWLNRewqwSQG9hNj8yIt/mpeHvKCxMD9rkVIFq8G1vCsl4tsL/
	 gLQTkzne5t5VL3kJqJ3hainMRPfdLf75uuF2fw/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 7.3 0985/1124] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Wed, 16 Dec 2026 15:52:06 +0100
Message-ID: <20261216145407.473343843@linuxfoundation.org>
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

From: Jingyi Sun <1045704958@qq.com>

commit c9ff120c9d6f2f38b029552bb24bd9d8158766bf upstream.

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset != pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >= 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start = 0x100002 with aux_offset = 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff = 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset = 0x100002000 and
returned 0 for mismatched aux_offset = 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_40A131780634A296AB532F77305DD80A5B07@qq.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7439,7 +7439,7 @@ static int perf_mmap_aux(struct vm_area_
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
 
-	if (aux_offset != pgoff_start << PAGE_SHIFT)
+	if (aux_offset != (u64)pgoff_start << PAGE_SHIFT)
 		return -EINVAL;
 
 	/* already mapped with a different offset */


