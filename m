Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385834;
	b=paJc7+XzUOt+hsCxLGiJsdMOUkiNTEN00iVCxYn+TfEQLQ655sffycjMLAKDp0Mce5jY
	 o7y/oWsmnwrmqGAr0AoOlcpA3T4hO3O8NfYE2X5hn/DT/kXhqv7Q9dKWG6xkxUuZZei/S
	 Lm3pz9SpSGOI3jQX+4xJku2j0fo1+WQvqBWInXGVZtipv8rvzUJkI444DuUY75EKhgFzE
	 j/5Dq2U6fpcBjP93hJczdZpYhH98NnNpychjmoQ1Y+zj0p0rASZt7u5NIRIRsRDzxVosh
	 5KtGM+P+7QKygXfrZGbWFvgSr8x67BIAns0G7qzx9nhSXNLQrYUHN0cxDVS8xwaW4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e9GSQdOYImOwwvh50dsyymkNdmz1y9nBcGru6meLGZ8=;
	b=phUnuiXFWbSXvFxS9EjjIV4QLwqtcPmyFUM12ZGborxTh/VJdmLydzqMcgB4VPzgv19Y
	 HyOVHS2mMH6zYofUk0529IVppbsCe0QA9H05Uf2CIW4fVnccDtqTjSQOoPa3UPBjn3bwe
	 KS0TZJe/+GDVGjIRabd6d0lua+rXRV/GMHMCblniQR8TJJyJX5MvaetuKNEOHO9EHFak/
	 m9j/4C9nNDbhw2DQ/OPtZqfiHdCLYpoLSe0WcfgyhoKLca0aJNVPe/lm6Z7A8r4AEIBMM
	 sRT7/i1Xilmaflfa2Xyf7WKuso4BE/qsz5ZVouRAnBwxYUMG8jSNzOnXnqt/ZH/Falw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OMwLUA1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6350E606A330;
	Fri,  4 Dec 2026 12:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OMwLUA1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C981F000CE;
	Fri,  4 Dec 2026 12:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385833;
	bh=e9GSQdOYImOwwvh50dsyymkNdmz1y9nBcGru6meLGZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMwLUA1Djw1SAUoxeABmKJaSyaGtaR3P0Wqb8DryGbsTd0OmlJ1X+QhGS1LM9ezoO
	 qYlYN72xXydKOeoz80xJ7T9BSwYl+xIXokoVqwDvBvQT7HN/LWqCTYOU1yFfiYEjw+
	 M4pP3H+tmJrCtgPYseJ5w/iCl/WEfrRA1BFxSCQw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Molnar <mingo@kernel.org>,
	Kyle Huey <khuey@kylehuey.com>,
	Luo Gengkun <luogengkun@huaweicloud.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0710/1167] perf/bpf: Remove #ifdef CONFIG_BPF_SYSCALL from struct perf_event members
Date: Fri,  4 Dec 2026 19:02:17 +0900
Message-ID: <20261204100720.561467796@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kyle Huey <me@kylehuey.com>

[ Upstream commit 14e40a9578b70cc5323e55f61292a7e021f6037c ]

This will allow __perf_event_overflow() (which is independent of
CONFIG_BPF_SYSCALL) to use struct perf_event's prog to decide whether to
call bpf_overflow_handler().

Suggested-by: Ingo Molnar <mingo@kernel.org>
Signed-off-by: Kyle Huey <khuey@kylehuey.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://lore.kernel.org/r/20240412015019.7060-4-khuey@kylehuey.com
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/perf_event.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 1a0df11dddc14..b504d7eec86fd 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -809,11 +809,9 @@ struct perf_event {
 	u64				(*clock)(void);
 	perf_overflow_handler_t		overflow_handler;
 	void				*overflow_handler_context;
-#ifdef CONFIG_BPF_SYSCALL
 	perf_overflow_handler_t		orig_overflow_handler;
 	struct bpf_prog			*prog;
 	u64				bpf_cookie;
-#endif
 
 #ifdef CONFIG_EVENT_TRACING
 	struct trace_event_call		*tp_event;
-- 
2.53.0



