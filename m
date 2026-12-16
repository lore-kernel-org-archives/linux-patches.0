Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442724;
	b=o68sAJjq73k9vqAcYuoGEM844y041RXo/Cb2i2+dy7ESTeaf3zZ5Z2Esi8IV2IOnmqY9
	 WujxzbzgYzmhNqeZdKeeBwpU7bU2YC2goBeb17INTEyv6A1217Z59ulNzGX+ZS7r+L0ht
	 SBC3Lv6tSNrR75bjAZ/utlVZNU6lNpZbAqorKfGx3VIFxcZCuvAcI8K9Wwu73/zo52LF3
	 BUGt6EL+A1DLaA04v0EZ8YLWaPDxJDuZlpXjg3LuFI2FfUvRjCf51MBSHpchTV3kTeIrM
	 T4Q4B6kxw7XjcyzirYf13bOcQfj8b2A60GytZ/YrN1cXloN4pSwASFwYnwvtIG53qUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wlubj4eE40Z08ru64SU4EnqMGyCZBjSqI+tuYpPNmOY=;
	b=oH/lrC1hD28bRaefPZQRe9APjWFZ4/AjLXm1OURfIqiuXIE4gCy2Nc7jbiGwhuRtyIbO
	 HrjK4v8QbDz94CNM2N9yo7QSyxa/eOLynCvjCIduw/9eo3V68cZzea8ak1MAwIbqEWFrZ
	 gmIBs45u+3nkWvHqixTqgiCicTpiAMdwSeHqAdAnkCkWBmYTG88qeXLvItUV1wLDh8Aa0
	 k3gRWeqrZzefgY9yRk7bTKCJm4SFMT7T/Z5L9Rn0XxuyvKf9eGXrsjeFJ+lWUcy4nyQMj
	 t6M+qvVr86g+dfhYtajw7wCBzJfxOYEOqQX2kmaHjiHmvblqhT/O+6lkNtHe01FE2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1UQHxUOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED6E606A31D;
	Wed, 16 Dec 2026 17:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1UQHxUOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C75E1F00936;
	Wed, 16 Dec 2026 17:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442724;
	bh=wlubj4eE40Z08ru64SU4EnqMGyCZBjSqI+tuYpPNmOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1UQHxUOwyAhpH2SJ98AMggwPebE95a4QJAhQTGUSxEfI+UF6suZgRFkQKEt5AlhoE
	 tiGKKTRziHh54Z/1qVU7082ccnodkVSp7KjMjzOVsZ4vMB1qymrQJr5C05K/rZILj2
	 mzVLS3wFqBj4d4mjS6gGiRvVTveSzabFQ7WDHqVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 138/631] tracing: Order var_set against the variable value in tracing_map
Date: Wed, 16 Dec 2026 15:45:14 +0100
Message-ID: <20261216145257.801186151@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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



