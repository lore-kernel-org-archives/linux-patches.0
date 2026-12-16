Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440775;
	b=U3OhWqrMSN3PSSXfK/+bL/jcD7ukaSYEqs9n5YkZWh5vQRmNdQFsYS1zCHeBftw5Y1kb
	 QxKFHoPUeTPLow5qhl96cTrFAVfyT4QLovDB3pqE/eX2GCcdSHizIDz98cYkTUduGDP1w
	 I9B4khV7+j1uzDdE3gSjelNNDKF1zIOKTj9MtuuL9ScqUa5Kw2CHXd0iWvId2ypBGSV5K
	 m4TGGLRswFSk9qH2Ox0oc5VldyXdIEY2BKxakRQAQLVdiKEKWsdpMG8JLUYpCgoKsQXmW
	 0Wr2LRv8k4ktYwr2sQcGEiVNgjSKPbOKbwz7ORI6GHCxIEnFSJBmfTuXivWdR3oI2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oabkTjr2Gmm3HbbCtLfsCRrseibMK9+aRKNpKUW11fM=;
	b=kb4W5AjTPGwZ0OStcl+WHAL82lqT9NaXtOpEs0U7eivxhUaZoxnETMaGKPJWqGlzvu2L
	 dnzoh7edmjo6ZEJ0e9sKLp9O5EQBy16rLdWbNhB2h0DJubCH1LfR6Ewu/Fol28qrWKV9k
	 uGl6gGFgQKjuIdTaJP1IA1whpgnSQte06Fm6o8O1W12p5WrlK3nw6NaUGOyZdtVmVCWmB
	 uDRa1CwXj1Oai07JP5+vnw1J1rGGltJZAbqtfy0yyH6PN7lUbRhIZafRLzxTjIyWPvru0
	 QD4SiST/viTmlZOzixs8U7EplRLi+N5fcoqXN0v8tdf47dQbBYnDX70+GdsfR+jGHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QyXDnhJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37163606A320;
	Wed, 16 Dec 2026 17:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QyXDnhJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598F21F01566;
	Wed, 16 Dec 2026 17:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440774;
	bh=oabkTjr2Gmm3HbbCtLfsCRrseibMK9+aRKNpKUW11fM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QyXDnhJcd+q/KsSqG67C0L/UYyL7Lko3AhKdqLVKGTBDwujLkoubak9WD2PERgGiJ
	 JEB9Pll2HCzVHyBTPgTgEH9pEF/vciaeSsml4ymRTvI5wA5gKi2l7JN7wzNFwslxqP
	 wVsdWVY9io4O/txXrptwSDY6rOigniHxSZ9O3nPw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 189/747] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed, 16 Dec 2026 15:44:19 +0100
Message-ID: <20261216145310.812674420@linuxfoundation.org>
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
index b414a8e078afe..6e61a619a7cc0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5769,14 +5769,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
-- 
2.53.0



