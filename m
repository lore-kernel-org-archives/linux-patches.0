Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444504;
	b=deNteEZbk77j4Y0Y8DMeAcO17CHQMm0tLUATutX5Uby2oYzFyMxi13IpMO622gZ/jrfS
	 TlMOZFikTtDiI2FOnkbKxQxeekEa+22cZN8ioW/sevAefsxQZnG9BUIKyWjZ4QY7Mmq0A
	 /DNherA+GMt9z3gZNA3vwRaJQSAGLL6WKBLHoHF/jC/vVvG055eZDceTYYZW9mtHhqQPf
	 FPR61JhP5YWd7fIf1mEVymFBerBx/LoIRZ1qP8Nj4IlJ7MycKvC8AWsiZkwK9f7g29Lru
	 lkkkOsbnBjQPpq5H5PxhTCFivcTrBrzedPAEQQhKzW4CKsbcrgKvLdvivugsF02lPTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ceD4GYRUymxYGyQmhQhyMCG9k6+l9PvkwciywqPTiFM=;
	b=ER93jIcdX4zS+25rnvexrRA3fEYwZX0Zhdepk3kd47aeblUNQqRstL/3n01O8wbzdGho
	 2EolH8OoCu4LAODEKKyGiMXQqmTZ0+yIT5fcM/ughoW4We3pb+DADsBJoPqnVtnW5eAj3
	 BK2UNh9hnedSu2W1G40XL5qpVQ4RFAfqlVLqPTRjLnr8oEUoARfqJ2tzDTtXYCGsShu5G
	 2mREzUjJVhDuQd7HDQgEvt6OTz2/Vt6S89YrbxTNtAwFs0QZ8MYY9WgEwYtX6FNNN/jhg
	 +f+2mrydzzKjA9M480ao/lmNtCuZm6Dp6r7btChvHSn1xnwHdg3Z9Ydorzkh5uk7+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjyw2tEQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A637A606A688;
	Wed, 16 Dec 2026 18:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjyw2tEQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83591F00936;
	Wed, 16 Dec 2026 18:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444504;
	bh=ceD4GYRUymxYGyQmhQhyMCG9k6+l9PvkwciywqPTiFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjyw2tEQX81OlZ9yT/JIkA7I1kFbFfflNINS/NyxQnVgbkgY6upWjldVg4XIzsYO1
	 2XWr0rK8PHn27jRVXFELAOZJ91bHXDV0Er9gjYgEr33tsPXw2+UiVGCMVyDMr5uEh5
	 S5HJdqYpznJz8drd9mB9XO54+mZ7Y5MlJ58kzfFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 133/540] tracing: Order var_set against the variable value in tracing_map
Date: Wed, 16 Dec 2026 15:46:30 +0100
Message-ID: <20261216145249.879607701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

[ Upstream commit bde71e1d3d0548474616697e2dc1869451e4b48d ]

tracing_map_set_var() stores a variable's value and then sets its
var_set flag; resolve_var_refs() tests the flag with
tracing_map_var_set() and then reads the value. Nothing orders these
accesses, so a histogram trigger on another CPU can see the flag set
but read the old value (0 on a fresh element) and record a wrong
user-visible value, such as a wrong latency. This needs two events
with the same key on different CPUs that are not otherwise ordered,
so it should be rare.

Set the flag with smp_store_release(), test it with smp_load_acquire(),
and use WRITE_ONCE() for the clear in tracing_map_read_var_once().

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://patch.msgid.link/20261205132441.3471472-1-zhenwenliang@google.com
Fixes: 2734b629525a ("tracing: Add per-element variable support to tracing_map")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/tracing_map.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/tracing_map.c b/kernel/trace/tracing_map.c
index 0e5b3ea499366..17053ebafe2cc 100644
--- a/kernel/trace/tracing_map.c
+++ b/kernel/trace/tracing_map.c
@@ -71,7 +71,8 @@ u64 tracing_map_read_sum(struct tracing_map_elt *elt, unsigned int i)
 void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
 {
 	atomic64_set(&elt->vars[i], n);
-	elt->var_set[i] = true;
+	/* Pairs with smp_load_acquire() in tracing_map_var_set() */
+	smp_store_release(&elt->var_set[i], true);
 }
 
 /**
@@ -85,7 +86,8 @@ void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
  */
 bool tracing_map_var_set(struct tracing_map_elt *elt, unsigned int i)
 {
-	return elt->var_set[i];
+	/* Pairs with smp_store_release() in tracing_map_set_var() */
+	return smp_load_acquire(&elt->var_set[i]);
 }
 
 /**
@@ -121,7 +123,7 @@ u64 tracing_map_read_var(struct tracing_map_elt *elt, unsigned int i)
  */
 u64 tracing_map_read_var_once(struct tracing_map_elt *elt, unsigned int i)
 {
-	elt->var_set[i] = false;
+	WRITE_ONCE(elt->var_set[i], false);
 	return (u64)atomic64_read(&elt->vars[i]);
 }
 
-- 
2.53.0



