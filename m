Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435723;
	b=0PrgJHq+Q9MCwRExoe2UDEdnQ4Zr7rHKhCz/1aKM60QoPbpmWvTC8I3hT+kp9sGW4eUS
	 cN4Ts+sg59KM2zKmUj9O/aNWarJFVVtfSSdnAxnGE1xxmFifNd1p7KXXwp28wc+a1+7Kx
	 UFoekkQ+q3vrFvM5NwONSlxBHIhMk/hcsacNulUMonu2NMzLOgondU2WEDRbMOxAzv5v5
	 0eM7hYNq/MnIZLjdWxMgstuk8Yl4m7UHJsqzLRxUXAFZ/FOYJvQPGzi67fkOJXW4LRZMr
	 6mNyIT5oGRdedeHxxajVGSkJdUPzmJLxAVSWu/p1keMB6BgpQHBIbb9L2p4baYQlWbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rOiXc/cwpmXEWq4laFm3Q45V5hoAIGnF7kvRSGK5RUg=;
	b=oeu5Yt+XoxXts1laUa3J+tOhTyrtuJmk5tRF7x5l1N7SH6VPeALKVoS5PERhviGjogge
	 Gush++dBPQ4WDcUQ0iS2xiKVDlfbVcWq6CYZBlKu/X4iuOpouq/LZRY9K07IyTFAPjaso
	 Z7Klfa1c027/8GBRTvBkT9Wg/+C6QOWVD45WJCV5AtFi21znfus8fcUQLfOOMcdwScorw
	 ZnpCcX6IGNJjWJyF7UtalY807TnyUIfVxOrJANIXe2PWuEhPFJGIgquvIfTw9LzYNbDRP
	 xqNqHko3jO4iBQMCCnSwazJdC9jVSHxTZr0tqaDfHsb92dLHAKzCgChsLW/M+mNFGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lpO2WvYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C9B606A326;
	Wed, 16 Dec 2026 15:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lpO2WvYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBEC51F01566;
	Wed, 16 Dec 2026 15:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435723;
	bh=rOiXc/cwpmXEWq4laFm3Q45V5hoAIGnF7kvRSGK5RUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpO2WvYGQMrq8l+p24XAygsk9qOzmQwMwNzeaHR7Gv8JYujCcnOETbsFb+tko97Ha
	 hZmFx0PE4b8bf5JYpTFNLTRfKEqfQSCJcZlCVQk8ghIeL16aNRygGpByeUIwuE67yW
	 K/cuhnNf4GEDqQzp/d2loVARlBQlBvTrNWmKlDU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Michal Hocko <mhocko@suse.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 7.3 0801/1124] memcg: free the private ID of a memcg that never comes online
Date: Wed, 16 Dec 2026 15:49:02 +0100
Message-ID: <20261216145402.885126358@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shakeel Butt <shakeel.butt@linux.dev>

commit bd33a71136e17fdc9e2c82f8dcfef632e4a5debf upstream.

mem_cgroup_alloc() reserves the private ID of a memcg when its css is
allocated.  The ID is erased when the last reference to it is put, and
that reference is first taken in mem_cgroup_css_online().  The failure
paths of mem_cgroup_alloc() and mem_cgroup_css_online() erase the ID
themselves.

But css_create() can also fail after css_alloc() and before online_css():
in percpu_ref_init(), cgroup_idr_alloc() or css_rstat_init().  The memcg
is then freed through mem_cgroup_css_free() without ever coming online,
and nothing erases its ID.  The reserved entry stays in
mem_cgroup_private_ids for good, and each such failure takes one of the
65,535 IDs away.  With failslab failing radix tree node allocations during
mkdir, 1,500 mkdirs leaked 6 IDs this way.

Erase the ID in mem_cgroup_css_free() if the memcg never came online,
which is when (memcg->css.flags & CSS_RELEASED) will be false: it is only
set when an fully onlined memcg is released.

private_id_objcg was introduced in 7.4, so to backport the fix to
previous stable kernels, we will still need to use CSS_RELEASED or
something else there.

Link: https://patch.msgid.link/20261124000439.967403-1-shakeel.butt@linux.dev
Fixes: 73f576c04b94 ("mm: memcontrol: fix cgroup creation failure after many small jobs")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Michal Hocko <mhocko@suse.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 include/linux/cgroup.h |    5 +++++
 mm/memcontrol.c        |    7 +++++++
 2 files changed, 12 insertions(+)
---
 include/linux/cgroup.h |    5 +++++
 mm/memcontrol.c        |    7 +++++++
 2 files changed, 12 insertions(+)

--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -446,6 +446,11 @@ static inline bool css_is_online(struct
 	return css->flags & CSS_ONLINE;
 }
 
+static inline bool css_is_released(struct cgroup_subsys_state *css)
+{
+	return css->flags & CSS_RELEASED;
+}
+
 static inline bool css_is_self(struct cgroup_subsys_state *css)
 {
 	if (css == &css->cgroup->self) {
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4431,6 +4431,13 @@ static void mem_cgroup_css_free(struct c
 	cancel_work_sync(&memcg->high_work);
 	memcg1_remove_from_trees(memcg);
 	free_shrinker_info(memcg);
+
+	/*
+	 * The css_create() error path bypasses normal CSS release, leaving
+	 * CSS_RELEASED clear. Drop any private ID that is still reserved.
+	 */
+	if (!css_is_released(css))
+		mem_cgroup_private_id_remove(memcg);
 	mem_cgroup_free(memcg);
 }
 


