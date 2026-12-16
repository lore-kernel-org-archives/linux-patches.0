Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440427;
	b=x47liaGhXzq2LuvUSHVWs1BJstVTNnGZZ8AI8Pq7LipE2W8JOUO954XDE/5IXnadfGCe
	 SiwlMVn4677wJtXqo+DGc/KrDSilQoQEcAt7ev+C9ugW0OW8ta2XCJydQoU5O1oLKFg4m
	 BL5SBRInUPbuLlEpnYLmtuchL98HgrRXBQnaBfxv3Vj4YSWWO/BmvptoS4a12ftCeVFvV
	 kY/j9gFroN5QSZ5nWajKhzsYhxCw05A9S93tOcUBByO7aTCku9JSz2UFz7OMJbe3dQTSK
	 LVcagpNHKzFiDimglskqgXiMVNpshHgAEMQ5XfwVli3foN9sSrp+J4QjwgrbD/igO+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8J9C9rPveCbEGcYv7j7BvUiDxDZSTD7ZJxhU3eZIa+Y=;
	b=hmP6tRfaauoLJ6DwzNbbISHv9FKZ5TpHa02nS+BNH6Mtp4yumhFaXwD9Uu/g6mLwHQzw
	 c53xPKuqTqH6dDcdY/W5t45pgGOdc9swl38tlzPvDpRSEGOgDTsvnwlXHlsiyjLqaXmRz
	 QssCvnybpq1RJDAPx34Li4+LNhTrN8bvk2FBy0rA+r8uHxX2Aytgh+np8X9qcxzCrTjsA
	 N3Ocbf6qHkd5D+GcB3ED/RI7jCfMSbFT9Y1RvaX3XVSpTTMtP1PovNGXCB1RLuFaofD65
	 HYvRyIwTlxcty4ZWIVomPtzfpb+u0BzAA71opZLwGGZAyn1WG0BKwdUhA7gPTUMdO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZoEG2Hp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F44606A327;
	Wed, 16 Dec 2026 17:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZoEG2Hp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FBB1F00936;
	Wed, 16 Dec 2026 17:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440426;
	bh=8J9C9rPveCbEGcYv7j7BvUiDxDZSTD7ZJxhU3eZIa+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZoEG2Hp1gJZbly7JOQVb0ywWurV2Gpyh57iRcbD/g9n1mFEGs7l8IG9Nqbu824HCH
	 s3IXuoBH9sWJ+pPmkbXKaXNdXAQimdHIBtB5QAhVPYl6Z0yo3MefHtL6wfVKF+xpUa
	 cGY4QV5kcU7yZqGGbhg9x61XiWRzHeFzbMHkfbcY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 065/747] tracing/probes: Zero out faulted dereferenced fields
Date: Wed, 16 Dec 2026 15:42:15 +0100
Message-ID: <20261216145307.414973936@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 23c8af89aac3feb3867c5eb47aca5b3a2dccb70e ]

While looking at tasks global descriptor tables, I discovered the
following anomaly:

~# echo 't:sched sched_switch prev=prev mm=(task_struct)prev->mm ppgd=(task_struct)prev->mm->pgd' > /sys/kernel/tracing/dynamic_events

The above creates a tprobe on the sched_switch tracepoint and records the
previous task_struct pointer, it's mm_struct and the pgd the mm_struct
points to.

~# trace-cmd start -e tracepoints:sched

            bash-1050    [000] d..3.    90.829478: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d30b623600 mm=0xffff88d30108c600 ppgd=0xffff88d33352b000
          <idle>-0       [002] d..3.    90.836024: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d301870000 mm=0x0 ppgd=0x0
     rcu_preempt-15      [002] d..3.    90.836031: sched: (__probestub_sched_switch+0x0/0x10) prev=0xffff88d3013ad100 mm=0x0 ppgd=0xffff88d33352b000

The first event has is a user task that has both a valid mm_struct and a pgd.
The second event is a kernel task where the mm_struct is NULL and so is the
dereferenced pgd pointer.

The third event is where things looked strange. The mm_struct is NULL but
the dereferenced pgd has a value! That is: NULL->pgd produced something
other than zero.

The reason for this is that the probe_mem_read() and probe_mem_read_user()
do not write to the destination on failure. The process_fetch_insn_bottom()
loop does not check the return value of the dereference (as it is the last
one), and does not update the event. That leaves the value for that failed
field to be whatever was in the ring buffer at that time.

Have both probe_mem_read() and probe_mem_read_user() set the destination to
zero on failure to read the address.

Now all pgd are zero when mm is zero.

Also update the stage 2 of process_fetch_insn_bottom() to not return on
fault but to just set the value to zero and also do not even bother
dereferencing the address if the value is already zero. This allows the
code to continue and fill in the zero into the memory location on the
ring buffer.

Link: https://lore.kernel.org/all/20261124092447.4dbf5233@gandalf.local.home/

Cc: stable@vger.kernel.org
Fixes: 533059281ee59 ("tracing: probeevent: Introduce new argument fetching code")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Replaced the upstream memory and string helper wrappers with inline checks using a precomputed address in process_fetch_insn_bottom(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe_tmpl.h | 50 ++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_probe_tmpl.h b/kernel/trace/trace_probe_tmpl.h
index 6991ab3b9e0b9..8b80f49d840c4 100644
--- a/kernel/trace/trace_probe_tmpl.h
+++ b/kernel/trace/trace_probe_tmpl.h
@@ -96,7 +96,8 @@ fetch_store_symstring(unsigned long addr, void *dest, void *base)
 		return -ENOMEM;
 
 	__dest = get_loc_data(dest, base);
-	len = sprint_symbol(namebuf, addr);
+	/* Do not dereference NULL pointers */
+	len = addr ? sprint_symbol(namebuf, addr) : -1;
 	if (len < 0) {
 		*(u32 *)dest = make_data_loc(0, __dest - base);
 		return 0;
@@ -138,41 +139,42 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 	struct fetch_insn *s3 = NULL;
 	int total = 0, ret = 0, i = 0;
 	u32 loc = 0;
-	unsigned long lval = val;
+	unsigned long lval = val, addr;
 
 stage2:
 	/* 2nd stage: dereference memory if needed */
 	do {
+		/* Prevent dereferencing NULL val pointer */
+		addr = val ? val + code->offset : 0;
 		if (code->op == FETCH_OP_DEREF) {
 			lval = val;
-			ret = probe_mem_read(&val, (void *)val + code->offset,
-					     sizeof(val));
+			if (!addr || probe_mem_read(&val, (void *)addr, sizeof(val)) < 0)
+				val = 0;
 		} else if (code->op == FETCH_OP_UDEREF) {
 			lval = val;
-			ret = probe_mem_read_user(&val,
-				 (void *)val + code->offset, sizeof(val));
+			if (!addr || probe_mem_read_user(&val, (void *)addr, sizeof(val)) < 0)
+				val = 0;
 		} else
 			break;
-		if (ret)
-			return ret;
 		code++;
 	} while (1);
 
 	s3 = code;
 stage3:
 	/* 3rd stage: store value to buffer */
+	addr = val ? val + code->offset : 0;
 	if (unlikely(!dest)) {
 		switch (code->op) {
 		case FETCH_OP_ST_STRING:
-			ret = fetch_store_strlen(val + code->offset);
+			ret = val ? fetch_store_strlen(addr) : 0;
 			code++;
 			goto array;
 		case FETCH_OP_ST_USTRING:
-			ret = fetch_store_strlen_user(val + code->offset);
+			ret = val ? fetch_store_strlen_user(addr) : 0;
 			code++;
 			goto array;
 		case FETCH_OP_ST_SYMSTR:
-			ret = fetch_store_symstrlen(val + code->offset);
+			ret = val ? fetch_store_symstrlen(addr) : 0;
 			code++;
 			goto array;
 		default:
@@ -185,22 +187,28 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 		fetch_store_raw(val, code, dest);
 		break;
 	case FETCH_OP_ST_MEM:
-		probe_mem_read(dest, (void *)val + code->offset, code->size);
+		if (!addr || probe_mem_read(dest, (void *)addr, code->size) < 0)
+			memset(dest, 0, code->size);
 		break;
 	case FETCH_OP_ST_UMEM:
-		probe_mem_read_user(dest, (void *)val + code->offset, code->size);
+		if (!addr || probe_mem_read_user(dest, (void *)addr, code->size) < 0)
+			memset(dest, 0, code->size);
 		break;
 	case FETCH_OP_ST_STRING:
-		loc = *(u32 *)dest;
-		ret = fetch_store_string(val + code->offset, dest, base);
-		break;
 	case FETCH_OP_ST_USTRING:
 		loc = *(u32 *)dest;
-		ret = fetch_store_string_user(val + code->offset, dest, base);
+		if (!addr) {
+			*(u32 *)dest = make_data_loc(0, get_loc_offs(loc));
+			ret = 0;
+		} else if (code->op == FETCH_OP_ST_STRING) {
+			ret = fetch_store_string(addr, dest, base);
+		} else {
+			ret = fetch_store_string_user(addr, dest, base);
+		}
 		break;
 	case FETCH_OP_ST_SYMSTR:
 		loc = *(u32 *)dest;
-		ret = fetch_store_symstring(val + code->offset, dest, base);
+		ret = fetch_store_symstring(addr, dest, base);
 		break;
 	default:
 		return -EILSEQ;
@@ -224,11 +232,13 @@ process_fetch_insn_bottom(struct fetch_insn *code, unsigned long val,
 			if (s3->op != FETCH_OP_ST_STRING &&
 			    s3->op != FETCH_OP_ST_USTRING) {
 				dest += s3->size;
-				val += s3->size;
+				/* Only update a non NULL val */
+				if (val)
+					val += s3->size;
 				goto stage3;
 			}
 			code--;
-			val = lval + sizeof(char *);
+			val = lval ? lval + sizeof(char *) : 0;
 			if (dest) {
 				dest += sizeof(u32);
 				*(u32 *)dest = update_data_loc(loc, ret);
-- 
2.53.0



