Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380463;
	b=QJ5XhOr+JEAFo+Zm7vbae5AGMifcAWGpDeY1gQC9H+qA0ZikIHhpCnFDG3YyuRAVvSc8
	 n2+TJamw3Sa/6HFZXE4kXyn5EUI+kGamEUIvfffqohLMajlp8wYZv+W81/CbKfxXfxbBR
	 uYDdk1DCURNsXcPgFM+e1IKZ4fg8h3OVJwnqWXjHLUC6CfSEVAqDYFb9LedCdEIP7n21/
	 Sqjlne7ZzSv4JT32Ufl1NmF9uYEdw+f/ggjbK8LF5TGKh0ulDFe6cYYZD22HeOwuF6Ut/
	 3pzk4Kx/1etpp4lHc85EuuLxJzvg9ZCdTU6ZgMYzsf/+q985bYEze6XWRxqRtd6TVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OtshRjCmyHtw5r7mpJi6UekLRUgm6YsNmTg4QfbHOUM=;
	b=Hd1kFtqdqsnTm0kP/5iewFUFNA7A1Ha/EvAF5Q1KlO49mvdjTAQsixzzxjxnX+L8ARke
	 umRuCqGN7+K76fQgYezKz8KNWkbjZPzDHIQMGYj5+Lr9SwDnVGBJlBYywsknJgfJJn303
	 AU5vLNreO/J6VC4U+bLh6d8uClPaoKqYaaQgCaL45/bFJag5KoGVLsSNZQHVy60v3HGSm
	 shAxxTUEF9j9kxuViiwWe9cCJmyK6hHXV2WMbfiAUUELBnG0J52OhWlAsZBiqlG+7FcW+
	 oPlYOy49IF29qOkZ/Ll1UDlpl76cPBHny5Pr1XsHtInM6ux6/0OlFQrsTNdpZ1T7CXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u2Uhoz+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3011606A689;
	Fri,  4 Dec 2026 10:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u2Uhoz+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056311F000CE;
	Fri,  4 Dec 2026 10:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380463;
	bh=OtshRjCmyHtw5r7mpJi6UekLRUgm6YsNmTg4QfbHOUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u2Uhoz+mCm2Bpq8POTtZFDBYBEJyLGbaF8NZr92oVJ+Dw4jhSWZvPp5mN8Y27M5KF
	 xL2/PQDRjzO3sS45UzSjymqZ1NhJfCNtuBhkHEfhWlr2IoV5rXuI5ZPf1FI08YVazA
	 AdjvRk1pDGXvYVJR+9rkD0c0baZWRD2nHBuSUwwE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 284/742] bpf: Refuse mmap() of a part of an arena
Date: Fri,  4 Dec 2026 19:02:28 +0900
Message-ID: <20261204100642.590175104@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 0cd1f2029b1b9fd7ceb52e3dfec181452cf20be0 ]

The first mmap() sets the addresses of an arena that has no map_extra.
It can be shorter than max_entries, but all pages stay in the range
tree. An allocation without an address gets pages behind the end of the
mapping. They can be mapped behind the vmalloc area of the arena.

Require the length of the whole arena, as for an arena with map_extra.
libbpf and cilium/ebpf map all pages.

Fixes: b795379757eb ("bpf: Introduce range_tree data structure and use it in bpf arena")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-22-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/arena.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 5b65ffefbebd6..10fa8e7f3fa6a 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -637,16 +637,13 @@ static unsigned long arena_get_unmapped_area(struct file *filp, unsigned long ad
 		return -EINVAL;
 	if (len > (u64)map->max_entries * PAGE_SIZE)
 		return -E2BIG;
+	/* each page in the range tree needs an address */
+	if (len < (u64)map->max_entries * PAGE_SIZE)
+		return -EINVAL;
 
 	/* if user_vm_start was specified at arena creation time */
-	if (arena->user_vm_start) {
-		if (len > arena->user_vm_end - arena->user_vm_start)
-			return -E2BIG;
-		if (len != arena->user_vm_end - arena->user_vm_start)
-			return -EINVAL;
-		if (addr != arena->user_vm_start)
-			return -EINVAL;
-	}
+	if (arena->user_vm_start && addr != arena->user_vm_start)
+		return -EINVAL;
 
 	/*
 	 * Without MAP_FIXED the mm finds a free range. Ask for twice the
-- 
2.53.0



