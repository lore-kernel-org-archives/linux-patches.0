Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910383;
	b=O84VNymGdjuINrFnhlUNfwFbfkI2oLI+alzsUysrSR4i1WdhI+lx1atp9yVYATVRe9Je
	 bUvjdIIDXlhDsm6qnowrt9cLIaDW23qRMzE4/Fi2XotlLhWspdXjOpqwvnKGCC2jYgzyh
	 DRE3kuHsUY++NMYi1gAyAFcSQYsoGPSRpzw46aKgw7i3Qbdbo8bZUWf0gdT7AZydGZUyu
	 cLhZL5+g7+Ica2oPmKkX1zJTxu416ceOvnzVk6DwkvCm6vfwfPoHFe7DY/ha979rK6iQ6
	 xF1+jp9YP/DfvBFaDV+C5lklJPPdOeWPGm73bbpP0VoZ2u/iIMefkMIJC/hkUJrrLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwR38Rkd2un7NMTtx+GCSFKzUUv847ET8FowGciDzSs=;
	b=dMsi9WXlxYj0TQ1bLqakv1+c9Vaud6muR4J0vv7noaq8r3s3g3GG9MqhDUQUxigiJNWX
	 Bdnf6mWGtxyNDL23yKQGlDyMb2m2EC4rxWhzb3foT5xXP4H7Y/aTFPBqCW99DAzcdE48F
	 lbaVRfgQeVu8IpFIOZzoxiBln1hsEbujcEUZB2Y0EImMSyIgKXTo1ih5IhWq/3+ZXzOa6
	 f0U+Me7JlzuaxDIang5t+adJU3gelyliPr1n2iDgL0jn3XdR+FHe+vihGVozyBiCBc25r
	 eFziDq8DRDnQAoXT8HZQG2DB+qexMnkNH3ay9JSQExrmv9fYNhuO2m5/3le0ymJ3psQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c9Lg8NRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAE9606A327;
	Thu, 10 Dec 2026 13:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c9Lg8NRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7374F1F0092B;
	Thu, 10 Dec 2026 13:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910382;
	bh=AwR38Rkd2un7NMTtx+GCSFKzUUv847ET8FowGciDzSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c9Lg8NRwn4IbmFQI0ItMSIAIPA4rw7clhiNQqoUgl7nGcJ3AG5S8AKogJojve6K06
	 mFwiFYwiClA4mGuUA9RlpfEGHZdbyb+c+J9FULyTcs4pN6uMWXArE1+J2skAcEIu82
	 JGEHig5gnEG3UnJTwhYyDPsWZt0CqEH86cFeGO/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 7.3 093/509] memcg: flush nr_charged_bytes when the obj stock trylock fails
Date: Thu, 10 Dec 2026 14:34:00 +0100
Message-ID: <20261210134025.835003488@linuxfoundation.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

commit 391f7207cb876b1f68368f2f7aed5abfb242a5ea upstream.

When interrupt code, such as an RCU callback in softirq, runs on top of a
task that holds the obj stock lock, its trylock fails and the bytes go to
objcg->nr_charged_bytes.  Nothing empties that counter while every CPU
using the objcg keeps it in its stock, so it can grow without limit.

Users see memory.current and the "kernel" field of memory.stat keep
growing while the cgroup's real usage does not.  With memory.high or
memory.max set, the cgroup is reclaimed, throttled or even OOM-killed for
memory it does not use.  The counter is 32-bit, so after 4 GiB it wraps,
and those 4 GiB stay charged to the cgroup and its ancestors until reboot,
even after the cgroup is removed.

Fix it by uncharging the whole pages in nr_charged_bytes whenever the
trylock fails.

Link: https://patch.msgid.link/20261112013220.4064478-1-shakeel.butt@linux.dev
Fixes: 200577f69f29 ("memcg: objcg stock trylock without irq disabling")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)
---
 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3481,6 +3481,8 @@ static void __refill_obj_stock(struct ob
 	int i, slot = -1, empty_slot = -1;
 
 	if (!stock) {
+		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		nr_pages = nr_bytes >> PAGE_SHIFT;
 		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
 		atomic_add(nr_bytes, &objcg->nr_charged_bytes);


