Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868616;
	b=veN/vadqsR0QMOpwscg5iKEs75C7nS/AUFD7bxvj7sFNrTvKvg+FEPzcJ04SDjWlf8VT
	 iaVk+gIGuVz/7vdgpIoP9AXCNLEpUmGHzeHKhTknZdJeyrCxmrs+YwCPBlyasLlPKjBZi
	 5iObJu1d0WQ2k5QPAKBn9Pq9H0Z9jFv72v5WaemDEYT7WrC6rYvcCu/VH0ZqJXyomieni
	 WRK3gBoUDeQ5h0ZdI8zNQc0f2su0LGF9CyC5MhfQ0fOa60YrmtEkycs4X7FTM8jmSsEyq
	 x/zFVbf5U+9ZJTGX7oZMvfszPQWMEU5wGDR4s9hKnJOKIfZExGXDLFVln01FIxbLtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZaoOhYNFXh1ViJS8pekJ3NQAbBEo9oA20JU/5eNk5b8=;
	b=CRftg1rb9j16RRfKTfvZAx63IQsX02RA8xP4IUsJpt/VC4uNWyQ3rk+kS8ryGBBV5a2X
	 u1bU+EPeY5bZ++4nzNh6BB9gxKQPxs9R/vOu0XB7ribgHB/A49f4IThYcT5edcMMPExa3
	 5iSCEo+Kq8PyRbqgonrycKCB4dRodP2PAagg6YT7zdIaA1poxxWrlwvjcGOZJyI5QOxOR
	 1LRRXVpp5MmW4edOL6/Ic4ORPXGXQid2oHNy+1EMAmQsNTUHJANQKwq61FHetkZLJiz+Q
	 XERrgeCPARtDc0YHOJCuB8obvCYl8DwbO0aAi1URqYOmle5BvxHB+EHItK9g8/Yh+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n5xF91wb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2DC606A31A;
	Mon, 21 Dec 2026 15:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n5xF91wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10BC1F000DA;
	Mon, 21 Dec 2026 15:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868616;
	bh=ZaoOhYNFXh1ViJS8pekJ3NQAbBEo9oA20JU/5eNk5b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n5xF91wbXge7TTp9En2ZA5G1eJrJTOZwPXVslVxrrkyhILJUHWE83hmRtNAtobu2V
	 xWnu/ZrYXjeghB5oqxdleSlfOzWn1StG9bOZP36b/7cdMzBpM0cDCF5kIuXVB90mKk
	 oixHerWqHBcjJOP+ldT2Cq8VwoGRYPwtOepHuX2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: [PATCH 7.3 066/359] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
Date: Mon, 21 Dec 2026 16:49:26 +0100
Message-ID: <20261221155107.544341169@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 09462829c7cb71d458fe3214fbf169e15c031adf upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/mm.h |    5 +++++
 mm/huge_memory.c   |    6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -961,6 +961,11 @@ static inline bool mm_flags_test(int fla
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
@@ -401,7 +401,11 @@ static void __init huge_zero_shrinker_ex
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())


