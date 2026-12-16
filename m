Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433432;
	b=WceC3BXJNTuJ0+TlldcMeNGHe/if8ULEU2D1gqG/y32OS7Fw7KNXjKRHpUdsPFPDi7z9
	 NUu0KWJgMSlD4UdDHMkCqdvbLPk4ECR/R7iX/gaSmG6XSSjb7mASzevoZ597mgpMxlcjO
	 mCvcOF6kJzEeBh9cUcWohrJw7hn8Z5ScvUkSEr9QeYRmoS1m8jn3DrkfgHmxZxz1Xy+9q
	 xWL/14VOlqjvKc6juYi3UftTp4wvyV257GofYDWuTxWHSVajv0facYypo+OMZkpWvcu+D
	 oyMav/O3KVEdmUgLHfzcH4+7ouRkXrRpHVQ16qOYSf6oGv4t8XLCh0lyl0QwSluMf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVyDN3/ZEWZZmsEAYIKB2ipxAHPvFP827OYvQD4ChyA=;
	b=ipwKpaf0ROwxcJkBDO4KIGq5dmlZg4VmNGOVauE7cShIPAdL7lfWg1P2TzTUp4M/zS6T
	 PwrF9myQbRPAzJ4aiCiIRTtfKfYfAjyvlVHGZ6tx0PL6Jm35Ql0S3Hy0gQ6otKBqqCera
	 TALfJkrbJTAyCXpSiKPtTRKKxG3Rx9Tg0fHcGaTtSRoPGXSIuMg3Zd4X7ZQ2HPtuf0aY9
	 jrEsaDxAIHqCEfP5cG+E6t3GaXjXtmg55jhYHFxG44RFlG39Lc8/V54LrfN1/6nzPR4iX
	 k3whIXHLfnt7tW4ZoA5iYCElynPddY0PZBqT65VbuojNZ3yxQyA0dpRSoIyn4vlXEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LxDsuNYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE4C606A31D;
	Wed, 16 Dec 2026 15:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LxDsuNYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4001F01562;
	Wed, 16 Dec 2026 15:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433431;
	bh=mVyDN3/ZEWZZmsEAYIKB2ipxAHPvFP827OYvQD4ChyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LxDsuNYB2NYNX0N46jGwznPBsMASqSMWfEM6ZA06Jp86mgBe9keERc23r34DrGU0x
	 I6ImGtBCWNWNZRCMEi8Wshk9Ue/XzW6TPMiBJ5EzWBW/1R0OdJUSFGQi22NhNnl7X5
	 1wFjjXHK3FVrkFBGXfzB+vxphfkaJzqWIcEzX3r4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qing Wang <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0164/1124] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed, 16 Dec 2026 15:38:25 +0100
Message-ID: <20261216145346.676485362@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 48fee445fb414..4628b27895c51 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6170,14 +6170,14 @@ static int __perf_read_group_add(struct perf_event *leader,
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



