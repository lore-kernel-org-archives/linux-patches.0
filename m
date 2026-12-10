Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914943;
	b=RlNuT7iuOw0PW2z+Ax+ZJuCyDxHkRWOHBZqMg3AuqU51TwZIE4lHGeDJD/eNmLqNPS53
	 oy6RwZGXIqEZLuVHqGac+rHoV0DYHSU/akCe0fjZebQeOQsMTM9jW6l8IoQCwmD+Sc/LT
	 wsB/3dix1ifB2opAFqGY5vpzrCXGXyDYDGQZfYIDEpc9kHlmxKblg0tl2wnEokgXZyxXB
	 qE9CKAAVkU5O1NVwn8C5hc5T1b18EzlCNltIgSjhwGL1wxQ4r7Rz5MAXWhP4Cf/e1+/MB
	 vNJJPwfYMegWxi+akKIj+PmXkdOCvks5U5EElJWaMR6X8J8gKMAt2rP538zotHfgnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxh0NRpqmkCDbogUuqpkF4RoMYVb/lurJvDikMPqtCY=;
	b=n3n+AmxIyfnHxBHfoQ+Bdzq3giiBafRFMgf9523Jrsj3cVHAB954vHE4UcHqXCO/Y6+R
	 sOocVscuU28tfxlog6RzB3cTIs9poq5bd6wdOrAOrJWdCZe7cL1GY0/uXqxSAcT87x/l1
	 ZRwWKxX/j84pR1sqIG/DpvCh1VfOcvcD3KZ5amIl96x/bamOn7wmZokmeJpLhRvHJvjLN
	 DKXqmAAId2seya/opXFji1q8G9qS4A5WcK22kY243SS1Lz+rHSUQJDpMXC8b0ubkRRoXy
	 2UvOMO15Ka8Uez3bKdohRRAzurC0AYKM9IrIMXK0vYSJUy9bCFOIg653s3yRQQKH2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxqAYAjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0429E606A685;
	Thu, 10 Dec 2026 15:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxqAYAjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BBAB1F00A04;
	Thu, 10 Dec 2026 15:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914942;
	bh=yxh0NRpqmkCDbogUuqpkF4RoMYVb/lurJvDikMPqtCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bxqAYAjSqc8g65CjOTI5EYL81YsO0JCQLQ1W4QoyoTrZiX+YvbRvfnC4SA7DpYBlr
	 wqH+vRl/fi4gGqkymirrlEoHqudmFdPhGLy+CLElnsPN8dW2B0ju5uHIwqL+fqOE4K
	 WVqt55kmy8wfcdH0nyRzVP5/IuaE+s0HFQ4LTuV4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 448/592] bpf: Reserve cookie and ip in the trampoline for tail calls
Date: Thu, 10 Dec 2026 14:38:39 +0100
Message-ID: <20261210134043.618463230@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit bf675c92165500367509fc126338ef3dea4611ed ]

The trampoline has a session cookie and the address of the function
only when the program that is attached asks for them. After a tail call
bpf_get_func_ip() returns what is on the stack, and
bpf_session_cookie() points to the first argument, which the trampoline
passes to the function:

  KASAN: maybe wild-memory-access in range [0x4141414141414148-0x414141414141414f]
  RIP: 0010:vfs_truncate+0x32/0x450

Ask for both when the program has a tail call.

Fixes: 9b99edcae5c8 ("bpf: Add bpf_get_func_ip helper for tracing programs")
Fixes: eeee4239dbb1 ("bpf: support fsession for bpf_session_cookie")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-9-alexei.starovoitov@gmail.com
[ sashal: Adapted the tail-call fixup to do_misc_fixups() without the cookie assignment because the function-session attach types are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index dc682c80346a5..31d086cea6d66 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -21570,6 +21570,7 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			 * the program array.
 			 */
 			prog->cb_access = 1;
+			prog->call_get_func_ip = 1;
 			if (!allow_tail_call_in_subprogs(env))
 				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
-- 
2.53.0



