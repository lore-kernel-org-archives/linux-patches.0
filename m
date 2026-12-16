Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442749;
	b=5Hp/Wh8oO4PIG9d0wRW80vuJ3WQu6glLzRV5H384lkKAOA3s8N2PJJo8aZxyX6qy//RI
	 X9+NYImoHA+2ldSRHZowLJUUGV3oPxBS4dLv3P3emVqTyc5QkxLZ9xhLGcS2EmHzsaTLs
	 gjQDs8B015ZM/HXMXqA9SDn20aZGNhqY8xML3/cKSVJ+hljslFUwK+uJubXCruJ4/sWA5
	 njtE8Q/s8pIqqTJWrxDS0tLHBrJ1/jSDt7Dcb5gYy7tPDgSfgLtKkQ78SuBQA7Nkr1ubw
	 TTJG+Z1K3AfHVrcv0ilK/0NwD11YdpP9LW1o9oklzSO+bgEtou4YtEFUjoJSdT2A5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stsBPoShyi+kD1AEIpS8dolceYFpbZaUz56SZgmApek=;
	b=I7xylsTRcMvk7kPDQvPEiWfYxARReyFZEdC4zZe1UvOPQPAjkbVvB3+vXb51IRJuXROW
	 nUZyrhqz1h50r2aXQGqAoGTDQHrVMwK3UjIqV8tfLY+v4e3d+WYKKx04U8sNyBUi+bGhC
	 rQAPSM4OhhfY6/qf+hXWR1Uy5SD5mIRT+K7CBkfhfRbp+LxiNk6wJJ2G/n9h+tMM0Jafr
	 oTgMZm4/DnymuDD5Z5bwvxfNc70V3iBKHDF8zeKP2eTs4IrAKUb4PuojEtTVE8nu+AJAv
	 xDCBJT43uWLxv0tOVfLqSHPykeO7UgngyUiDZ0Yd4acQytf+ixtuXUJjT/TEk6z7BMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysdDxXbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F44F606A31D;
	Wed, 16 Dec 2026 17:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysdDxXbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925741F00936;
	Wed, 16 Dec 2026 17:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442749;
	bh=stsBPoShyi+kD1AEIpS8dolceYFpbZaUz56SZgmApek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ysdDxXbT/Ei0e6oMg3QJTqqbsPtjnfpJDJ0c75Ost+Gh+GhCPsA4/1kyO3hHk+SMG
	 BkQ5uvbbZvTP+wzcInbe1VOROwskBFcDNsAbi3L+duC4vQBK8G/cY91XUdo6IqCeNi
	 LhbrV/qAbIVB+WHZtjdZSm6gOigCnoYVPbENpfrM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 146/631] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed, 16 Dec 2026 15:45:22 +0100
Message-ID: <20261216145258.014385990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Qing Wang <wangqing7171@gmail.com>

[ Upstream commit ec8f9151f5ccc4403ee0e8687104b9bff193d389 ]

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

__perf_output_begin() only increments the parent lost_samples count,
and all the child lost_samples count should be 0. So fix it by the
easier code '+='.

Selftest result, by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
`+=`        496         496     496

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Suggestions-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261210055944.3521579-1-wangqing7171@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 5875a7b94ad13..6a791a5d73a37 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5620,14 +5620,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
-- 
2.53.0



