Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869677;
	b=HOHeoMdFuU7zfG3JvWDLxzH0LMA/jrBe55M0uVaBl1Y76N6dynAmqWA3OBeUdvExWTO+
	 goWFJdEsZxchs5shnwj5mDEEFY6roUhQ0Wox3JgawdXtHSFRA2DoNrPEZ6kKGyuFPilVx
	 81rG9CWXo9BWWPc4WP2BlNoJZig5n0+AjHcNRJjOjUZ7myYULwp+MkdG3ou3h6AU1+zCj
	 UBewoCg4qCJI18yL5SiaYHk48G9+3A4TkQOpKedhFwcaQr0ZFvyxQLjSHgSC4/+DluqTe
	 xOoJ16FB0hkycs04QdE5CtlKZiWou+RrNwk/sdtRYN40vR9rYJ3XVm9kXyzReQLrJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOzdejcQu3RTsMcYU3JrafUT+/dwUv09TLIk/vGXXWQ=;
	b=jZx6MnLMNUQhng3WD687L8LXlWbEdNdmmT97wyIpsEquIwLfpgWCvBZO9Hw3yoO+IeNJ
	 r9YfciOclDPWwDJUT/ajDXLvdrp9KsbbKs7JYMNcNqL5nx6ArG7kSejO1c/KabS35SuER
	 OeF2tnEJkmRt6tM7V8vBr0dZU6t7vYWA/2DU7JUwLaaO+Gnpfjie9p60eovyVio9SNdwF
	 PkN0G5lGBM0g82j5DEEurgl1a7YEOnZiD4ak4y5cFcbMe6GMgZXdcwwpKJFRlj0NPbRXj
	 Y6pq3vAa044lQOVWrU+IyP6SRu8xqEFLLGMBvUU8mSxHFkebcd49BioB0GzVbbRGeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fcmL9TpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9037606A31A;
	Mon, 21 Dec 2026 16:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fcmL9TpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4600E1F000D9;
	Mon, 21 Dec 2026 16:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869677;
	bh=kOzdejcQu3RTsMcYU3JrafUT+/dwUv09TLIk/vGXXWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fcmL9TpXYW2Ez3TrEPC1YwCv3GiwUahMimafAWhGCDZ+XNzjzuEM9bdHSw6IKWZaG
	 MLSHsAK20vNaDm5nacv6AAiH0Hd7udlnh3+Duey0A3rBMJwqA+KqTwJ4rXUHXCM84w
	 bWF6cPYcr+dlhmp5YvwTlcHDAfvGT5SFrVXD13mM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 125/336] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Mon, 21 Dec 2026 16:51:06 +0100
Message-ID: <20261221155106.240863512@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Jingyi Sun <1045704958@qq.com>

[ Upstream commit c9ff120c9d6f2f38b029552bb24bd9d8158766bf ]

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
[ sashal: Replaced pgoff_start with direct access to vma->vm_pgoff. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 285f55ec794dd..916fd41dde8b0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7370,7 +7370,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
 
-	if (aux_offset != vma->vm_pgoff << PAGE_SHIFT)
+	if (aux_offset != (u64)vma->vm_pgoff << PAGE_SHIFT)
 		return -EINVAL;
 
 	/* already mapped with a different offset */
-- 
2.53.0



