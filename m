Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388019;
	b=GoHRlSe0lgUi4UNM3cW0sW8kwzQyTLNtg+H3iQfFKFFCBo3x/0e7MGBs+ilkFYtVD6nl
	 Cfc+wH6zuSBC05AHtnZLr4DaTNNTjTpB26k4z9hswdki6lhqyNh61hkdAXPQzxslYBKVo
	 eSmoJu0jl+PvxIhLAdBHLsinYxH4lXuioj7srMgs3e8hMHE4oAwSvuihvI8xlgjcHr7qv
	 P2+/DWjKtar3Az1I6Ihnlbg8QdpBPjraALrO9OYkdsALXxEhSw7VioQoCJ/YT7vtp7BNS
	 be+3HOth1Q0oSrWBcL/6XlH+vP1SoVjSdMBTcsRKua95bxzgzx9kW7QgoTD6AfXuvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INvZAP1qv5F0PMSziyyclQcSWmnTja788hD6qHgxjB8=;
	b=ygdtiC6PGMmr6aqW+gumzrH81mMfTw5iL/iQ/m827QHgDWEgMftI1xAuKnLIVLYSkjyV
	 bK4LysGbuyo86kxlPGNK/pP6X3cOCstEghjcK2bbdQYG/NY7yPvhp3cNrz0CYOad1zkng
	 DoqeFsxnPqYxdzExCxndJSEbi2+9Qfy2KC7+iEqq6tLTESQ2fNDxuws8QwAx3hPaUdZgM
	 DIj9xWAaLxUjar9C/Xi3x5CjecYoi5BWm0Ofntlf/isqoNSM0cCujV5tOD6sUrgKmqxjY
	 c11meDQVLdURGtstrsxG4ccTWqIyn62cI5sZa8sV2D58xMw/ydIoEF7nfGy/w/9dEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hQl4VCOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FE9606A32C;
	Fri,  4 Dec 2026 12:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hQl4VCOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86EA31F00931;
	Fri,  4 Dec 2026 12:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388019;
	bh=INvZAP1qv5F0PMSziyyclQcSWmnTja788hD6qHgxjB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hQl4VCOiOgdXBCCO/auR3AWVfO0eAhen3JEXIyqaf88uvu0ifeWgOYQdOHVqmGF5A
	 /HBOXGoukWG5j3qqP9sJzp5IImtWYtWcluswh2Rx0y+aRWMH77mlEZedvJ1pIxW/Ul
	 kqlLigreRpA/VBuDw6x6eRlH10Kb8Ci+dzdjtDK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0413/1059] bpf: Assume no bounds for buffers behind a tail call
Date: Fri,  4 Dec 2026 18:59:04 +0900
Message-ID: <20261204100655.038507524@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7fa323d77688e8b62b2f0bf6c3208a2c96d4a5e7 ]

The bpf_map_elem, bpf_sk_storage_map and sockmap iterators hand the key
and the value of an element to the program as buffers.  The verifier notes
how far a program reaches into them, and the iterator compares that with
the map when the program is attached.  A program that does not touch the
buffers passes.  It can tail-call another program of the same target,
which gets the same context, and whose reach nobody compares with the
map:

  BUG: KASAN: slab-out-of-bounds in ___bpf_prog_run+0xa46a/0xae80

The program array can be filled at any time, so there is nothing to look
at when the link is made.  For the same reason a program with a tail call
is taken to use the whole stack and the whole packet.  Take it to reach
as far as can be into the buffers as well, so that these iterators refuse
it with -EACCES.

Fixes: d6c4503cc296 ("bpf: Implement bpf iterator for hash maps")
Fixes: 5ce6e77c7edf ("bpf: Implement bpf iterator for sock local storage map")
Fixes: 0365351524d7 ("net: Allow iterating sockmap and sockhash")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261017163745.3341787-26-alexei.starovoitov@gmail.com
[ sashal: Adapted the hunk to the pre-split layout, placing the added line in do_misc_fixups() in verifier.c and using the old allow_tail_call_in_subprogs() helper name for context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 49577f7cf6262..da7cfd5320e35 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -14398,6 +14398,8 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			if (!allow_tail_call_in_subprogs(env))
 				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
+			prog->aux->max_rdonly_access = U32_MAX;
+			prog->aux->max_rdwr_access = U32_MAX;
 
 			/* mark bpf_tail_call as different opcode to avoid
 			 * conditional branch in the interpreter for every normal
-- 
2.53.0



