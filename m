Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388719;
	b=dXedg888QDLMYt6pPObDJKXi2fnyqoH2kcmBSCWRz+u7UzeTH/vIOQBAPbBqQic8dtFh
	 /jBjbRKxGBNAvgrfJ/JZHZRk9O5/PqyWbs+8i31f9dKOMZIhHcgtrL1U6vAYJaKlYJAMo
	 SaXlKXJWsnzvlGztWPm14B8OrMdEknUdZTYjAnRadb05gQlgfChX0S4Tr3BoXgwjXfY6o
	 OsF990FTWHxnOID2xzsWJD7+e1mpl9kt2kg4P8ZkHzvvWZHyN6u6kQmem1ZTrv7hgjBnM
	 7PrhVUYDOO2aoLrElQ5YvrC8JHxJ4eTev+JDM1KhbcvbdoXUn1200mQTDEd88d7RIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z7lEAKW9L+Yo1MB5qe6EN0Kv4fUYK4+PlNfzooaSR8U=;
	b=yc06208HwphG6q0Jbm3q4UpnsnF0SELK7jcKEzHM0Mo/T2qjO65k4Jkw4iRa/UpCvJrU
	 jwnpTxjbLJ90FS0bk2LUFnwFXTpnBZJG7lQc5FJauSx4WVL1UQzJsSVUT84d1Fknxf9PV
	 RFc98cST5IO3O/1feNljy6OkPI33K3HHkDsm0PNe/o4By95cvKqxugXmXGDOdwMduXf25
	 8vEf4C2grUutzY6LfsoA4fatqB4JDmam0g7rKg66FAkFJI2ePtNI+Cz58rztWVap8YmNd
	 9DCrfqvQnlo7fi7vJvLWhBLUZnADaXRFLo9lbguS4bV4kSRn6HNR/oKTwb+lHSuDl/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obiccYzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B364C606A687;
	Fri,  4 Dec 2026 12:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obiccYzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B731F000CE;
	Fri,  4 Dec 2026 12:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388719;
	bh=Z7lEAKW9L+Yo1MB5qe6EN0Kv4fUYK4+PlNfzooaSR8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=obiccYzHtXYRH4o70nmJ8+Yb8IoflXOrdDkGL7GIRt+ImpTRoWKZedVNLNrfmyZ3d
	 lomOPT7TyhagXiVAeugRiaFg+bMF+rPqy7FqWb5i5pmRMoXEakUpZAt4JRp+l0HsEM
	 MmsIXtg5bu8NYG+iJynsiLJhQVz28VUXOMQJxDug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0728/1059] tracing/probes: Fix user-space dereference string array store type
Date: Fri,  4 Dec 2026 19:04:19 +0900
Message-ID: <20261204100702.828213570@linuxfoundation.org>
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
[ sashal: Adapted to older code: the string store logic sits inline in traceprobe_parse_probe_arg_body() rather than finalize_fetch_insn(), and the context uses FETCH_OP_DATA instead of FETCH_OP_IMMSTR. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index f5df2a2d3681d..9fdd0cbf50143 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -679,6 +679,8 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 	ret = -EINVAL;
 	/* Store operation */
 	if (parg->type->is_string) {
+		bool is_uderef;
+
 		if (!strcmp(parg->type->name, "symstr")) {
 			if (code->op != FETCH_OP_REG && code->op != FETCH_OP_STACK &&
 			    code->op != FETCH_OP_RETVAL && code->op != FETCH_OP_ARG &&
@@ -696,6 +698,8 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 				goto fail;
 			}
 		}
+
+		is_uderef = (code->op == FETCH_OP_UDEREF);
 		if (!strcmp(parg->type->name, "symstr") ||
 		    (code->op == FETCH_OP_IMM || code->op == FETCH_OP_COMM ||
 		     code->op == FETCH_OP_DATA) || code->op == FETCH_OP_TP_ARG ||
@@ -715,8 +719,7 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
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



