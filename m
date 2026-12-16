Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440279;
	b=RsB6dNZVdo7gBVHB/1b1ExyCwKc4WOTv5J1yfCU/9dC1EnA3TiZNtYMxpEarrXBCN5bZ
	 47yYAFkYGVjXYGRNGmDz8CnL+TM8CtMEas133GX15lIcVcF5wSTblfOYeWWdQNykp+pW0
	 riu/iJ6niqa2f3MYH3KZOEnWfvn9QgzUxie2FXkItt1/sidPqjEBovTRpA8vovg6aqAYI
	 oRrw0nuleKcckGnnvMKEu0t8IVoygjsBzSNTh0h3cMX9ou8GOclnq4u2evnGm6q73cLyY
	 in++isxyrN5E+4dj1h3BR9XyyVuM9mo6TGDtiTUbHbe16m0NCOh8Rdf4CMunA3u0LPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PJskQfkjzwQWTeOpFeQHlQOc5T05uJpGNsQnpIwErT8=;
	b=O4BQt2B6C3610nspduO+5WUXgfZdFLeL4mpZsld7zQ8wKO6i7uvEWeRbqo95s5Bt+Pse
	 br6h3clFY4k1HdtD2LPCLpF9VftBwMSMkxis9hlnZvHOC6WjfsmA0A/GXqpnEUq1ExjJA
	 2gk1WsMEMQ5lykAV/XSR6aV7XzDWgzxymWhjpt2U8wCs2G7fDdys7yiKa0kq96AX2SLqS
	 K7jlISYUPZjqzXdq/SfOt+K8F0rfdyHS7VBCM1jEYoLtqSVTLFQfM7qH7TGdk0CM88SIn
	 eMHPYitwS0kFsCXzO/VkZdkc6/pNriGsBKHp+MOjDTEAA4auxqpXkVMtuAcxSuW45Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S9Yr6j6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E563606A31D;
	Wed, 16 Dec 2026 16:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S9Yr6j6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0242C1F00936;
	Wed, 16 Dec 2026 16:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440279;
	bh=PJskQfkjzwQWTeOpFeQHlQOc5T05uJpGNsQnpIwErT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S9Yr6j6tqT4TxioozlGsSvSwGURPmN1rPbHTb2msJLjXD8en5OahNouD5IDfACIvx
	 GLSrvpPPUarL/qDtqIGx1BnhwPP/f5xwUF7NJK7UKUfGzS2djR2PRh6raIM79EjXpJ
	 iejyUbkDC6VyuDXO+MjghFj52HpwtLurxNLluvms=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 005/747] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Wed, 16 Dec 2026 15:41:15 +0100
Message-ID: <20261216145305.661572469@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit ca13678be3c2a07a903210d92c1ad8f4a9bf1c66 ]

try_to_unmap() with TTU_BATCH_FLUSH transfers the PTE dirty bit to the
folio and defers the TLB flush.

Reclaim must flush the TLB before unlocking the folio, otherwise stale
writable TLB entries might be left behind temporarily: writeback started
by other mechanisms (e.g., fsync) will not find any mappings in
folio_mkclean(), so it will neither write-protect nor flush anything.

A write through a stale TLB entry after the folio was cleaned gets lost
once the folio is reclaimed.

However, reclaim currently does not flush the TLB if the now-dirty folio
does not get written back (e.g., gets activated or kept instead). Fix it
by flushing right after try_to_unmap() if the folio is dirty, which makes
the existing flush before pageout() unnecessary.

For dirty page-cache folios that reclaim activates, we will now flush the
TLB immediately after unmapping them instead of batching the flush, which
is the right thing to do. Performance-wise, it shouldn't really matter
much, because folios with dirty PTEs are usually young and reclaim won't
even try to unmap them.

Fixes: d950c9477d51 ("mm: defer flush of writable TLB entries")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261118-file_folio_flush-v1-2-e9e739ed14e0@kernel.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adjusted the hunk context to match the existing pageout(folio, mapping, &plug, folio_list) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index b248dcb883697..52c5d7b743f55 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1324,6 +1324,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				flags |= TTU_SYNC;
 
 			try_to_unmap(folio, flags);
+			/*
+			 * Flush deferred writable TLB entries before we could
+			 * drop the folio lock and others could start writeback.
+			 */
+			if (folio_test_dirty(folio))
+				try_to_unmap_flush_dirty();
 			if (folio_mapped(folio)) {
 				stat->nr_unmap_fail += nr_pages;
 				if (!was_swapbacked &&
@@ -1380,12 +1386,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(folio, mapping, &plug, folio_list)) {
 			case PAGE_KEEP:
 				goto keep_locked;
-- 
2.53.0



