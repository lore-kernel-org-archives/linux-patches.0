Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870140;
	b=Tjh/H90FWdF9qn2drMTy6tIA7Th94Hsd9LVFK8a7iyMdXqCFe+TK22xs4yu7Un0jADm/
	 kVjt1gzr7nPwGrELLEtkG1l2rkm51zH2sSEfauqShMpoaEB9dSLga/LbF4c7qcNxSvOwb
	 wCvXNK2UdfVCUeovS2WBKHYr5qR8QjkYfMpjvmW55a+DvDLwuMkmn1Lpk7c9oEliJbuPt
	 kbIgDiW4K9LOS3jIWVhmIC4OoE7sP1h+FmeLwWNO6S8qe+y8pYnUDwUEnbtLRRaxhSXKE
	 tp/S0/KbPQ5q+H6pGNKbOvsiuzscSRhT+AzWa2CRhrIlWKgD5r8iX0VXGVby/APkK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wcsmTDDumTLDM8Dow0GQBSdpMZEdoalXvKDwiFOqwjA=;
	b=MmBsYHGB5ofWogWI0/oOJx5DUE6PzGPj3Fp1Y2ZbZ+vKM/O5kWOzeUMNYqmMpYhZNRQF
	 B9wdBJJlq29iW3eVqgmb0WgBQBTFvTV5S2TzfSxogMvb2f9DUkMvmIsFQzxJ9jJ4xTktI
	 ZCQf9V8SPL8ne8A8eXHmiwT34gxNnkkCwrksnlA7IddbZ73C3rZii4+Wy6LZ7pClrWXgT
	 3hvEjI8AOFRadqBj6OOilXE6LMlhUx7NiuODENS91QhmIhP5VcJJBNo/vw6XtTlMBUCpz
	 pUWcCUXJSr6d/AgJU4htfAhQXpDEi1A8XlUesxAO3MI/lfzdlW0b1UN5Lh/7vQkG94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qRvsW2hf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284DD606A31A;
	Mon, 21 Dec 2026 16:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qRvsW2hf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8B91F000D9;
	Mon, 21 Dec 2026 16:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870140;
	bh=wcsmTDDumTLDM8Dow0GQBSdpMZEdoalXvKDwiFOqwjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qRvsW2hfYPosyhQXhRfjg3QpxnNXB3VWMXo0Pn9+ulWtUhPsDFNW8mi10zVZ6W+p2
	 4V/n6PmqUejUTdTk32phHe+Tpf+BQT3qPxfqAb/GLv0gMM2NNY3PA85kbVGO4/DbRy
	 hPX07nAGXXzWtVTiXpJ154MqfehQIIpuwMAWYbb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 315/336] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
Date: Mon, 21 Dec 2026 16:54:16 +0100
Message-ID: <20261221155110.705210746@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

[ Upstream commit 09462829c7cb71d458fe3214fbf169e15c031adf ]

With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
huge_zero_folio, ordered only by a control dependency.

A reader can see the flag set by another thread of the same mm and still
load a stale huge_zero_folio value.

If that value is NULL, the fault falls back to a normal page. But the
stale value can also be an old huge zero folio that the shrinker has
already freed:

    faulting thread                 other CPUs
    ===============                 ==========
    loads huge_zero_folio early
                                    shrinker frees that folio
                                    sibling thread installs a new one
                                    and sets MMF_HUGE_ZERO_FOLIO
    sees MMF_HUGE_ZERO_FOLIO
    maps the freed folio

The faulting process then maps a freed page, through which it can
read whatever data the page gets reused for.

Add mm_flags_test_acquire() and use it for this test; it pairs with the
full barrier of mm_flags_test_and_set().

Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261130125301.211855-1-zhenwenliang@google.com
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
[ david: adjust description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Placed the acquire operation after the existing persistence check in the shared mm_get_huge_zero_folio() implementation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/mm.h |    5 +++++
 mm/huge_memory.c   |    6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -806,6 +806,11 @@ static inline bool mm_flags_test(int fla
 	return test_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
 }
 
+static inline bool mm_flags_test_acquire(int flag, const struct mm_struct *mm)
+{
+	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
+}
+
 static inline bool mm_flags_test_and_set(int flag, struct mm_struct *mm)
 {
 	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -305,7 +305,11 @@ struct folio *mm_get_huge_zero_folio(str
 	if (IS_ENABLED(CONFIG_PERSISTENT_HUGE_ZERO_FOLIO))
 		return huge_zero_folio;
 
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())


