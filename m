Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913141;
	b=BHXXzTN6pqeQ/RmJNJ/W8T97qYOcZElYSnrBZXpS/vCHBPqpPLEcypQ6zO6xCqmTA9G/
	 JufEtIdCzmY+2UxO268gD8hR0tCuf6fPPSNhC6qye6xd8wBszhxWb7gNe6Z3L+WLsdlfP
	 UpoSeejI7NVsmQ98EA8tLyVWNSYaFbJE3X+fwIXB/fX7fCfFpu+EeCYeOWhNWeJL7S+kC
	 ZGqMFRUEyhKxwb6Kd/2Kc3winy2/NPXo2dRIqscn7aZxK9lQsCjDG9ayeMc7JhHhRAGEb
	 ctZzvhPgjTTF3SvnNfoREVKVOcJQjrCpb3aVo5PpHucOSRpJ1ZAe7VL0tYw118xHrEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4YT76Fpu/Y5ZufPK3OUyF6hjyYOWLBWqopldP/2wjuo=;
	b=Mo40y/RZ1LAHSo/R0TK1i7a4DxxjmLZGK2s5UnTGMgBv74IZFsvdPwBz3ddDNa06SSp8
	 AtzGtCYrn5HFbcNtJp7/4HdBja1vra+rYyA2p03rVVConxBy9mr7MiMfJ61k5xIdgsa4j
	 kPEm7HjgZNZdVknLzqrvO9oBqSMrVbhotQEGw3wJWwpKPHaKRcUhUGQb7JKAq+pYYHg47
	 r9cENTa6n0ryVCJDaAux+aKE6I+5GTZEFkbZWsd3lyKK5nMdarFHWhMdE6CkrhE+IJ0PN
	 vl9QYk+N0lRv9hxH6hP9HnSFUbM8iP/zh4IsYoAm3UBQIQi2T7jGxOHdAgJgsQs3rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLkL1FB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87691606A31A;
	Thu, 10 Dec 2026 14:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLkL1FB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC02E1F0092B;
	Thu, 10 Dec 2026 14:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913141;
	bh=4YT76Fpu/Y5ZufPK3OUyF6hjyYOWLBWqopldP/2wjuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jLkL1FB8oCCG/6tGcM+/vmAyGzM3UFw7NvukJjJKNQwJobL5f+UNOGsUonPwSkbSZ
	 XUMCU1tnca9bgIKY2yPiO7eAVydqApkk1IvWuw4ychJh6DauHpz8XwIC+aoDHxVsAZ
	 UD810+NV5m0iwPO9tF8CTlydEofM9iYfDc5xiwcg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 409/588] bpf: Reserve cookie and ip in the trampoline for tail calls
Date: Thu, 10 Dec 2026 14:38:01 +0100
Message-ID: <20261210134042.369834024@linuxfoundation.org>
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
[ sashal: Adapted the hunk from the split-out fixups file to the tail-call branch in verifier.c and dropped the session_cookie/fsession part, since those features don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 0d0c5a8e36d88..ac4af6ec4eb7e 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -23211,6 +23211,7 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			 * the program array.
 			 */
 			prog->cb_access = 1;
+			prog->call_get_func_ip = 1;
 			if (!allow_tail_call_in_subprogs(env))
 				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
-- 
2.53.0



