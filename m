Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911830;
	b=QKr5HOstz5i+jyUqVoVdBuzl2t0BWFSJ2ao5fxPRNctDalukHwVgZkWacmpTxESxZr1K
	 MmAzxxblRQ+CRJtdWidFqKewVWaleqMwWySSq9u//DfHfneOz9nGPCBPvBn3IO+DA8IQC
	 N4RlX5oIIPCH2Qipt9Z3QKZ7fdY3Q/KDlSXYOIKHJaIA8dw1T4xKpRWkcAhivamhDptRh
	 78ufN0cEm9fpLpN1ZoRp/vyswvkzPK95pR1vG5BsPAw/m7Jjhj674377zLz1nLA2c2+Eo
	 BM0dwkVAKom3PniFyKq7c/cOU7cHSbpaN9Iip5MBo6P258o30lUQ3701K5MQjwbWOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P1UQ20lEMI59K4lBhaNYwGhDk2zLbYWxCdDxPqJzIVg=;
	b=kIWbqLASEqiihFv10Tg7kZ4VJto+70zONW1R0Vsy4JRSuJZuGn0eF5kthrYnEVdccrmg
	 t7ZELJEUZLRo4ufuppuqK++i6KdqSzL0rzgNGQlDDI/N1P0QSwl2XCJpSn8B/5e8Q5Nau
	 qdNEhg5aTnMNo9X28Hc33xhArTvokKjIY/42THd0okBNZxv6wnVXYE4nBHkeFljp9oBYt
	 AZxH/zzzddN9phhoo0z1zsnxjpQURaXxKcC9rktZS9Gydlr8WQRuRJcJEqrkOeJregFK/
	 kR4g5AvcB/zNGwRJ7kEvH6G1dxE209++4TGqQrsXVPnHTZWs9PwkafYQZoWgZmdL9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rEKOdgUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FECD606A31A;
	Thu, 10 Dec 2026 14:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rEKOdgUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012C51F0092B;
	Thu, 10 Dec 2026 14:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911830;
	bh=P1UQ20lEMI59K4lBhaNYwGhDk2zLbYWxCdDxPqJzIVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rEKOdgUBdaabOKeM2j7yA7Gnb87ZXZs2moUmruXMZL070z+e2OVqrFOdFSvGmlJgU
	 z/qk0ePRO0umhUEiIE4u8UsC1BH3YvgESvLYyPxuCobdJdVyeQZfzbhgzKfrUcUazq
	 uN89Y60iPZQm2KcXihzG4UyBa6lp5v1JT/nOhjOo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 061/588] tracing: Validate user addresses in faultable buffer copies
Date: Thu, 10 Dec 2026 14:32:13 +0100
Message-ID: <20261210134033.606995145@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit c62206dfe9c80490de8cc2d211fb28eea4958240 ]

trace_user_fault_read() uses __copy_from_user() when no custom copy
function is supplied. That primitive assumes the source address has
already been validated, but the helper only checks the destination
buffer size. A caller that passes an unchecked kernel address can
therefore cause mapped kernel memory to be copied into the tracing
buffer. The original syscall-array tracing implementation exposed this
path to syscall arguments before the syscall validated them.

Use copy_from_user() for the default copy as documented. Non-user
addresses then fail the copy and follow the existing NULL-return path.
Successful user copies, buffer bounds, and preemption and migration
retry rules are unchanged.

Cc: stable@vger.kernel.org
Fixes: 64cf7d058a005 ("tracing: Have trace_marker use per-cpu data to read user space")
Link: https://patch.msgid.link/20261110054411.75788-1-kylebot@openai.com
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: trace_user_fault_read() has no copy_func callback in this tree (a9f168726422 is not here), so the __copy_from_user() call is changed where it stands ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index b9b52f58402eb..4f12deeb1dd0a 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -7397,7 +7397,7 @@ static char *trace_user_fault_read(struct trace_user_buf_info *tinfo,
 		 */
 		preempt_enable_notrace();
 
-		ret = __copy_from_user(buffer, ptr, size);
+		ret = copy_from_user(buffer, ptr, size);
 
 		preempt_disable_notrace();
 		migrate_enable();
-- 
2.53.0



