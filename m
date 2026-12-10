Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917704;
	b=qn/0FWe2RJuGGl0ODhdzZNtAvsLiB4MNGrWMrDYhctOVhyD5QMsY1TLiOe1/zoyP05ZC
	 EatQSj7QKnFIJM3P9YfmzuV35SWZEziADdd2Zz1bq98eM0JGOb5kF2lomNdl54H/1NhIG
	 7uA13kCrhnQuld6/62dmSneagwuvXOkZYOZCaGvg7P6VfomyJVZpzIJfL8IrwpDXkYcdK
	 Hgw3kAznLd+h3l9ebPROG1nyKtP4GacNgm+kzpYZHjrp0CMCw2mqDnFW8Tqa+WD904WRj
	 6Ju+OpBUzN3AgO71XAc2jUzH+mICP4hkV/YvmcmAr3g3enz8Nno+05aIEKZeSKOe2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HtfkN6GGO6A4Xn64rJZj1AYdS8UhIq7OebPk5gPCZnk=;
	b=uIluDwEKTGkbxYQabtlM8FQuStiep5eaH30KJ7jeiPVys/jsD4gXjHXB7x0C6OYbOlo/
	 mHamv1NrClLdLkbvvy3GFD8OsQuqUpX10BWnM7zbEY/TGZ2RQitSU4N60oLbV6yXcZeMj
	 2QrLHSt+XF1CzC8WKWAhakj3FpcK+a66x6h3x9AXCzrltzgE4vUrYYUYhhQTTTQgw41br
	 bwV2a9EKelLjDkzxmhcuzO2+nx7G8NGPafmA6pNBrGyzmi1AUxewt/LXfPXW/SjRPvrT3
	 FmDa+t4aFso30Y1MLF/Qcz6iJWNWawdznwXvSc4LiRz3XPh7xyRxZ34EgBUfX+JU8mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EW/Epr8h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD98F606A325;
	Thu, 10 Dec 2026 15:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EW/Epr8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4D31F0092B;
	Thu, 10 Dec 2026 15:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917704;
	bh=HtfkN6GGO6A4Xn64rJZj1AYdS8UhIq7OebPk5gPCZnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EW/Epr8hN/gJnU7VS1K7/glasWUrrZngvGOBzhcBBG8HvEsD+KIBx1xnCyjvz2epD
	 9sLYE+5ZfF8lioGJ4ZrdDFXukgnbuL3AWqwGZjBUsrSY07mpFSXt5Tj7WBK0DzlgoD
	 9F2oxb1T/Kj41S4RYfASPhmIhVSzBj48UNQDAzQ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 325/443] bpf: Reserve cookie and ip in the trampoline for tail calls
Date: Thu, 10 Dec 2026 14:38:48 +0100
Message-ID: <20261210134028.745741816@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Dropped the fsession call_session_cookie block and moved the one-line call_get_func_ip = 1 change from fixups.c into verifier.c's tail-call fixup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3194b8f67c691..9dca1d522a613 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -14395,6 +14395,7 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			 * the program array.
 			 */
 			prog->cb_access = 1;
+			prog->call_get_func_ip = 1;
 			if (!allow_tail_call_in_subprogs(env))
 				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
-- 
2.53.0



