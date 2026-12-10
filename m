Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916440;
	b=O6k++KJ3Gu28JGxYWUvhJzPjUpjDgw4HnBEG8NmWtsB+xp33b17BCkuZe3SqKE+Jk7/3
	 0iRha6VW/ANriXEvVf7TKLg8Wb9sZ/0cDZ6SXfufgeWkP9cc6CPVSSTOJKPfEr93g808t
	 IK4BovUP5ngNCpaYPieHKWfilrkd8JmKqJZwWDQsOdTqEGj2yQYVbQ7pxgxl7S7xzAOTW
	 Ru1aJ4TZgSi//gM1ONdeBISy7b/bil/ldoNgHeWk18pTozhk6OU+mU4wZbMRI/mJCa73+
	 dS6zYicP/pPEVcbh43GunQDYz+EUU5J8MoKxS7gf5U77Y/OlDB0Yr4zhgQo+zG+xvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YnwEW3snLjOlldZ8euYD1mmlnxnHPlb/AJNBAZiXBME=;
	b=hdSffKsfGBFybpoATaw5cZVh1E1RpgiA+kV0f1VyXPa9hXJRP4kp8LmE//Y+LBcNIgz6
	 YJyMovc5t+TLxXvQVmNiD+e/GJSOcP7qu/ZwjN/N9pCoeIUGqczGDhMM4PHuSzYB3oodP
	 K1ikE1bRKm2mkBqpJMYAp6WZympgKPuEM6ykXJsnsVg8iiviOuql6p4DuKYJw/u+A5niy
	 itMSzARl86vBAa5Gl/bhNPBZVOQb0ak4MFQT2QFX2jM8wEbg69Vz9tpg0YjO82kilVPt4
	 EKYCtfZKZymloRs82aaC28VDo8FSK5hkN4oe3axVDKW48o3OPQkj05SvbLiTJteEDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rk2T2P0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542DB606A31A;
	Thu, 10 Dec 2026 15:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rk2T2P0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A600A1F0092B;
	Thu, 10 Dec 2026 15:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916440;
	bh=YnwEW3snLjOlldZ8euYD1mmlnxnHPlb/AJNBAZiXBME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rk2T2P0kfxp6bdd9pvSjD0xBQskzL3TjNkFskMnv0jvfgHWAQlEogSQVyJE27JHqU
	 nTBFdDyGGsy9+p7qYm3lAlWc5r5K5JvojpMeW740QyPeOAIyVr840/IG9nxT8FGtRX
	 Lq54iOR5Z+kaNiYN+9IiCd4UrtZ5IjWzfmMWm9ps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 376/502] bpf: Reserve cookie and ip in the trampoline for tail calls
Date: Thu, 10 Dec 2026 14:38:44 +0100
Message-ID: <20261210134033.133713026@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Carried only the call_get_func_ip assignment into the verifier's existing do_misc_fixups() because session tracing is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 359f50238c1a9..6bafa57950d27 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19548,6 +19548,7 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			 * the program array.
 			 */
 			prog->cb_access = 1;
+			prog->call_get_func_ip = 1;
 			if (!allow_tail_call_in_subprogs(env))
 				prog->aux->stack_depth = MAX_BPF_STACK;
 			prog->aux->max_pkt_offset = MAX_PACKET_OFF;
-- 
2.53.0



