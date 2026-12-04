Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385930;
	b=Sh/fnmRqbxAzorIb1/HlX6Fyy5mtxdnk9qDoZNxidKG+lNwZtxwacn9f3sRxCUfXT/Ca
	 Uanc7AGb/kE+mY5rJcmogW70wOBUenPizOguyVpdTBqNh57EFtiljalUTRxpwDxIoSivf
	 VCpRoTxCda1fwLyHfcvBPygcG3g1PCa7/iFZlSTqTH0YqPus8nbseq9qaO/yxS4E8iGvP
	 3dvnpdSRxSpNhWiWzAgElAKQl8K5EzEWQ0bBFrGbL34MIcCDlRbMf1QorNlocJ+g57tJP
	 VJ3v1r/0fYJ2Qu9NegZxhHcVsLYd0ZLnyJz/DcPfzSrpxpw2VJv6M2UV29a7Cv/+49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qOpb+7hQHPXZ97biLIfY3r0NZDapt8+ptIQki0XLLX0=;
	b=fTavXwxtnn8CLfJmJXPgTZji2jpavLQQA8v4BVM9/p6bQlNMKvb/+h7CXKuFxbsEExEL
	 3mp0u79V8M7sBgSAPtvWUcpug8jrzxwvB7SZwZJD4n5qEjxkDPydy9Lo0lpllzp5TFrIj
	 TJuObNgEbeYt8kBJuHGzs6I2wx4SeNVHOKLI+ic3AjMwvXMh3SKv6gZRZWiBkAx5RlG6Y
	 2hJXdKvdHID8mxq2wlWW89rSNbDBHE96HMt3QiWEyZXfOG7EQzLNfubfMqCR/xCQFbq+y
	 xU5kEVcMWjk0M/+kg4tmDMa/o7HtOH0wEUARkAHtqJi+pBljsHI8eTdWDLYhIprvEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wo1HZLVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12DD606A32D;
	Fri,  4 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wo1HZLVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7381F00897;
	Fri,  4 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385929;
	bh=qOpb+7hQHPXZ97biLIfY3r0NZDapt8+ptIQki0XLLX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wo1HZLVHhakMWZomiSrde0+0cXJ/0mrSS0FLwgbBxB/1vZ9gZ2rNiSHQEQ9iFCiYQ
	 1JwzASP+b9xg3AewxUOg2oFD6y4fAuUE1qm0KjdCsAX61b1I4vSO9SmvRVXkHsXpxo
	 /NuwF3PJgc8vWsFH8FyS7zjbmgXpfuCAFGKZ4bHE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0751/1167] tracing/probes: Fix user-space dereference string array store type
Date: Fri,  4 Dec 2026 19:02:58 +0900
Message-ID: <20261204100721.632076579@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 2721573e6c6faaba2e31f352f2c02ec5f3ecf5e9 ]

When finalizing a string array argument (e.g. +0u(%reg):string[N]),
finalize_fetch_insn() advances the instruction pointer to a new slot
for the store operation before checking whether the preceding operation
was FETCH_OP_UDEREF. As a result, user-space dereference string arrays
with type "string" emit FETCH_OP_ST_STRING (kernel memory read) instead
of FETCH_OP_ST_USTRING.

Check for FETCH_OP_UDEREF before advancing the instruction pointer.

Link: https://lore.kernel.org/all/179455854396.403392.18073771811100192405.stgit@devnote2/

Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Moved the store-op fix from finalize_fetch_insn() into the same inline block in traceprobe_parse_probe_arg_body(), and dropped a context comment that doesn't exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index 1a0e03dc59c07..3d49eaac0ac2e 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -1392,6 +1392,8 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 	ret = -EINVAL;
 	/* Store operation */
 	if (parg->type->is_string) {
+		bool is_uderef;
+
 		if (!strcmp(parg->type->name, "symstr")) {
 			if (code->op != FETCH_OP_REG && code->op != FETCH_OP_STACK &&
 			    code->op != FETCH_OP_RETVAL && code->op != FETCH_OP_ARG &&
@@ -1409,6 +1411,8 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 				goto fail;
 			}
 		}
+
+		is_uderef = (code->op == FETCH_OP_UDEREF);
 		if (!strcmp(parg->type->name, "symstr") ||
 		    (code->op == FETCH_OP_IMM || code->op == FETCH_OP_COMM ||
 		     code->op == FETCH_OP_DATA) || code->op == FETCH_OP_TP_ARG ||
@@ -1428,8 +1432,7 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 			}
 		}
 		/* If op == DEREF, replace it with STRING */
-		if (!strcmp(parg->type->name, "ustring") ||
-		    code->op == FETCH_OP_UDEREF)
+		if (!strcmp(parg->type->name, "ustring") || is_uderef)
 			code->op = FETCH_OP_ST_USTRING;
 		else if (!strcmp(parg->type->name, "symstr"))
 			code->op = FETCH_OP_ST_SYMSTR;
-- 
2.53.0



