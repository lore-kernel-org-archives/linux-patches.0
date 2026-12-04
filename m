Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383624;
	b=MS1vjfnfqiHRqNV/06gMLD8LwBo2rvb+gc7fqMG1zFzOlZWewam4Ns8s0hRCd/MHWGuA
	 VtJi2PAuK9mlpeGvQjBaw0nyKhFqwfquR2H7eBCo+F4Oew+Y7XskR5s30C3dtXTDhlLwL
	 21zL5TtmytlGiDtGANF1gv15oaDwgTPKMQXfOhB+CrH00r4oloyscxkX566eQR0bUwhIB
	 cjmNXAlJ0Im3qWowO3lD3Jgu+dKY6QlhuvpdytWba9Jvt8BLMbbmYe/15qiqFdqemV9uf
	 +BX7DOyI1Mu+3DbPnT5Z7v45YzUS4o7uxJupFPPU25VMTJ07Vp1CsutUkN9c2sbNp8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fXITE7kIGC4VmgHt2XeGe4lEELl3WmE+E7dwu0/Jv38=;
	b=ropgyPlkQL6XLeJi1U/XMD96kirXR7WOkbbs/PVgPITwdB17TAK+6uuSKeE+xSzmYKZs
	 UDGzuhOxUFlndVJq2CsSvGXeiMnPs/27JjLflZ0qcmdgzd5JJA9Ad9RATZNm0WokwcC0Z
	 PiZzfSgKkfRZ1Dp4FYCYC16FilrV5BnQ5x4bQVIC6zv8mdb0AXhT3cMp1K7EZgI0GB4r7
	 vcsYTf5QSfuPNchDdHOE5w8SZKRdLoNgiMls5F8RvAwRmR6CMNiXVD8D7xyencQl+s/b0
	 MH48ItPdLLrkaHMSebzUBvEfFgjw1MZNQq/bOVozr2HicJTVYi8SzojOgPvZU/U4cIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nJja8Jx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256EF606A334;
	Fri,  4 Dec 2026 11:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nJja8Jx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343C1F00931;
	Fri,  4 Dec 2026 11:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383624;
	bh=fXITE7kIGC4VmgHt2XeGe4lEELl3WmE+E7dwu0/Jv38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nJja8Jx9oxviG5klV8Ltuwi5ZFkxYi84Xk3an4ojnvDpgrVaUuR9Ho7YSw3BozmTS
	 MHpoAWA5oL4ekbWYfvj1pj1xStf/LIpWKfyYrT0GJ+q1RjHfQy4friuJ6pSty6kuLq
	 VMsXzci07sbeYROO48IGdSAWNdIlex3zqp09wig0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 301/555] bpf: Require CAP_PERFMON for dumps of xlated insns
Date: Fri,  4 Dec 2026 19:05:44 +0900
Message-ID: <20261204100620.831189258@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

[ Upstream commit b8aa487429d46a72881933c026a6ca2a8e72d6d2 ]

The verifier puts addresses of the kernel to insns: for ksyms, inlined
helpers and hidden arguments. The dump of xlated insns hides the ones of
maps and calls only, the others look like constants by then. Give no
dump, as for a blinded program, to who has no CAP_PERFMON and can't read
kallsyms.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-30-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index dbc2646e96a14..a844f01f27760 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4795,7 +4795,8 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		struct bpf_insn *insns_sanitized;
 		bool fault;
 
-		if (!prog->blinded || bpf_dump_raw_ok(file->f_cred)) {
+		/* The verifier puts addresses to ld_imm64 and mov insns */
+		if (bpf_dump_raw_ok(file->f_cred) || (!prog->blinded && perfmon_capable())) {
 			insns_sanitized = bpf_insn_prepare_dump(prog, file->f_cred);
 			if (!insns_sanitized)
 				return -ENOMEM;
-- 
2.53.0



