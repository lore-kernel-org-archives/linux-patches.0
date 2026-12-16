Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444530;
	b=OTsP2VoksJznR3aA/L8khoAJWVLZJa2xB5HFk3onXQ7X+md414VL2HMyl71o/W/c0wei
	 E9yBD8x9S9DsWXoGhJ+fUe7Z6nJxI81ys+P5CxHCHJRS0RdZlZqaH4QaDtvguhNs7eImZ
	 h4sIXZRizE9THacq1g70LEbm/m7WKNSf0OpZGODAer8KDhSkKo4KMdp2HtrLoHDz4FBuW
	 CqPsqP2EC06AXUOBDsYZwqSYDeRX1/v/I0B3ZvfodlCu9KRNuv8Npp4nprRK5dXlYygj6
	 +DcKCPF7+GZ23neps4oIcj6rpxyVbsP3N12gf+wVNwMfteUu9/Q8I3leSxLhtBgPPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fIQVZ6ny0eDZj0bNBH8Vm1/JGjuZIvKUh/FYIXFgktI=;
	b=SE8YDO3UhY4l6DnnUSEEsgkF2jSlEMiXdc2k408nt+Gx7icWkAaOXdAzH9fa8kEFLGBa
	 R9gfQSqExdulm0yNyaAi/PjX2AWIXUfUyrq9p1mMrOkpyO+fyUFoELHRQKheLDH/Tqstr
	 JWEkqjU47QCOe+Ag1a4BMMDajltGHJ9lZefbMFLnvhL2NzS7YQkylDctAGx27H8oa9dDl
	 MgoSQaqX2FLjTTPLl+jgZhtSPClaS99uRHxsZyuzy1b7EerjRHDVtm5bFv0VOemCXmCV0
	 iA7SW/Fij8yJHeIek0aMnFL4fR2CPMD029geuTbLf7q52Ptb+UGMrFRQJ+1qH9CvRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1UlIXdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3280C606A339;
	Wed, 16 Dec 2026 18:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1UlIXdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368041F00936;
	Wed, 16 Dec 2026 18:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444529;
	bh=fIQVZ6ny0eDZj0bNBH8Vm1/JGjuZIvKUh/FYIXFgktI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1UlIXdy51xBjGdNazUWxGTUM1qd4QlrIP2Qi8duvGlFX9/04ky02fSXqYaYRXqs6
	 j/kPZPoMihi9gN8oW5bCYC+Ux0qeQQOvmQ3TZ2rT8C9Qoiyc8tVDwUUqXveTCdAPSS
	 JRF8BCB1PWb51OMHZxAULbpyEfOaGhAZChh7zFbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 141/540] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed, 16 Dec 2026 15:46:38 +0100
Message-ID: <20261216145250.096582624@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 4519baa7e98d6..6def9c38bce28 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5407,14 +5407,14 @@ static int __perf_read_group_add(struct perf_event *leader,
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



